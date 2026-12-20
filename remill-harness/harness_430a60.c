/* Host harness for 0x00430a60: std::vector<unsigned int>::insert growth. */
#include "harness_remill.h"

extern void *sub_430a60(void *state, uint32_t pc, void *mem);

static int g_alloc_calls = 0;
static uint32_t g_alloc_size = 0;
static int g_throw = 0;

/* 0x40e180: ECX=size, plain ret, returns ptr in EAX. */
void *sub_40e180(void *st, uint32_t pc, void *mem) {
  (void)pc;
  uint8_t *s = (uint8_t *)st;
  uint32_t sz = rd32(s + OFF_ECX);
  g_alloc_calls++;
  g_alloc_size = sz;
  uint32_t p = 0x00500000u + (uint32_t)g_alloc_calls * 0x100u;
  wr32(s + OFF_EAX, p);
  wr32(s + OFF_ESP, rd32(s + OFF_ESP) + 4u);
  return mem;
}

/* 0xb1181d: memmove cdecl thunk, plain ret. */
void *sub_b1181d(void *st, uint32_t pc, void *mem) {
  (void)pc;
  uint8_t *s = (uint8_t *)st;
  uint32_t esp = rd32(s + OFF_ESP);
  uint32_t dst = rd32((uint8_t *)mem + esp + 4);
  uint32_t src = rd32((uint8_t *)mem + esp + 8);
  uint32_t n = rd32((uint8_t *)mem + esp + 12);
  memmove((uint8_t *)mem + dst, (uint8_t *)mem + src, n);
  wr32(s + OFF_EAX, dst);
  wr32(s + OFF_ESP, esp + 4u);
  return mem;
}

/* 0x41e640: _Change_array thiscall, ret 0xc. ECX=vector; args new_begin,size,cap. */
void *sub_41e640(void *st, uint32_t pc, void *mem) {
  (void)pc;
  uint8_t *s = (uint8_t *)st;
  uint32_t esp = rd32(s + OFF_ESP);
  uint32_t vec = rd32(s + OFF_ECX);
  uint32_t nb = rd32((uint8_t *)mem + esp + 4);
  uint32_t nsz = rd32((uint8_t *)mem + esp + 8);
  uint32_t ncap = rd32((uint8_t *)mem + esp + 12);
  wr32((uint8_t *)mem + vec + 0, nb);
  wr32((uint8_t *)mem + vec + 4, nb + nsz * 4u);
  wr32((uint8_t *)mem + vec + 8, nb + ncap * 4u);
  wr32(s + OFF_ESP, esp + 16u);
  return mem;
}

/* 0x416e90 and 0x40e160 throw (no return). Signal via longjmp. */
void *sub_416e90(void *st, uint32_t pc, void *mem) {
  (void)st; (void)pc; (void)mem;
  g_throw = 1;
  longjmp(g_jmp, 1);
  return mem;
}
void *sub_40e160(void *st, uint32_t pc, void *mem) {
  (void)st; (void)pc; (void)mem;
  g_throw = 1;
  longjmp(g_jmp, 1);
  return mem;
}

#define VEC 0x00100000u
#define BUF 0x00300000u

static void setup_vec(uint32_t begin, uint32_t end, uint32_t cap) {
  wr32(guest + VEC + 0, begin);
  wr32(guest + VEC + 4, end);
  wr32(guest + VEC + 8, cap);
}

int main(void) {
  /* Case 1: empty vector insertion. */
  cpu_reset(0x00430a60u, VEC, 0x00f00000u);
  g_alloc_calls = 0;
  setup_vec(0, 0, 0);
  wr32(guest + 0x00f00004u, 0u);          /* param_1 = begin (append) */
  wr32(guest + 0x00f00008u, 0x00200000u); /* param_2 = value ptr */
  wr32(guest + 0x00200000u, 0x11111111u);
  if (setjmp(g_jmp) == 0) sub_430a60(state, 0x00430a60u, guest);
  check(g_return_seen && !g_error_seen && !g_missing_seen && !g_throw, "case1 returned");
  check(g_alloc_calls == 1 && g_alloc_size == 4u, "case1 alloc 4 bytes");
  uint32_t p = rd32(guest + VEC);
  check(p == 0x00500100u, "case1 vec begin = alloc ptr");
  check(rd32(guest + VEC + 4) == p + 4u, "case1 vec end = p+4");
  check(rd32(guest + VEC + 8) == p + 4u, "case1 vec cap = p+4");
  check(rd32(guest + p) == 0x11111111u, "case1 value stored");
  check(get_eax() == p, "case1 returns puVar2");
  check(get_esp() == 0x00f0000cu, "case1 ret 8 popped (ESP=0xf0000c)");

  /* Case 2: append to vector of 2 (cap=2). old=[a,b] -> [a,b,v]. */
  cpu_reset(0x00430a60u, VEC, 0x00f00000u);
  g_alloc_calls = 0;
  setup_vec(BUF, BUF + 8u, BUF + 8u);
  wr32(guest + BUF + 0, 0xaaaa0001u);
  wr32(guest + BUF + 4, 0xbbbb0002u);
  wr32(guest + 0x00f00004u, BUF + 8u);    /* param_1 = end */
  wr32(guest + 0x00f00008u, 0x00200000u);
  wr32(guest + 0x00200000u, 0x33333333u);
  if (setjmp(g_jmp) == 0) sub_430a60(state, 0x00430a60u, guest);
  check(g_return_seen && !g_error_seen && !g_throw, "case2 returned");
  check(g_alloc_calls == 1 && g_alloc_size == 12u, "case2 alloc 12 bytes (cap 3)");
  p = rd32(guest + VEC);
  check(p == 0x00500100u, "case2 new begin");
  check(rd32(guest + p + 0) == 0xaaaa0001u, "case2 elem0 copied");
  check(rd32(guest + p + 4) == 0xbbbb0002u, "case2 elem1 copied");
  check(rd32(guest + p + 8) == 0x33333333u, "case2 new value at index 2");
  check(rd32(guest + VEC + 4) == p + 12u && rd32(guest + VEC + 8) == p + 12u,
        "case2 end/cap = p+12");
  check(get_eax() == p + 8u, "case2 returns index-2 ptr");

  /* Case 3: insert at front of vector of 2 -> [v,a,b]. */
  cpu_reset(0x00430a60u, VEC, 0x00f00000u);
  g_alloc_calls = 0;
  setup_vec(BUF, BUF + 8u, BUF + 8u);
  wr32(guest + BUF + 0, 0xaaaa0001u);
  wr32(guest + BUF + 4, 0xbbbb0002u);
  wr32(guest + 0x00f00004u, BUF);         /* param_1 = begin */
  wr32(guest + 0x00f00008u, 0x00200000u);
  wr32(guest + 0x00200000u, 0x33333333u);
  if (setjmp(g_jmp) == 0) sub_430a60(state, 0x00430a60u, guest);
  check(g_return_seen && !g_error_seen && !g_throw, "case3 returned");
  p = rd32(guest + VEC);
  check(rd32(guest + p + 0) == 0x33333333u, "case3 value at index 0");
  check(rd32(guest + p + 4) == 0xaaaa0001u, "case3 old0 shifted to 1");
  check(rd32(guest + p + 8) == 0xbbbb0002u, "case3 old1 shifted to 2");
  check(get_eax() == p, "case3 returns begin ptr");

  /* Case 4: insert at index 1 of vector of 2 -> [a,v,b]. */
  cpu_reset(0x00430a60u, VEC, 0x00f00000u);
  g_alloc_calls = 0;
  setup_vec(BUF, BUF + 8u, BUF + 8u);
  wr32(guest + BUF + 0, 0xaaaa0001u);
  wr32(guest + BUF + 4, 0xbbbb0002u);
  wr32(guest + 0x00f00004u, BUF + 4u);
  wr32(guest + 0x00f00008u, 0x00200000u);
  wr32(guest + 0x00200000u, 0x33333333u);
  if (setjmp(g_jmp) == 0) sub_430a60(state, 0x00430a60u, guest);
  check(g_return_seen && !g_error_seen && !g_throw, "case4 returned");
  p = rd32(guest + VEC);
  check(rd32(guest + p + 0) == 0xaaaa0001u, "case4 old0 in place");
  check(rd32(guest + p + 4) == 0x33333333u, "case4 value at index 1");
  check(rd32(guest + p + 8) == 0xbbbb0002u, "case4 old1 shifted to 2");

  /* Case 5: size 0, cap 4 -> growth cap = cap + cap/2 = 6, alloc 24. */
  cpu_reset(0x00430a60u, VEC, 0x00f00000u);
  g_alloc_calls = 0;
  setup_vec(BUF, BUF, BUF + 16u);
  wr32(guest + 0x00f00004u, BUF);
  wr32(guest + 0x00f00008u, 0x00200000u);
  wr32(guest + 0x00200000u, 0x44444444u);
  if (setjmp(g_jmp) == 0) sub_430a60(state, 0x00430a60u, guest);
  check(g_return_seen && !g_error_seen && !g_throw, "case5 returned");
  check(g_alloc_calls == 1 && g_alloc_size == 24u, "case5 growth cap 6 -> alloc 24");
  p = rd32(guest + VEC);
  check(rd32(guest + p) == 0x44444444u, "case5 value stored");
  check(rd32(guest + VEC + 4) == p + 4u, "case5 end = p+4");
  check(rd32(guest + VEC + 8) == p + 24u, "case5 cap = p+24");

  printf("RESULT %s (%d failures), return_pc=0x%08x missing=%d error=%d\n",
         failures ? "FAIL" : "PASS", failures, g_return_pc, g_missing_seen,
         g_error_seen);
  return failures ? 1 : 0;
}
