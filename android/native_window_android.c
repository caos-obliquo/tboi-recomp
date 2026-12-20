#define _GNU_SOURCE
/* Android platform window for the recompiled Repentance+ (replaces the SDL2
 * KMSDRM window of native_window_sdl.c).
 *
 *   - an EGL OpenGL ES 3.0 context on an EGLSurface made from the app's
 *     Surface (ANativeWindow, handed over by IsaacActivity via JNI);
 *   - the game draws into a 960x540 FBO (its own surface size), which is
 *     aspect-scaled with black bars into the drawable and blitted, exactly
 *     the same layout as the SDL2 backend;
 *   - a 1x1 pbuffer keeps the context current while no Surface exists
 *     (paused / surface destroyed); the EGL context and FBO survive and the
 *     window surface is recreated when the activity comes back;
 *   - while paused or without a window the swap blocks the game thread, so
 *     the game actually stops in the background;
 *   - input state arrives through android_input.c (touch from ControlsView,
 *     gamepad/keyboard from IsaacActivity).
 *
 * native_gl.c owns the entry points and calls isaac_native_window_open()
 * when ISAAC_NATIVE_WINDOW=1: from then on it polls gl state but lets this
 * file create the context and present (g_window in native_gl.c). */
#include <EGL/egl.h>
#include <GLES3/gl3.h>
#include <android/native_window.h>
#include <errno.h>
#include <pthread.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include <unistd.h>

#include "android_input.h"

#define SURFACE_W 960
#define SURFACE_H 540

static EGLDisplay g_dpy = EGL_NO_DISPLAY;
static EGLContext g_ctx = EGL_NO_CONTEXT;
static EGLConfig g_cfg;
static EGLSurface g_esurf = EGL_NO_SURFACE;   /* window surface, or NONE */
static EGLSurface g_pbuf = EGL_NO_SURFACE;    /* 1x1 keep-current surface */
static ANativeWindow *g_win;                  /* owned reference if g_have_win */
static int g_have_win;
static int g_ready;
static GLuint g_fbo, g_fbo_tex, g_fbo_depth;
static int g_fw, g_fh, g_fbo_ok;
static int g_draw_w = SURFACE_W, g_draw_h = SURFACE_H;

/* Surface mailbox: IsaacActivity's UI thread calls android_window_set_pending,
 * the game thread applies it at swap time (EGL calls stay on the game thread). */
static pthread_mutex_t g_lock = PTHREAD_MUTEX_INITIALIZER;
static pthread_cond_t g_cond = PTHREAD_COND_INITIALIZER;
static ANativeWindow *g_pending_win;
static int g_pending_change;
static int g_paused;

void android_window_set_pending(ANativeWindow *w) {
    pthread_mutex_lock(&g_lock);
    if (g_pending_win) ANativeWindow_release(g_pending_win);
    g_pending_win = w;
    g_pending_change = 1;
    pthread_cond_broadcast(&g_cond);
    pthread_mutex_unlock(&g_lock);
}

void android_window_set_drawable(int w, int h) {
    if (w > 0 && h > 0) {
        g_draw_w = w;
        g_draw_h = h;
    }
}

void android_window_set_paused(int paused) {
    pthread_mutex_lock(&g_lock);
    g_paused = paused ? 1 : 0;
    pthread_cond_broadcast(&g_cond);
    pthread_mutex_unlock(&g_lock);
}

/* ---- FBO: the game's 960x540 surface (same as native_window_sdl.c) -------- */

static int fbo_make(int w, int h) {
    glGenTextures(1, &g_fbo_tex);
    glBindTexture(GL_TEXTURE_2D, g_fbo_tex);
    glTexImage2D(GL_TEXTURE_2D, 0, GL_RGBA8, w, h, 0, GL_RGBA, GL_UNSIGNED_BYTE, NULL);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_LINEAR);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_LINEAR);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_S, GL_CLAMP_TO_EDGE);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_T, GL_CLAMP_TO_EDGE);
    glBindTexture(GL_TEXTURE_2D, 0);

    glGenRenderbuffers(1, &g_fbo_depth);
    glBindRenderbuffer(GL_RENDERBUFFER, g_fbo_depth);
    glRenderbufferStorage(GL_RENDERBUFFER, GL_DEPTH24_STENCIL8, w, h);
    glBindRenderbuffer(GL_RENDERBUFFER, 0);

    glGenFramebuffers(1, &g_fbo);
    glBindFramebuffer(GL_FRAMEBUFFER, g_fbo);
    glFramebufferTexture2D(GL_FRAMEBUFFER, GL_COLOR_ATTACHMENT0, GL_TEXTURE_2D, g_fbo_tex, 0);
    glFramebufferRenderbuffer(GL_FRAMEBUFFER, GL_DEPTH_STENCIL_ATTACHMENT, GL_RENDERBUFFER, g_fbo_depth);
    GLenum st = glCheckFramebufferStatus(GL_FRAMEBUFFER);
    glBindFramebuffer(GL_FRAMEBUFFER, 0);
    if (st != GL_FRAMEBUFFER_COMPLETE) {
        fprintf(stderr, "[native][android] FBO incomplete: 0x%x\n", st);
        return 0;
    }
    g_fw = w;
    g_fh = h;
    return 1;
}

static void fbo_bind(void) {
    if (!g_fbo_ok) return;
    glBindFramebuffer(GL_FRAMEBUFFER, g_fbo);
    glViewport(0, 0, g_fw, g_fh);
}

static void fbo_free(void) {
    if (g_fbo) glDeleteFramebuffers(1, &g_fbo);
    if (g_fbo_tex) glDeleteTextures(1, &g_fbo_tex);
    if (g_fbo_depth) glDeleteRenderbuffers(1, &g_fbo_depth);
    g_fbo = g_fbo_tex = g_fbo_depth = 0;
    g_fbo_ok = 0;
}

/* host_gl_webgl.c redirects guest binds of framebuffer 0 here (weak symbol). */
uint32_t isaac_native_screen_fbo(void) { return g_fbo_ok ? g_fbo : 0; }

/* ---- window surface mailbox (game thread only) ---------------------------- */

/* Destroy the current window surface and put the context back on the pbuffer
 * (or a fresh window surface when `w` is non-null). */
static void switch_window(ANativeWindow *w) {
    if (g_esurf != EGL_NO_SURFACE) {
        if (g_pbuf != EGL_NO_SURFACE) eglMakeCurrent(g_dpy, g_pbuf, g_pbuf, g_ctx);
        eglDestroySurface(g_dpy, g_esurf);
        g_esurf = EGL_NO_SURFACE;
    }
    if (g_win) {
        ANativeWindow_release(g_win);
        g_win = NULL;
    }
    g_have_win = 0;
    if (!w) return;

    EGLint fmt = 0;
    eglGetConfigAttrib(g_dpy, g_cfg, EGL_NATIVE_VISUAL_ID, &fmt);
    if (fmt) ANativeWindow_setBuffersGeometry(w, 0, 0, fmt);
    EGLSurface es = eglCreateWindowSurface(g_dpy, g_cfg, w, NULL);
    if (es == EGL_NO_SURFACE) {
        fprintf(stderr, "[native][android] eglCreateWindowSurface failed: 0x%x\n", eglGetError());
        ANativeWindow_release(w);
        return;
    }
    if (!eglMakeCurrent(g_dpy, es, es, g_ctx)) {
        fprintf(stderr, "[native][android] eglMakeCurrent(window) failed: 0x%x\n", eglGetError());
        eglDestroySurface(g_dpy, es);
        ANativeWindow_release(w);
        return;
    }
    g_esurf = es;
    g_win = w;                     /* keep our reference until the surface dies */
    g_have_win = 1;
    int dw = ANativeWindow_getWidth(w), dh = ANativeWindow_getHeight(w);
    if (dw > 0 && dh > 0) {
        g_draw_w = dw;
        g_draw_h = dh;
    }
    fbo_bind();
    fprintf(stderr, "[native][android] window attached: drawable %dx%d\n", g_draw_w, g_draw_h);
}

static void apply_pending(void) {
    ANativeWindow *w = NULL;
    int changed = 0;
    pthread_mutex_lock(&g_lock);
    if (g_pending_change) {
        w = g_pending_win;
        g_pending_win = NULL;
        g_pending_change = 0;
        changed = 1;
    }
    pthread_mutex_unlock(&g_lock);
    if (!changed) return;
    switch_window(w);              /* takes ownership of w */
}

/* ---- present --------------------------------------------------------------- */

static void present(void) {
    if (!g_fbo_ok || !g_have_win || g_esurf == EGL_NO_SURFACE) return;
    int dw = ANativeWindow_getWidth(g_win), dh = ANativeWindow_getHeight(g_win);
    if (dw <= 0 || dh <= 0) {
        dw = g_draw_w;
        dh = g_draw_h;
    }
    if (dw <= 0 || dh <= 0) return;
    g_draw_w = dw;
    g_draw_h = dh;

    float sx = (float)dw / (float)g_fw, sy = (float)dh / (float)g_fh;
    float s = sx < sy ? sx : sy;
    int vw = (int)((float)g_fw * s + 0.5f);
    int vh = (int)((float)g_fh * s + 0.5f);
    int x = (dw - vw) / 2, y = (dh - vh) / 2;

    glBindFramebuffer(GL_FRAMEBUFFER, 0);
    glViewport(0, 0, dw, dh);
    glDisable(GL_SCISSOR_TEST);
    glClearColor(0.0f, 0.0f, 0.0f, 1.0f);
    glClear(GL_COLOR_BUFFER_BIT);

    glBindFramebuffer(GL_READ_FRAMEBUFFER, g_fbo);
    glBindFramebuffer(GL_DRAW_FRAMEBUFFER, 0);
    glBlitFramebuffer(0, 0, g_fw, g_fh, x, y, x + vw, y + vh,
                      GL_COLOR_BUFFER_BIT, GL_LINEAR);
    eglSwapBuffers(g_dpy, g_esurf);
    fbo_bind();
}

/* ---- entry points native_gl.c calls ---------------------------------------- */

int isaac_native_window_open(int w, int h) {
    if (g_ready) return 1;
    g_dpy = eglGetDisplay(EGL_DEFAULT_DISPLAY);
    if (g_dpy == EGL_NO_DISPLAY || !eglInitialize(g_dpy, NULL, NULL)) {
        fprintf(stderr, "[native][android] no EGL display: 0x%x\n", eglGetError());
        return 0;
    }
    if (!eglBindAPI(EGL_OPENGL_ES_API)) {
        fprintf(stderr, "[native][android] eglBindAPI: 0x%x\n", eglGetError());
        return 0;
    }
    const EGLint cfg_attr[] = {
        EGL_SURFACE_TYPE, EGL_WINDOW_BIT | EGL_PBUFFER_BIT,
        EGL_RENDERABLE_TYPE, EGL_OPENGL_ES3_BIT,
        EGL_RED_SIZE, 8, EGL_GREEN_SIZE, 8, EGL_BLUE_SIZE, 8, EGL_ALPHA_SIZE, 8,
        EGL_DEPTH_SIZE, 24, EGL_STENCIL_SIZE, 8,
        EGL_NONE
    };
    EGLint ncfg = 0;
    if (!eglChooseConfig(g_dpy, cfg_attr, &g_cfg, 1, &ncfg) || ncfg < 1) {
        fprintf(stderr, "[native][android] no ES3 config: 0x%x\n", eglGetError());
        return 0;
    }
    const EGLint ctx_attr[] = {EGL_CONTEXT_CLIENT_VERSION, 3, EGL_NONE};
    g_ctx = eglCreateContext(g_dpy, g_cfg, EGL_NO_CONTEXT, ctx_attr);
    if (g_ctx == EGL_NO_CONTEXT) {
        fprintf(stderr, "[native][android] eglCreateContext: 0x%x\n", eglGetError());
        return 0;
    }
    const EGLint pb_attr[] = {EGL_WIDTH, 1, EGL_HEIGHT, 1, EGL_NONE};
    g_pbuf = eglCreatePbufferSurface(g_dpy, g_cfg, pb_attr);
    if (g_pbuf == EGL_NO_SURFACE || !eglMakeCurrent(g_dpy, g_pbuf, g_pbuf, g_ctx)) {
        fprintf(stderr, "[native][android] pbuffer/current: 0x%x\n", eglGetError());
        return 0;
    }
    eglSwapInterval(g_dpy, 1);

    g_fbo_ok = fbo_make(w > 0 ? w : SURFACE_W, h > 0 ? h : SURFACE_H);
    fbo_bind();
    g_ready = 1;
    fprintf(stderr, "[native][android] EGL %s | %s | %s, surface %dx%d\n",
            (const char *)glGetString(GL_VENDOR), (const char *)glGetString(GL_RENDERER),
            (const char *)glGetString(GL_VERSION), g_fw, g_fh);

    apply_pending();               /* attach the Surface if it already arrived */
    return 1;
}

void isaac_native_window_swap(void) {
    if (!g_ready) return;
    for (;;) {
        apply_pending();
        android_input_pump();
        int paused, have;
        pthread_mutex_lock(&g_lock);
        paused = g_paused;
        have = g_pending_change;   /* a new surface may have arrived meanwhile */
        pthread_mutex_unlock(&g_lock);
        if (!paused && (g_have_win || have)) break;

        /* Backgrounded or no Surface yet: block the game thread until the
         * activity resumes / the new Surface arrives (cond broadcast). */
        struct timespec ts;
        clock_gettime(CLOCK_REALTIME, &ts);
        ts.tv_nsec += 50 * 1000000L;
        if (ts.tv_nsec >= 1000000000L) {
            ts.tv_sec += 1;
            ts.tv_nsec -= 1000000000L;
        }
        pthread_mutex_lock(&g_lock);
        if (g_paused || (!g_have_win && !g_pending_change))
            pthread_cond_timedwait(&g_cond, &g_lock, &ts);
        pthread_mutex_unlock(&g_lock);
    }
    apply_pending();
    android_input_pump();
    present();
}

void isaac_native_window_close(void) {
    if (!g_ready) return;
    fbo_free();
    if (g_pbuf != EGL_NO_SURFACE) eglMakeCurrent(g_dpy, g_pbuf, g_pbuf, g_ctx);
    if (g_esurf != EGL_NO_SURFACE) eglDestroySurface(g_dpy, g_esurf);
    g_esurf = EGL_NO_SURFACE;
    if (g_win) ANativeWindow_release(g_win);
    g_win = NULL;
    g_have_win = 0;
    if (g_pbuf != EGL_NO_SURFACE) eglDestroySurface(g_dpy, g_pbuf);
    g_pbuf = EGL_NO_SURFACE;
    if (g_ctx != EGL_NO_CONTEXT) eglDestroyContext(g_dpy, g_ctx);
    g_ctx = EGL_NO_CONTEXT;
    eglTerminate(g_dpy);
    g_dpy = EGL_NO_DISPLAY;
    g_ready = 0;
}

void isaac_native_window_drawable_size(int *w, int *h) {
    *w = g_draw_w;
    *h = g_draw_h;
}
