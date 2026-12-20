/* Host harness for 0x004223a0: std::string-like two-part ctor (stdcall, ret 0x18). */
#include "harness_remill.h"

extern void *sub_4223a0(void *state, uint32_t pc, void *mem);

static int g_alloc_calls = 0;
static uint32_t g_alloc_size = 0;

/* 0x40e180: ECX=size, plain ret, returns ptr in EAX. Bump allocator. */
void *sub_40e180(void *st, uint32_t pc, void *mem) {
  (void)pc;
  uint32_t sz = rd32((uint8_t *)st + OFF_ECX);
  g_alloc_calls++;
  g_alloc_size = sz;
  uint32_t p = 0x00500000u + (uint32_t)g_alloc_calls * 0x100u;
  wr32((uint8_t *)st + OFF_EAX, p);
  wr32((uint8_t *)st + OFF_ESP, rd32((uint8_t *)st + OFF_ESP) + 4u);
  return mem;
}

/* 0xb114cf: memcpy cdecl thunk, plain ret. */
void *sub_b114cf(void *st, uint32_t pc, void *mem) {
  (void)pc;
  uint8_t *s = (uint8_t *)st;
  uint32_t esp = rd32(s + OFF_ESP);
  uint32_t dst = rd32((uint8_t *)mem + esp + 4);
  uint32_t src = rd32((uint8_t *)mem + esp + 8);
  uint32_t n = rd32((uint8_t *)mem + esp + 12);
  memcpy((uint8_t *)mem + dst, (uint8_t *)mem + src, n);
  wr32(s + OFF_EAX, dst);
  wr32(s + OFF_ESP, esp + 4u);
  return mem;
}

int main(void) {
  /* Case 1: total = 5 <= 15 -> inline storage at this+0, cap 0xf. */
  cpu_reset(0x004223a0u, 0x00100000u, 0x00f00000u);
  g_alloc_calls = 0;
  wr32(guest + 0x00f0000cu, 0x00200000u); /* [ebp+0x10] src1 */
  wr32(guest + 0x00f00010u, 2u);          /* [ebp+0x14] len1 */
  wr32(guest + 0x00f00014u, 0x00200010u); /* [ebp+0x18] src2 */
  wr32(guest + 0x00f00018u, 3u);          /* [ebp+0x1c] len2 */
  memcpy(guest + 0x00200000u, "ab", 2);
  memcpy(guest + 0x00200010u, "cde", 3);
  if (setjmp(g_jmp) == 0) sub_4223a0(state, 0x004223a0u, guest);
  check(g_return_seen && !g_error_seen && !g_missing_seen, "case1 returned normally");
  check(g_alloc_calls == 0, "case1 no allocation");
  check(rd32(guest + 0x00100010u) == 5u, "case1 this+0x10 size = 5");
  check(rd32(guest + 0x00100014u) == 0xfu, "case1 this+0x14 cap = 15");
  check(memcmp(guest + 0x00100000u, "abcde", 6) == 0, "case1 inline bytes = abcde\\0");
  check(get_eax() == 0x00100000u, "case1 returns this in EAX");
  check(get_esp() == 0x00f0001cu, "case1 stdcall popped 0x18 (ESP=0xf0001c)");

  /* Case 2: total = 20 > 15 -> heap, cap = 20|0xf = 0x1f, alloc cap+1 = 0x20. */
  cpu_reset(0x004223a0u, 0x00100000u, 0x00f00000u);
  g_alloc_calls = 0;
  wr32(guest + 0x00f0000cu, 0x00200000u);
  wr32(guest + 0x00f00010u, 10u);
  wr32(guest + 0x00f00014u, 0x00200040u);
  wr32(guest + 0x00f00018u, 10u);
  for (int i = 0; i < 10; i++) guest[0x00200000u + i] = (uint8_t)('a' + i);
  for (int i = 0; i < 10; i++) guest[0x00200040u + i] = (uint8_t)('A' + i);
  if (setjmp(g_jmp) == 0) sub_4223a0(state, 0x004223a0u, guest);
  check(g_return_seen && !g_error_seen && !g_missing_seen, "case2 returned normally");
  check(g_alloc_calls == 1 && g_alloc_size == 0x20u, "case2 one alloc of cap+1 = 0x20");
  check(rd32(guest + 0x00100010u) == 20u, "case2 size = 20");
  check(rd32(guest + 0x00100014u) == 0x1fu, "case2 cap = 0x1f");
  uint32_t p = rd32(guest + 0x00100000u);
  check(p == 0x00500100u, "case2 this+0 = heap ptr");
  check(memcmp(guest + p, "abcdefghijABCDEFGHIJ", 21) == 0, "case2 heap bytes + NUL");

  /* Case 3: total = 16 -> cap = max(16|0xf=0x1f, 0x16) = 0x1f. */
  cpu_reset(0x004223a0u, 0x00100000u, 0x00f00000u);
  g_alloc_calls = 0;
  wr32(guest + 0x00f0000cu, 0x00200000u);
  wr32(guest + 0x00f00010u, 16u);
  wr32(guest + 0x00f00014u, 0x00200040u);
  wr32(guest + 0x00f00018u, 0u);
  if (setjmp(g_jmp) == 0) sub_4223a0(state, 0x004223a0u, guest);
  check(g_return_seen && !g_error_seen && !g_missing_seen, "case3 returned normally");
  check(rd32(guest + 0x00100010u) == 16u && rd32(guest + 0x00100014u) == 0x1fu,
        "case3 size 16 cap 0x1f");
  check(g_alloc_calls == 1 && g_alloc_size == 0x20u, "case3 alloc 0x20");

  printf("RESULT %s (%d failures), return_pc=0x%08x missing=%d error=%d\n",
         failures ? "FAIL" : "PASS", failures, g_return_pc, g_missing_seen,
         g_error_seen);
  return failures ? 1 : 0;
}
