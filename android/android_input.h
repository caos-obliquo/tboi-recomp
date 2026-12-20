#ifndef ANDROID_INPUT_H
#define ANDROID_INPUT_H
#include <stdint.h>

/* Two input sources: 0 = on-screen touch controls, 1 = physical gamepad.
 * Sticks are in XInput orientation (X right positive, Y up positive),
 * buttons use the XInput wButtons bit layout the game's xinput shim reads:
 *   dpad up/down/left/right 0x1 0x2 0x4 0x8, start 0x10, back 0x20,
 *   L3 0x40, R3 0x80, LB 0x100, RB 0x200, A 0x1000, B 0x2000, X 0x4000, Y 0x8000
 * lt/rt are 0..255. */
void android_input_set(int src, int lx, int ly, int rx, int ry,
                       int buttons, int lt, int rt);
void android_input_keycode(int keycode, int down);
void android_input_pump(void);
#endif
