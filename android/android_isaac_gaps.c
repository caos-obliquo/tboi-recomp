/* Strong implementations for 1.9.7.20 lifted-callee gaps (gu/missing.txt).
 *
 * The lifted tree leaves weak aborting stubs in stubs.c for functions the
 * lifter could not define. A strong definition here replaces the weak stub at
 * link time. Each function is transcribed from the PE (see disassembly in the
 * comment) and follows the guest callee ABI: pop the guest return address into
 * EIP and advance ESP by 4 (plus any ret N immediate).
 */
#include <string.h>

#include "isaac_host.h"

static inline void rc_ret(CpuState *restrict s) {
    s->EIP = isaac_r32(s->ESP);
    s->ESP += 4u;
}

/* 0x0042e3e0 -- 7 bytes:
 *
 *     8b 81 40 13 00 00   mov eax, dword ptr [ecx+0x1340]
 *     c3                  ret
 *
 * Reached indirectly at 0x008a60ba when the first run loads and a collectible
 * is added; without it the first run in the room traps with "unresolved indirect
 * call" and isaac_shutdown exits(1). __thiscall, no stack arguments, no flags. */
void sub_0042e3e0(CpuState *restrict s) {
    s->EAX = isaac_r32(s->ECX + 0x1340u);
    rc_ret(s);
}

/* Called by the host_trap.c hook emitted by build_android.py. Returns 1 when
 * the target was one of the unlifted gaps handled here. */
int isaac_android_gap_call(uint32_t target, CpuState *restrict s) {
    if (target == 0x0042e3e0u) {
        sub_0042e3e0(s);
        return 1;
    }
    return 0;
}
