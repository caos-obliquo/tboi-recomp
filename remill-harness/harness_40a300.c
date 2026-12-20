/* Host harness for 0x0040a300: x87/SSE floor-based update (thiscall, ECX=this, plain ret).
 * Layout: this+0 obj ptr, this+4 sub obj ptr, this+0x10 float fVar1, this+0x14 byte flag.
 * obj+0x104 float addC; subobj+0x30 int threshold; subobj+0x34 byte mode.
 */
#include <math.h>
#include "harness_remill.h"

extern void *sub_40a300(void *state, uint32_t pc, void *mem);

static int g_floor_calls = 0;
static double g_floor_arg = 0.0;
static int g_40b470_calls = 0;
static int g_409fd0_calls = 0;
static int32_t g_409fd0_arg = 0;

/* 0xb11877: floor thunk, cdecl, plain ret, arg double at [esp+4], returns double in x87 ST0. */
void *sub_b11877(void *st, uint32_t pc, void *mem) {
  (void)pc;
  uint8_t *s = (uint8_t *)st;
  uint32_t esp = rd32(s + OFF_ESP);
  double d = 0.0;
  memcpy(&d, (uint8_t *)mem + esp + 4, 8);
  g_floor_calls++;
  g_floor_arg = d;
  long double r = (long double)floor(d);
  memcpy(s + 2486, &r, 10); /* x87 ST0 (10-byte fp80) */
  wr32(s + OFF_ESP, esp + 4u);
  return mem;
}

/* 0x40b470: thiscall ECX=this, plain ret. */
void *sub_40b470(void *st, uint32_t pc, void *mem) {
  (void)st;
  (void)pc;
  g_40b470_calls++;
  return mem;
}

/* 0x409fd0: thiscall ECX=this, 1 stack arg, ret 4 -> ESP += 8. */
void *sub_409fd0(void *st, uint32_t pc, void *mem) {
  (void)pc;
  uint8_t *s = (uint8_t *)st;
  uint32_t esp = rd32(s + OFF_ESP);
  g_409fd0_calls++;
  g_409fd0_arg = (int32_t)rd32((uint8_t *)mem + esp + 4);
  wr32(s + OFF_ESP, esp + 8u);
  return mem;
}

static void setup(uint32_t f1_bits, uint32_t addc_bits, int32_t thr, uint8_t mode,
                  uint8_t flag, int with_sub) {
  cpu_reset(0x0040a300u, 0x00100000u, 0x00f00000u);
  wr32(guest + 0x00100000u, 0x00101000u);          /* this+0 obj */
  wr32(guest + 0x00100004u, with_sub ? 0x00102000u : 0u); /* this+4 subobj */
  wr32(guest + 0x00100010u, f1_bits);              /* this+0x10 float */
  guest[0x00100014u] = flag;                       /* this+0x14 byte */
  wr32(guest + 0x00101000u + 0x104u, addc_bits);   /* obj+0x104 float */
  wr32(guest + 0x00102000u + 0x30u, (uint32_t)thr); /* subobj+0x30 int */
  guest[0x00102000u + 0x34u] = mode;               /* subobj+0x34 byte */
  g_floor_calls = 0;
  g_floor_arg = 0.0;
  g_40b470_calls = 0;
  g_409fd0_calls = 0;
  g_409fd0_arg = 0;
}

static uint32_t fbits(float f) { uint32_t u; memcpy(&u, &f, 4); return u; }

int main(void) {
  /* Case 1: flag disabled -> no calls, no change. */
  setup(fbits(1.5f), fbits(2.9f), 3, 0, 0, 1);
  if (setjmp(g_jmp) == 0) sub_40a300(state, 0x0040a300u, guest);
  check(g_return_seen && !g_error_seen && !g_missing_seen, "case1 returned normally");
  check(g_floor_calls == 0 && g_40b470_calls == 0 && g_409fd0_calls == 0,
        "case1 disabled flag -> no calls");
  check(rd32(guest + 0x00100010u) == fbits(1.5f), "case1 fVar1 unchanged");
  check(guest[0x00100014u] == 0, "case1 flag unchanged");
  check(get_esp() == 0x00f00004u, "case1 plain ret popped 4");

  /* Case 2: subobj == 0 -> no calls. */
  setup(fbits(1.5f), fbits(2.9f), 3, 0, 1, 0);
  if (setjmp(g_jmp) == 0) sub_40a300(state, 0x0040a300u, guest);
  check(g_return_seen && !g_error_seen && !g_missing_seen, "case2 returned normally");
  check(g_floor_calls == 0 && g_40b470_calls == 0 && g_409fd0_calls == 0,
        "case2 null subobj -> no calls");

  /* Case 3: floor(fVar4)=1 < threshold=3 -> branch B: 409fd0(1), store fVar4, flag stays 1. */
  setup(fbits(1.5f), fbits(0.0f), 3, 0, 1, 1);
  if (setjmp(g_jmp) == 0) sub_40a300(state, 0x0040a300u, guest);
  check(g_return_seen && !g_error_seen && !g_missing_seen, "case3 returned normally");
  check(g_floor_calls == 1 && g_floor_arg == 1.5, "case3 one floor(1.5) call");
  check(g_409fd0_calls == 1 && g_409fd0_arg == 1, "case3 409fd0(arg=1)");
  check(g_40b470_calls == 0, "case3 no 40b470");
  check(rd32(guest + 0x00100010u) == fbits(1.5f), "case3 fVar1 = fVar4 = 1.5");
  check(guest[0x00100014u] == 1, "case3 flag unchanged");
  check(get_esp() == 0x00f00004u, "case3 ESP restored to entry+4");

  /* Case 4: fVar4=4.4, floor=4 >= thr=3, mode=0 -> floor(fVar1)=1 <= thr-1=2 ->
   * 409fd0(arg=1) then flag=0; fVar1 unchanged. */
  setup(fbits(1.5f), fbits(2.9f), 3, 0, 1, 1);
  if (setjmp(g_jmp) == 0) sub_40a300(state, 0x0040a300u, guest);
  check(g_return_seen && !g_error_seen && !g_missing_seen, "case4 returned normally");
  check(g_floor_calls == 2, "case4 two floor calls");
  check(g_floor_arg == 1.5, "case4 second floor arg is fVar1=1.5");
  check(g_409fd0_calls == 1 && g_409fd0_arg == 2, "case4 409fd0(arg=thr-1=2)");
  check(g_40b470_calls == 0, "case4 no 40b470");
  check(rd32(guest + 0x00100010u) == fbits(1.5f), "case4 fVar1 unchanged");
  check(guest[0x00100014u] == 0, "case4 flag cleared");

  /* Case 5: same threshold hit but mode=1 -> 40b470 only, return before clearing. */
  setup(fbits(1.5f), fbits(2.9f), 3, 1, 1, 1);
  if (setjmp(g_jmp) == 0) sub_40a300(state, 0x0040a300u, guest);
  check(g_return_seen && !g_error_seen && !g_missing_seen, "case5 returned normally");
  check(g_floor_calls == 1 && g_floor_arg == (double)4.4f, "case5 floor called once with fVar4");
  check(g_40b470_calls == 1, "case5 40b470 called once");
  check(g_409fd0_calls == 0, "case5 409fd0 not called");
  check(guest[0x00100014u] == 1, "case5 flag unchanged");
  check(rd32(guest + 0x00100010u) == fbits(1.5f), "case5 fVar1 unchanged");

  /* Case 6: thr=1, fVar1=1.5 -> floor(fVar1)=1 > thr-1=0 -> skip 409fd0, still clear flag. */
  setup(fbits(1.5f), fbits(2.9f), 1, 0, 1, 1);
  if (setjmp(g_jmp) == 0) sub_40a300(state, 0x0040a300u, guest);
  check(g_return_seen && !g_error_seen && !g_missing_seen, "case6 returned normally");
  check(g_floor_calls == 2, "case6 two floor calls");
  check(g_409fd0_calls == 0, "case6 409fd0 skipped");
  check(guest[0x00100014u] == 0, "case6 flag cleared");
  check(rd32(guest + 0x00100010u) == fbits(1.5f), "case6 fVar1 unchanged");

  /* Case 7: negative fVar1=-1.5, add=0, thr=5 -> floor=-2 < 5 -> 409fd0(-2), store -1.5. */
  setup(fbits(-1.5f), fbits(0.0f), 5, 0, 1, 1);
  if (setjmp(g_jmp) == 0) sub_40a300(state, 0x0040a300u, guest);
  check(g_return_seen && !g_error_seen && !g_missing_seen, "case7 returned normally");
  check(g_floor_calls == 1 && g_floor_arg == -1.5, "case7 floor(-1.5)");
  check(g_409fd0_calls == 1 && g_409fd0_arg == -2, "case7 409fd0(arg=-2)");
  check(rd32(guest + 0x00100010u) == fbits(-1.5f), "case7 fVar1 = fVar4 = -1.5");

  printf("RESULT %s (%d failures), return_pc=0x%08x missing=%d error=%d\n",
         failures ? "FAIL" : "PASS", failures, g_return_pc, g_missing_seen,
         g_error_seen);
  return failures ? 1 : 0;
}
