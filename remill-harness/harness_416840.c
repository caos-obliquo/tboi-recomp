/* Host harness for 0x00416840: XML-ish tag-list parser (thiscall + 1 stack arg, ret 4). */
#include "harness_remill.h"
#include "ws_table.h"

extern void *sub_416840(void *state, uint32_t pc, void *mem);

static int g_417310_calls = 0;
static uint32_t g_417310_cur = 0;
static int g_4185b0_calls = 0;
static uint32_t g_4185b0_arg0 = 0, g_4185b0_arg1 = 0, g_4185b0_ecx = 0;
static int g_throw_calls = 0;
static uint32_t g_throw_obj = 0, g_throw_type = 0;

typedef struct { uint32_t node; uint32_t advance; } ParseStep;
static ParseStep g_script[8];
static int g_script_n = 0;
static int g_script_i = 0;

/* 0x417310: ECX=this (out ptr), [esp+4]=&param_1, ret 4 -> ESP+=8; returns node ptr in EAX. */
void *sub_417310(void *st, uint32_t pc, void *mem) {
  (void)pc;
  uint8_t *s = (uint8_t *)st;
  uint32_t esp = rd32(s + OFF_ESP);
  uint32_t argp = rd32((uint8_t *)mem + esp + 4);
  uint32_t cur = rd32((uint8_t *)mem + argp);
  g_417310_calls++;
  g_417310_cur = cur;
  uint32_t ret = 0;
  if (g_script_i < g_script_n) {
    ret = g_script[g_script_i].node;
    wr32((uint8_t *)mem + argp, cur + g_script[g_script_i].advance);
    g_script_i++;
  }
  wr32(s + OFF_EAX, ret);
  wr32(s + OFF_ESP, esp + 8u);
  return mem;
}

/* 0x4185b0: ECX=obj, [esp+4]=arg0, [esp+8]=arg1, ret 8 -> ESP+=12; returns ECX in EAX. */
void *sub_4185b0(void *st, uint32_t pc, void *mem) {
  (void)pc;
  uint8_t *s = (uint8_t *)st;
  uint32_t esp = rd32(s + OFF_ESP);
  uint32_t ecx = rd32(s + OFF_ECX);
  g_4185b0_calls++;
  g_4185b0_ecx = ecx;
  g_4185b0_arg0 = rd32((uint8_t *)mem + esp + 4);
  g_4185b0_arg1 = rd32((uint8_t *)mem + esp + 8);
  wr32(s + OFF_EAX, ecx);
  wr32(s + OFF_ESP, esp + 12u);
  return mem;
}

/* 0xb114db: _CxxThrowException cdecl with 2 stack args; never returns. */
void *sub_b114db(void *st, uint32_t pc, void *mem) {
  (void)pc;
  uint8_t *s = (uint8_t *)st;
  uint32_t esp = rd32(s + OFF_ESP);
  g_throw_calls++;
  g_throw_obj = rd32((uint8_t *)mem + esp + 4);
  g_throw_type = rd32((uint8_t *)mem + esp + 8);
  longjmp(g_jmp, 1);
  return mem;
}

static void reset_stubs(void) {
  g_417310_calls = 0;
  g_417310_cur = 0;
  g_4185b0_calls = 0;
  g_4185b0_arg0 = g_4185b0_arg1 = g_4185b0_ecx = 0;
  g_throw_calls = 0;
  g_throw_obj = g_throw_type = 0;
  g_script_n = 0;
  g_script_i = 0;
}

static void put_str(uint32_t addr, const char *s) {
  memcpy(guest + addr, s, strlen(s) + 1);
}

int main(void) {
  const uint32_t THIS = 0x00100000u;
  const uint32_t SP0 = 0x00f00000u;

  /* Load whitespace table at EXE VA 0xb3e660. */
  memcpy(guest + 0x00b3e660u, WS_TABLE, 256);

  /* Case 1: empty input, pre-seeded stale list nodes get their +0x10 cleared. */
  cpu_reset(0x00416840u, THIS, SP0);
  memcpy(guest + 0x00b3e660u, WS_TABLE, 256);
  reset_stubs();
  put_str(0x00200000u, "");
  wr32(guest + SP0 + 4, 0x00200000u);
  wr32(guest + THIS + 0x18, 0x00300000u);
  wr32(guest + 0x00300000u + 0x2c, 0x00300010u);
  wr32(guest + 0x00300000u + 0x10, 0xdeadbeefu);
  wr32(guest + 0x00300010u + 0x2c, 0u);
  wr32(guest + 0x00300010u + 0x10, 0xdeadbeefu);
  wr32(guest + THIS + 0x20, 0x00300100u);
  wr32(guest + 0x00300100u + 0x18, 0u);
  wr32(guest + 0x00300100u + 0x10, 0xdeadbeefu);
  if (setjmp(g_jmp) == 0) sub_416840(state, 0x00416840u, guest);
  check(g_return_seen && !g_error_seen && !g_missing_seen, "case1 returned normally");
  check(g_417310_calls == 0 && g_4185b0_calls == 0 && g_throw_calls == 0, "case1 no calls");
  check(rd32(guest + 0x00300000u + 0x10) == 0u, "case1 old node1 +0x10 cleared");
  check(rd32(guest + 0x00300010u + 0x10) == 0u, "case1 old node2 +0x10 cleared");
  check(rd32(guest + 0x00300100u + 0x10) == 0u, "case1 old list2 node +0x10 cleared");
  check(rd32(guest + THIS + 0x18) == 0u && rd32(guest + THIS + 0x20) == 0u,
        "case1 list head/tail cleared");
  check(get_esp() == SP0 + 8u, "case1 ret 4 popped (ESP=SP0+8)");

  /* Case 2: BOM + whitespace + single tag. */
  cpu_reset(0x00416840u, THIS, SP0);
  memcpy(guest + 0x00b3e660u, WS_TABLE, 256);
  reset_stubs();
  { static const unsigned char in[] = {0xef, 0xbb, 0xbf, ' ', '\t', '\r', '\n', '<', 'a', '>', 0};
    memcpy(guest + 0x00200000u, in, sizeof in); }
  wr32(guest + SP0 + 4, 0x00200000u);
  g_script[0].node = 0x00300200u;
  g_script[0].advance = 2u; /* parser already consumed '<'; stub reads tag through '>' */
  g_script_n = 1;
  if (setjmp(g_jmp) == 0) sub_416840(state, 0x00416840u, guest);
  check(g_return_seen && !g_error_seen, "case2 returned normally");
  check(g_417310_calls == 1, "case2 417310 called once");
  check(g_417310_cur == 0x00200008u, "case2 417310 saw pointer at tag content after '<'");
  check(rd32(guest + THIS + 0x18) == 0x00300200u, "case2 list head = node");
  check(rd32(guest + THIS + 0x1c) == 0x00300200u, "case2 list tail = node");
  check(rd32(guest + 0x00300200u + 0x10) == THIS, "case2 node+0x10 = this");
  check(rd32(guest + 0x00300200u + 0x28) == 0u, "case2 node+0x28 = 0");
  check(rd32(guest + 0x00300200u + 0x2c) == 0u, "case2 node+0x2c = 0");

  /* Case 3: two tags -> append path. */
  cpu_reset(0x00416840u, THIS, SP0);
  memcpy(guest + 0x00b3e660u, WS_TABLE, 256);
  reset_stubs();
  put_str(0x00200000u, "<a><b>");
  wr32(guest + SP0 + 4, 0x00200000u);
  g_script[0].node = 0x00300300u; g_script[0].advance = 2u;
  g_script[1].node = 0x00300320u; g_script[1].advance = 2u;
  g_script_n = 2;
  if (setjmp(g_jmp) == 0) sub_416840(state, 0x00416840u, guest);
  check(g_return_seen && !g_error_seen, "case3 returned normally");
  check(g_417310_calls == 2, "case3 417310 called twice");
  check(rd32(guest + THIS + 0x18) == 0x00300300u, "case3 head = node1");
  check(rd32(guest + THIS + 0x1c) == 0x00300320u, "case3 tail = node2");
  check(rd32(guest + 0x00300300u + 0x2c) == 0x00300320u, "case3 node1+0x2c = node2");
  check(rd32(guest + 0x00300320u + 0x28) == 0x00300300u, "case3 node2+0x28 = node1");
  check(rd32(guest + 0x00300320u + 0x10) == THIS, "case3 node2+0x10 = this");
  check(rd32(guest + 0x00300320u + 0x2c) == 0u, "case3 node2+0x2c = 0");

  /* Case 4: whitespace only. */
  cpu_reset(0x00416840u, THIS, SP0);
  memcpy(guest + 0x00b3e660u, WS_TABLE, 256);
  reset_stubs();
  put_str(0x00200000u, "  \t\r\n");
  wr32(guest + SP0 + 4, 0x00200000u);
  if (setjmp(g_jmp) == 0) sub_416840(state, 0x00416840u, guest);
  check(g_return_seen && !g_error_seen, "case4 returned normally");
  check(g_417310_calls == 0 && g_4185b0_calls == 0, "case4 no calls");

  /* Case 5: malformed (non-'<') -> sub_4185b0("expected <", ptr); _CxxThrowException. */
  cpu_reset(0x00416840u, THIS, SP0);
  memcpy(guest + 0x00b3e660u, WS_TABLE, 256);
  reset_stubs();
  put_str(0x00200000u, "x");
  wr32(guest + SP0 + 4, 0x00200000u);
  if (setjmp(g_jmp) == 0) sub_416840(state, 0x00416840u, guest);
  check(g_throw_calls == 1, "case5 CxxThrowException called");
  check(g_4185b0_calls == 1, "case5 4185b0 called once");
  check(g_4185b0_arg0 == 0x00b3dcb4u, "case5 4185b0 arg0 = 'expected <' literal");
  check(g_4185b0_arg1 == 0x00200000u, "case5 4185b0 arg1 = bad char ptr");
  check(g_throw_obj == g_4185b0_ecx, "case5 throw obj = 4185b0 ECX/EAX");
  check(g_throw_type == 0x00bfd8a0u, "case5 throw typeinfo = 0xbfd8a0");
  check(g_417310_calls == 0, "case5 417310 not called");

  printf("RESULT %s (%d failures), return_pc=0x%08x missing=%d error=%d\n",
         failures ? "FAIL" : "PASS", failures, g_return_pc, g_missing_seen,
         g_error_seen);
  return failures ? 1 : 0;
}
