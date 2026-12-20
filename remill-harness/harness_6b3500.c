/* Host harness for 0x006b3500: predicate (thiscall ECX=this, 1 stack arg, ret 4). */
#include "harness_remill.h"

extern void *sub_6b3500(void *state, uint32_t pc, void *mem);

static int g_6afe00_calls = 0;
static uint32_t g_6afe00_arg = 0;
static int g_6afe00_ret = 0;
static int g_418940_calls = 0;
static uint32_t g_418940_arg0 = 0, g_418940_arg1 = 0, g_418940_ecx = 0;
static int g_418940_ret = 0;
static int g_6af7f0_calls = 0;
static uint32_t g_6af7f0_arg = 0;
static uint32_t g_6af7f0_ret = 0;

/* 0x6afe00: 1 stack arg at [esp+4], ret 4 -> ESP+=8; returns byte in AL. */
void *sub_6afe00(void *st, uint32_t pc, void *mem) {
  (void)pc;
  uint8_t *s = (uint8_t *)st;
  uint32_t esp = rd32(s + OFF_ESP);
  g_6afe00_calls++;
  g_6afe00_arg = rd32((uint8_t *)mem + esp + 4);
  wr32(s + OFF_EAX, (uint32_t)g_6afe00_ret);
  wr32(s + OFF_ESP, esp + 8u);
  return mem;
}

/* 0x418940: ECX=this, 2 stack args, ret 8 -> ESP+=12; returns AL bool. */
void *sub_418940(void *st, uint32_t pc, void *mem) {
  (void)pc;
  uint8_t *s = (uint8_t *)st;
  uint32_t esp = rd32(s + OFF_ESP);
  g_418940_calls++;
  g_418940_ecx = rd32(s + OFF_ECX);
  g_418940_arg0 = rd32((uint8_t *)mem + esp + 4);
  g_418940_arg1 = rd32((uint8_t *)mem + esp + 8);
  wr32(s + OFF_EAX, (uint32_t)g_418940_ret);
  wr32(s + OFF_ESP, esp + 12u);
  return mem;
}

/* 0x6af7f0: ECX=arg, no stack arg, plain ret -> ESP+=4; returns ptr in EAX. */
void *sub_6af7f0(void *st, uint32_t pc, void *mem) {
  (void)pc;
  uint8_t *s = (uint8_t *)st;
  uint32_t esp = rd32(s + OFF_ESP);
  g_6af7f0_calls++;
  g_6af7f0_arg = rd32(s + OFF_ECX);
  wr32(s + OFF_EAX, g_6af7f0_ret);
  wr32(s + OFF_ESP, esp + 4u);
  return mem;
}

static const uint32_t THIS = 0x00100000u;
static const uint32_t SP0 = 0x00f00000u;
static const uint32_t GLOB = 0x00400000u;
static const uint32_t PARAM1 = 0x00500000u;
static const uint32_t TMPOBJ = 0x00600000u;

static void reset_stubs(void) {
  g_6afe00_calls = 0; g_6afe00_arg = 0; g_6afe00_ret = 0;
  g_418940_calls = 0; g_418940_arg0 = g_418940_arg1 = g_418940_ecx = 0; g_418940_ret = 0;
  g_6af7f0_calls = 0; g_6af7f0_arg = 0; g_6af7f0_ret = 0;
}

/* Common valid setup: flag at GLOB+0x26628, this +0x188 = 2. */
static void setup(uint32_t flag, uint32_t this_28, uint32_t param1) {
  cpu_reset(0x006b3500u, THIS, SP0);
  reset_stubs();
  wr32(guest + 0x00c9a5f8u, GLOB);
  wr32(guest + GLOB + 0x26628u, flag);
  wr32(guest + SP0 + 4, param1);
  wr32(guest + THIS + 0x28, this_28);
  wr32(guest + THIS + 0x188, 2u);
  guest[THIS + 0x3b0] = 0;
  guest[THIS + 0x173] = 0;
  wr32(guest + THIS + 0x168, 0u);
}

static void run(void) { sub_6b3500(state, 0x006b3500u, guest); }

int main(void) {
  /* Case 1: flag=0, valid type 14, 418940=0, param_1=0 -> returns 1. */
  setup(0u, 14u, 0u);
  g_418940_ret = 0;
  if (setjmp(g_jmp) == 0) run();
  check(g_return_seen && !g_error_seen, "case1 returned normally");
  check((get_eax() & 0xff) == 1u, "case1 returns 1");
  check(g_418940_calls == 1 && g_418940_ecx == THIS &&
        g_418940_arg0 == 0x10u && g_418940_arg1 == 0u,
        "case1 418940(ECX=this, 0x10, 0)");
  check(g_6afe00_calls == 0 && g_6af7f0_calls == 0, "case1 no other helpers");
  check(get_esp() == SP0 + 8u, "case1 ret 4 popped (ESP=SP0+8)");

  /* Case 2: flag=0, invalid type 9 (<10) -> returns 0, no helper calls. */
  setup(0u, 9u, 0u);
  if (setjmp(g_jmp) == 0) run();
  check(g_return_seen && (get_eax() & 0xff) == 0u, "case2 invalid type returns 0");
  check(g_418940_calls == 0 && g_6afe00_calls == 0 && g_6af7f0_calls == 0,
        "case2 no helper calls");

  /* Case 3: flag=0, valid type 0x3e7, param_1!=0, type bit clear -> returns 1, no 6af7f0. */
  setup(0u, 0x3e7u, PARAM1);
  g_418940_ret = 0;
  if (setjmp(g_jmp) == 0) run();
  check(g_return_seen && (get_eax() & 0xff) == 1u, "case3 returns 1 (bit 0x20000000 clear)");
  check(g_6af7f0_calls == 0, "case3 6af7f0 not called");

  /* Case 4: flag=0, this type bit set, param_1!=0, 6af7f0 returns obj with bit clear and type 2 -> 1. */
  setup(0u, 20u, PARAM1);
  g_418940_ret = 0;
  wr32(guest + THIS + 0x168, 0x20000000u);
  g_6af7f0_ret = TMPOBJ;
  wr32(guest + TMPOBJ + 0x168, 0u);
  wr32(guest + TMPOBJ + 0x28, 2u);
  if (setjmp(g_jmp) == 0) run();
  check(g_return_seen && (get_eax() & 0xff) == 1u, "case4 returns 1 (tmp bit clear, type 2)");
  check(g_6af7f0_calls == 1 && g_6af7f0_arg == PARAM1,
        "case4 6af7f0 called with ECX=param_1");

  /* Case 5a: 6af7f0 tmp type 1 -> returns 0. */
  setup(0u, 20u, PARAM1);
  g_418940_ret = 0;
  wr32(guest + THIS + 0x168, 0x20000000u);
  g_6af7f0_ret = TMPOBJ;
  wr32(guest + TMPOBJ + 0x168, 0u);
  wr32(guest + TMPOBJ + 0x28, 1u);
  if (setjmp(g_jmp) == 0) run();
  check(g_return_seen && (get_eax() & 0xff) == 0u, "case5a tmp type 1 returns 0");

  /* Case 5b: 6af7f0 tmp type 3 -> returns 0. */
  setup(0u, 20u, PARAM1);
  g_418940_ret = 0;
  wr32(guest + THIS + 0x168, 0x20000000u);
  g_6af7f0_ret = TMPOBJ;
  wr32(guest + TMPOBJ + 0x168, 0u);
  wr32(guest + TMPOBJ + 0x28, 3u);
  if (setjmp(g_jmp) == 0) run();
  check(g_return_seen && (get_eax() & 0xff) == 0u, "case5b tmp type 3 returns 0");

  /* Case 5c: 6af7f0 tmp bit 0x20000000 set -> returns 0. */
  setup(0u, 20u, PARAM1);
  g_418940_ret = 0;
  wr32(guest + THIS + 0x168, 0x20000000u);
  g_6af7f0_ret = TMPOBJ;
  wr32(guest + TMPOBJ + 0x168, 0x20000000u);
  wr32(guest + TMPOBJ + 0x28, 2u);
  if (setjmp(g_jmp) == 0) run();
  check(g_return_seen && (get_eax() & 0xff) == 0u, "case5c tmp bit set returns 0");

  /* Case 6: flag=2, param_1=0, this type 1 -> shortcut bl=1, 418940=0 -> returns 1. */
  setup(2u, 1u, 0u);
  g_418940_ret = 0;
  if (setjmp(g_jmp) == 0) run();
  check(g_return_seen && (get_eax() & 0xff) == 1u, "case6 flag>=2 type 1 shortcut returns 1");
  check(g_6afe00_calls == 0, "case6 6afe00 not called (param_1=0)");

  /* Case 7: flag=2, param_1 type 1 and 6afe00 != 0 -> early return 0. */
  setup(2u, 14u, PARAM1);
  wr32(guest + PARAM1 + 0x28, 1u);
  g_6afe00_ret = 1;
  if (setjmp(g_jmp) == 0) run();
  check(g_return_seen && (get_eax() & 0xff) == 0u, "case7 returns 0 early on 6afe00");
  check(g_6afe00_calls == 1 && g_6afe00_arg == PARAM1, "case7 6afe00(param_1)");
  check(g_418940_calls == 0, "case7 418940 not called");

  /* Case 8: flag=2, param_1 type 1 but 6afe00 == 0 -> continues; 418940=1, type 1 -> 0. */
  setup(2u, 1u, PARAM1);
  wr32(guest + PARAM1 + 0x28, 1u);
  g_6afe00_ret = 0;
  g_418940_ret = 1;
  if (setjmp(g_jmp) == 0) run();
  check(g_return_seen && (get_eax() & 0xff) == 0u,
        "case8 418940=1 with type 1 not in {0x322,0x362} returns 0");
  check(g_6afe00_calls == 1 && g_418940_calls == 1, "case8 both helpers called");

  /* Case 9a/b: 418940=1, type 0x322 and 0x362 are exempt -> param_1=0 returns 1. */
  setup(0u, 0x322u, 0u);
  g_418940_ret = 1;
  if (setjmp(g_jmp) == 0) run();
  check(g_return_seen && (get_eax() & 0xff) == 1u, "case9a type 0x322 exempt returns 1");
  setup(0u, 0x362u, 0u);
  g_418940_ret = 1;
  if (setjmp(g_jmp) == 0) run();
  check(g_return_seen && (get_eax() & 0xff) == 1u, "case9b type 0x362 exempt returns 1");

  /* Case 10: guard fields: this+0x188==0 or ==1, bytes 0x3b0 / 0x173 nonzero -> 0. */
  setup(0u, 14u, 0u);
  wr32(guest + THIS + 0x188, 0u); g_418940_ret = 0;
  if (setjmp(g_jmp) == 0) run();
  check(g_return_seen && (get_eax() & 0xff) == 0u, "case10a this+0x188=0 returns 0");
  check(g_418940_calls == 0, "case10a 418940 short-circuited");
  setup(0u, 14u, 0u);
  wr32(guest + THIS + 0x188, 1u); g_418940_ret = 0;
  if (setjmp(g_jmp) == 0) run();
  check(g_return_seen && (get_eax() & 0xff) == 0u, "case10b this+0x188=1 returns 0");
  setup(0u, 14u, 0u);
  guest[THIS + 0x3b0] = 1; g_418940_ret = 0;
  if (setjmp(g_jmp) == 0) run();
  check(g_return_seen && (get_eax() & 0xff) == 0u, "case10c byte+0x3b0 returns 0");
  setup(0u, 14u, 0u);
  guest[THIS + 0x173] = 1; g_418940_ret = 0;
  if (setjmp(g_jmp) == 0) run();
  check(g_return_seen && (get_eax() & 0xff) == 0u, "case10d byte+0x173 returns 0");

  printf("RESULT %s (%d failures), return_pc=0x%08x missing=%d error=%d\n",
         failures ? "FAIL" : "PASS", failures, g_return_pc, g_missing_seen,
         g_error_seen);
  return failures ? 1 : 0;
}
