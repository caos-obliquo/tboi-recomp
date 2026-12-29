#define _GNU_SOURCE
/* Android input: combines the on-screen touch controls (source 0) and a
 * physical gamepad / keyboard (source 1, delivered by IsaacActivity) into
 * the two things the native host consumes:
 *
 *   - isaac_input_key(vk, scancode, extended, down) for keyboard keys
 *   - isaac_native_pad_state(slot, out)           16-byte XInput packet
 *
 * Mirrors the SDL2 darkos backend (native_window_sdl.c) so the game's own
 * XInput path and key shims see the same codes as on the Linux handhelds. */
#include <android/keycodes.h>
#include <pthread.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include "android_input.h"

void isaac_input_key(uint32_t vk, uint32_t scancode, int extended, int down);

/* ---- combined source state ------------------------------------------------ */

typedef struct {
    int16_t lx, ly, rx, ry;      /* XInput orientation: X right+, Y up+ */
    uint16_t buttons;
    uint8_t lt, rt;
} in_src;

static in_src g_src[2];
static pthread_mutex_t g_lock = PTHREAD_MUTEX_INITIALIZER;

static int16_t clamp16(int v) {
    if (v > 32767) v = 32767;
    if (v < -32768) v = -32768;
    return (int16_t)v;
}

static uint8_t clamp8(int v) {
    if (v < 0) v = 0;
    if (v > 255) v = 255;
    return (uint8_t)v;
}

void android_input_set(int src, int lx, int ly, int rx, int ry,
                       int buttons, int lt, int rt) {
    if (src < 0 || src > 1) return;
    pthread_mutex_lock(&g_lock);
    g_src[src].lx = clamp16(lx);
    g_src[src].ly = clamp16(ly);
    g_src[src].rx = clamp16(rx);
    g_src[src].ry = clamp16(ry);
    g_src[src].buttons = (uint16_t)(buttons & 0xffff);
    g_src[src].lt = clamp8(lt);
    g_src[src].rt = clamp8(rt);
    pthread_mutex_unlock(&g_lock);
}

/* The game's poll path asks for the XInput packet; pack the combination. */
static uint32_t g_packet;
static int g_logged;

static int16_t dz(int16_t v) {
    if (v > -8000 && v < 8000) return 0;   /* same dead zone as SDL backend */
    return v;
}

static int16_t pick(int16_t a, int16_t b) {
    /* choose the source with the larger |magnitude|; zero loses to both signs */
    int aa = a < 0 ? -(int)a : a;
    int bb = b < 0 ? -(int)b : b;
    return bb > aa ? b : a;
}

int isaac_native_pad_state(int slot, uint8_t *out) {
    if (slot != 0) return 0;
    in_src s0, s1;
    pthread_mutex_lock(&g_lock);
    s0 = g_src[0];
    s1 = g_src[1];
    pthread_mutex_unlock(&g_lock);

    uint16_t w = (uint16_t)(s0.buttons | s1.buttons);
    int16_t ax[4];
    ax[0] = dz(pick(s0.lx, s1.lx));
    ax[1] = dz(pick(s0.ly, s1.ly));
    ax[2] = dz(pick(s0.rx, s1.rx));
    ax[3] = dz(pick(s0.ry, s1.ry));
    uint8_t lt = s0.lt > s1.lt ? s0.lt : s1.lt;
    uint8_t rt = s0.rt > s1.rt ? s0.rt : s1.rt;

    ++g_packet;
    memset(out, 0, 16);
    memcpy(out + 0, &g_packet, 4);
    memcpy(out + 4, &w, 2);
    out[6] = lt;
    out[7] = rt;
    memcpy(out + 8, ax, 8);

    if (g_logged < 24 && w != 0) {
        ++g_logged;
        fprintf(stderr, "[native][android] pad %04x axes %d %d %d %d\n",
                w, ax[0], ax[1], ax[2], ax[3]);
    }
    return 1;
}

void isaac_native_pad_rumble(int slot, int left, int right) {
    (void)slot; (void)left; (void)right;
}

/* ---- keyboard events from Android key codes ------------------------------- */

static const struct { int code; uint8_t vk, sc, ext; } KEYMAP[] = {
    {AKEYCODE_ESCAPE, 0x1B, 0x01, 0}, {AKEYCODE_BACK, 0x1B, 0x01, 0},
    {AKEYCODE_ENTER, 0x0D, 0x1C, 0}, {AKEYCODE_NUMPAD_ENTER, 0x0D, 0x1C, 1},
    {AKEYCODE_SPACE, 0x20, 0x39, 0}, {AKEYCODE_TAB, 0x09, 0x0F, 0},
    {AKEYCODE_DEL, 0x08, 0x0E, 0}, {AKEYCODE_FORWARD_DEL, 0x2E, 0x53, 1},
    {AKEYCODE_INSERT, 0x2D, 0x52, 1}, {AKEYCODE_MOVE_HOME, 0x24, 0x47, 1},
    {AKEYCODE_MOVE_END, 0x23, 0x4F, 1}, {AKEYCODE_PAGE_UP, 0x21, 0x49, 1},
    {AKEYCODE_PAGE_DOWN, 0x22, 0x51, 1},
    {AKEYCODE_DPAD_UP, 0x26, 0x48, 1}, {AKEYCODE_DPAD_DOWN, 0x28, 0x50, 1},
    {AKEYCODE_DPAD_LEFT, 0x25, 0x4B, 1}, {AKEYCODE_DPAD_RIGHT, 0x27, 0x4D, 1},
    {AKEYCODE_SHIFT_LEFT, 0x10, 0x2A, 0}, {AKEYCODE_SHIFT_RIGHT, 0x10, 0x36, 0},
    {AKEYCODE_CTRL_LEFT, 0x11, 0x1D, 0}, {AKEYCODE_CTRL_RIGHT, 0x11, 0x1D, 1},
    {AKEYCODE_ALT_LEFT, 0x12, 0x38, 0}, {AKEYCODE_ALT_RIGHT, 0x12, 0x38, 1},
    {AKEYCODE_GRAVE, 0xC0, 0x29, 0}, {AKEYCODE_MINUS, 0xBD, 0x0C, 0},
    {AKEYCODE_EQUALS, 0xBB, 0x0D, 0}, {AKEYCODE_LEFT_BRACKET, 0xDB, 0x1A, 0},
    {AKEYCODE_RIGHT_BRACKET, 0xDD, 0x1B, 0}, {AKEYCODE_BACKSLASH, 0xDC, 0x2B, 0},
    {AKEYCODE_SEMICOLON, 0xBA, 0x27, 0}, {AKEYCODE_APOSTROPHE, 0xDE, 0x28, 0},
    {AKEYCODE_COMMA, 0xBC, 0x33, 0}, {AKEYCODE_PERIOD, 0xBE, 0x34, 0},
    {AKEYCODE_SLASH, 0xBF, 0x35, 0},
    {AKEYCODE_A, 0x41, 0x1E, 0}, {AKEYCODE_B, 0x42, 0x30, 0}, {AKEYCODE_C, 0x43, 0x2E, 0},
    {AKEYCODE_D, 0x44, 0x20, 0}, {AKEYCODE_E, 0x45, 0x12, 0}, {AKEYCODE_F, 0x46, 0x21, 0},
    {AKEYCODE_G, 0x47, 0x22, 0}, {AKEYCODE_H, 0x48, 0x23, 0}, {AKEYCODE_I, 0x49, 0x17, 0},
    {AKEYCODE_J, 0x4A, 0x24, 0}, {AKEYCODE_K, 0x4B, 0x25, 0}, {AKEYCODE_L, 0x4C, 0x26, 0},
    {AKEYCODE_M, 0x4D, 0x32, 0}, {AKEYCODE_N, 0x4E, 0x31, 0}, {AKEYCODE_O, 0x4F, 0x18, 0},
    {AKEYCODE_P, 0x50, 0x19, 0}, {AKEYCODE_Q, 0x51, 0x10, 0}, {AKEYCODE_R, 0x52, 0x13, 0},
    {AKEYCODE_S, 0x53, 0x1F, 0}, {AKEYCODE_T, 0x54, 0x14, 0}, {AKEYCODE_U, 0x55, 0x16, 0},
    {AKEYCODE_V, 0x56, 0x2F, 0}, {AKEYCODE_W, 0x57, 0x11, 0}, {AKEYCODE_X, 0x58, 0x2D, 0},
    {AKEYCODE_Y, 0x59, 0x15, 0}, {AKEYCODE_Z, 0x5A, 0x2C, 0},
    {AKEYCODE_0, 0x30, 0x0B, 0}, {AKEYCODE_1, 0x31, 0x02, 0}, {AKEYCODE_2, 0x32, 0x03, 0},
    {AKEYCODE_3, 0x33, 0x04, 0}, {AKEYCODE_4, 0x34, 0x05, 0}, {AKEYCODE_5, 0x35, 0x06, 0},
    {AKEYCODE_6, 0x36, 0x07, 0}, {AKEYCODE_7, 0x37, 0x08, 0}, {AKEYCODE_8, 0x38, 0x09, 0},
    {AKEYCODE_9, 0x39, 0x0A, 0},
    {AKEYCODE_F1, 0x70, 0x3B, 0}, {AKEYCODE_F2, 0x71, 0x3C, 0}, {AKEYCODE_F3, 0x72, 0x3D, 0},
    {AKEYCODE_F4, 0x73, 0x3E, 0}, {AKEYCODE_F5, 0x74, 0x3F, 0}, {AKEYCODE_F6, 0x75, 0x40, 0},
    {AKEYCODE_F7, 0x76, 0x41, 0}, {AKEYCODE_F8, 0x77, 0x42, 0}, {AKEYCODE_F9, 0x78, 0x43, 0},
    {AKEYCODE_F10, 0x79, 0x44, 0}, {AKEYCODE_F11, 0x7A, 0x57, 0}, {AKEYCODE_F12, 0x7B, 0x58, 0},
};

typedef struct { uint8_t vk, sc, ext, down; } kev;
static kev g_q[64];
static unsigned g_qhead, g_qtail;
/* bounded diagnostics: prove touch/Java key events reach the native queue and
 * are pumped into the game's Win32 key shim on device (first N only). */
static int g_key_logs, g_key_unmapped_logs, g_key_dropped_logs, g_pump_logs;

void android_input_keycode(int keycode, int down) {
    size_t i;
    for (i = 0; i < sizeof KEYMAP / sizeof KEYMAP[0]; ++i) {
        if (KEYMAP[i].code != keycode) continue;
        if (g_key_logs < 24) {
            g_key_logs++;
            fprintf(stderr, "[native][android] key code=%d down=%d -> vk=%02x sc=%02x ext=%d\n",
                    keycode, down ? 1 : 0, KEYMAP[i].vk, KEYMAP[i].sc, KEYMAP[i].ext);
        }
        pthread_mutex_lock(&g_lock);
        if (g_qhead - g_qtail < sizeof g_q / sizeof g_q[0]) {
            kev *e = &g_q[g_qhead++ % (sizeof g_q / sizeof g_q[0])];
            e->vk = KEYMAP[i].vk;
            e->sc = KEYMAP[i].sc;
            e->ext = KEYMAP[i].ext;
            e->down = down ? 1 : 0;
        } else if (g_key_dropped_logs < 8) {
            g_key_dropped_logs++;
            fprintf(stderr, "[native][android] key queue full, dropped code=%d\n", keycode);
        }
        pthread_mutex_unlock(&g_lock);
        return;
    }
    if (g_key_unmapped_logs < 8) {
        g_key_unmapped_logs++;
        fprintf(stderr, "[native][android] key code=%d down=%d unmapped\n",
                keycode, down ? 1 : 0);
    }
}

/* Delivered on the game thread, once per presented frame, in order. */
void android_input_pump(void) {
    for (;;) {
        kev e;
        int have = 0;
        pthread_mutex_lock(&g_lock);
        if (g_qtail != g_qhead) {
            e = g_q[g_qtail++ % (sizeof g_q / sizeof g_q[0])];
            have = 1;
        }
        pthread_mutex_unlock(&g_lock);
        if (!have) return;
        if (g_pump_logs < 24) {
            g_pump_logs++;
            fprintf(stderr, "[native][android] pump vk=%02x sc=%02x down=%d\n",
                    e.vk, e.sc, e.down);
        }
        isaac_input_key(e.vk, e.sc, e.ext, e.down);
    }
}
