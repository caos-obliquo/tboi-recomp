/* Host harness for 0x004d5850: MSVC std::_Tree::erase(key) thiscall, ret 4. */
#include "harness_remill.h"

extern void *sub_4d5850(void *state, uint32_t pc, void *mem);

#define NODE_LEFT   0x00u
#define NODE_PARENT 0x04u
#define NODE_RIGHT  0x08u
#define NODE_COLOR  0x0cu
#define NODE_ISNIL  0x0du
#define NODE_KEY    0x10u

static int g_erase_calls = 0;
static uint32_t g_erase_nodes[16];
static int g_free_calls = 0;
static uint32_t g_free_ptrs[16];
static uint32_t g_free_sizes[16];
static int g_erase_tree_calls = 0;
static uint32_t g_erase_tree_root = 0;

static uint32_t rdnode(uint8_t *mem, uint32_t n, uint32_t off) {
  return rd32(mem + n + off);
}
static int is_nil(uint8_t *mem, uint32_t n) { return mem[n + NODE_ISNIL] != 0; }

/* 0x415cf0: operator++ on iterator (ECX = pointer to node-pointer slot).
   Writes successor back to *ECX. Plain ret. */
void *sub_415cf0(void *st, uint32_t pc, void *mem) {
  (void)pc;
  uint8_t *s = (uint8_t *)st;
  uint32_t slot = rd32(s + OFF_ECX);
  uint32_t n = rd32((uint8_t *)mem + slot);
  uint32_t next;
  uint8_t *m = (uint8_t *)mem;
  if (!is_nil(m, rdnode(m, n, NODE_RIGHT))) {
    uint32_t cur = rdnode(m, n, NODE_RIGHT);
    while (!is_nil(m, rdnode(m, cur, NODE_LEFT)))
      cur = rdnode(m, cur, NODE_LEFT);
    next = cur;
  } else {
    uint32_t p = rdnode(m, n, NODE_PARENT);
    uint32_t cur = n;
    while (!is_nil(m, p) && cur == rdnode(m, p, NODE_RIGHT)) {
      cur = p;
      p = rdnode(m, p, NODE_PARENT);
    }
    next = p;
  }
  wr32(m + slot, next);
  wr32(s + OFF_EAX, slot);
  wr32(s + OFF_ESP, rd32(s + OFF_ESP) + 4u);
  return mem;
}

/* 0x416ff0: thiscall + 1 stack arg (node ptr), ret 4. Returns node ptr. */
void *sub_416ff0(void *st, uint32_t pc, void *mem) {
  (void)pc;
  uint8_t *s = (uint8_t *)st;
  uint32_t esp = rd32(s + OFF_ESP);
  uint32_t node = rd32((uint8_t *)mem + esp + 4);
  if (g_erase_calls < 16) g_erase_nodes[g_erase_calls] = node;
  g_erase_calls++;
  wr32(s + OFF_EAX, node);
  wr32(s + OFF_ESP, esp + 8u);
  return mem;
}

/* 0xb1000c: cdecl-style wrapper: stack [esp+4]=ptr, [esp+8]=0x14; plain ret. */
void *sub_b1000c(void *st, uint32_t pc, void *mem) {
  (void)pc;
  uint8_t *s = (uint8_t *)st;
  uint32_t esp = rd32(s + OFF_ESP);
  uint32_t p = rd32((uint8_t *)mem + esp + 4);
  uint32_t sz = rd32((uint8_t *)mem + esp + 8);
  if (g_free_calls < 16) {
    g_free_ptrs[g_free_calls] = p;
    g_free_sizes[g_free_calls] = sz;
  }
  g_free_calls++;
  wr32(s + OFF_EAX, 0u);
  wr32(s + OFF_ESP, esp + 4u);
  return mem;
}

/* 0x4253e0: thiscall + 2 stack args, ret 8 (ESP += 12). */
void *sub_4253e0(void *st, uint32_t pc, void *mem) {
  (void)pc;
  uint8_t *s = (uint8_t *)st;
  uint32_t esp = rd32(s + OFF_ESP);
  g_erase_tree_root = rd32((uint8_t *)mem + esp + 8);
  g_erase_tree_calls++;
  wr32(s + OFF_EAX, 0u);
  wr32(s + OFF_ESP, esp + 12u);
  return mem;
}

/* Build 3-node tree: root B(20), left A(10), right C(30).
   this=0x00100000, head=0x00200000, A=0x00200100, B=0x00200200, C=0x00200300. */
static void build_tree(void) {
  uint32_t head = 0x00200000u, A = 0x00200100u, B = 0x00200200u, C = 0x00200300u;
  memset(guest + head, 0, 0x40);
  memset(guest + A, 0, 0x20);
  memset(guest + B, 0, 0x20);
  memset(guest + C, 0, 0x20);
  guest[head + NODE_ISNIL] = 1;
  wr32(guest + head + NODE_LEFT, A);   /* leftmost */
  wr32(guest + head + NODE_PARENT, B); /* root */
  wr32(guest + head + NODE_RIGHT, C);  /* rightmost */
  wr32(guest + A + NODE_KEY, 10);
  wr32(guest + B + NODE_KEY, 20);
  wr32(guest + C + NODE_KEY, 30);
  /* A: parent B, nil children */
  wr32(guest + A + NODE_PARENT, B);
  wr32(guest + A + NODE_LEFT, head); wr32(guest + A + NODE_RIGHT, head);
  /* C: parent B, nil children */
  wr32(guest + C + NODE_PARENT, B);
  wr32(guest + C + NODE_LEFT, head); wr32(guest + C + NODE_RIGHT, head);
  /* B: root, parent head, children A/C */
  wr32(guest + B + NODE_PARENT, head);
  wr32(guest + B + NODE_LEFT, A); wr32(guest + B + NODE_RIGHT, C);
  /* tree object */
  wr32(guest + 0x00100000u, head);
  wr32(guest + 0x00100004u, 3u);
}

static void reset_counters(void) {
  g_erase_calls = 0;
  g_free_calls = 0;
  g_erase_tree_calls = 0;
  g_erase_tree_root = 0;
}

static void run_erase(uint32_t key) {
  cpu_reset(0x004d5850u, 0x00100000u, 0x00f00000u);
  build_tree();
  wr32(guest + 0x00f00004u, 0x00d00000u); /* [esp+4] = &key */
  wr32(guest + 0x00d00000u, key);
  reset_counters();
  if (setjmp(g_jmp) == 0) sub_4d5850(state, 0x004d5850u, guest);
}

static void run_erase_equal(uint32_t key) {
  cpu_reset(0x004d5850u, 0x00100000u, 0x00f00000u);
  build_tree();
  wr32(guest + 0x00200100u + NODE_KEY, 10u);
  wr32(guest + 0x00200200u + NODE_KEY, 10u);
  wr32(guest + 0x00200300u + NODE_KEY, 10u);
  wr32(guest + 0x00f00004u, 0x00d00000u);
  wr32(guest + 0x00d00000u, key);
  reset_counters();
  if (setjmp(g_jmp) == 0) sub_4d5850(state, 0x004d5850u, guest);
}

int main(void) {
  /* Case 1: erase 5 (below min) -> 0, no erase/free calls, no erase-all. */
  run_erase(5);
  check(g_return_seen && !g_error_seen && !g_missing_seen, "case1 returned");
  check(get_eax() == 0u, "case1 count 0");
  check(g_erase_calls == 0, "case1 no erase loop");
  check(g_erase_tree_calls == 0, "case1 no erase-all");
  check(get_esp() == 0x00f00008u, "case1 ret 4 popped (ESP=0xf00008)");

  /* Case 2: erase 10 -> 1, erases A only, frees A with size 0x14. */
  run_erase(10);
  check(g_return_seen && !g_error_seen && !g_missing_seen, "case2 returned");
  check(get_eax() == 1u, "case2 count 1");
  check(g_erase_calls == 1 && g_erase_nodes[0] == 0x00200100u, "case2 erased A");
  check(g_free_calls == 1 && g_free_ptrs[0] == 0x00200100u &&
            g_free_sizes[0] == 0x14u, "case2 freed A size 0x14");
  check(g_erase_tree_calls == 0, "case2 no erase-all");

  /* Case 3: erase 20 -> 1, erases B. */
  run_erase(20);
  check(g_return_seen && !g_error_seen && !g_missing_seen, "case3 returned");
  check(get_eax() == 1u, "case3 count 1");
  check(g_erase_calls == 1 && g_erase_nodes[0] == 0x00200200u, "case3 erased B");
  check(g_free_calls == 1 && g_free_ptrs[0] == 0x00200200u, "case3 freed B");

  /* Case 4: erase 30 -> 1, erases C. */
  run_erase(30);
  check(g_return_seen && !g_error_seen && !g_missing_seen, "case4 returned");
  check(get_eax() == 1u, "case4 count 1");
  check(g_erase_calls == 1 && g_erase_nodes[0] == 0x00200300u, "case4 erased C");

  /* Case 5: erase 100 (above max, not all equal) -> 0, no calls at all. */
  run_erase(100);
  check(g_return_seen && !g_error_seen && !g_missing_seen, "case5 returned");
  check(get_eax() == 0u, "case5 count 0");
  check(g_erase_calls == 0 && g_erase_tree_calls == 0, "case5 no erase calls");

  /* Case 6: multiset where all three keys equal 10 -> lower_bound == leftmost,
     upper_bound == end -> erase-all branch (0x4253e0 + head reset + size 0). */
  run_erase_equal(10);
  check(g_return_seen && !g_error_seen && !g_missing_seen, "case6 returned");
  check(get_eax() == 3u, "case6 count 3 (all equal keys in range)");
  check(g_erase_calls == 0, "case6 no per-node erase");
  check(g_erase_tree_calls == 1, "case6 erase-all helper called once");
  check(g_erase_tree_root == 0x00200200u, "case6 erase-all got root B");
  check(rd32(guest + 0x00200000u + NODE_LEFT) == 0x00200000u &&
            rd32(guest + 0x00200000u + NODE_PARENT) == 0x00200000u &&
            rd32(guest + 0x00200000u + NODE_RIGHT) == 0x00200000u,
        "case6 head links reset to head");
  check(rd32(guest + 0x00100004u) == 0u, "case6 tree size reset 0");

  printf("RESULT %s (%d failures), return_pc=0x%08x missing=%d error=%d\n",
         failures ? "FAIL" : "PASS", failures, g_return_pc, g_missing_seen,
         g_error_seen);
  return failures ? 1 : 0;
}
