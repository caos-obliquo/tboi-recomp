/* Host harness for Remill-lifted x86 function 0x0040c090 (animation name lookup). */
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <setjmp.h>

#define STATE_SIZE 3504
#define GUEST_SIZE (1u << 25)
static uint8_t guest[GUEST_SIZE] __attribute__((aligned(4096)));
static uint8_t state[STATE_SIZE] __attribute__((aligned(16)));
#define OFF_EAX 2216
#define OFF_ECX 2248
#define OFF_ESP 2312
#define OFF_EIP 2472

static int g_return_seen = 0;
static int g_missing_seen = 0;
static uint32_t g_missing_pc = 0;
static int g_a2ac20_calls = 0;
static uint32_t g_a2ac20_esp = 0;

static uint32_t rd32(const uint8_t *p) { uint32_t v; memcpy(&v, p, 4); return v; }
static void wr32(uint8_t *p, uint32_t v) { memcpy(p, &v, 4); }

uint32_t __remill_read_memory_32(void *mem, uint32_t addr) {
  uint32_t v; memcpy(&v, (uint8_t *)mem + addr, 4); return v;
}
void *__remill_write_memory_32(void *mem, uint32_t addr, uint32_t val) {
  memcpy((uint8_t *)mem + addr, &val, 4); return mem;
}
uint8_t __remill_read_memory_8(void *mem, uint32_t addr) {
  return ((uint8_t *)mem)[addr];
}
void *__remill_write_memory_8(void *mem, uint32_t addr, uint8_t val) {
  ((uint8_t *)mem)[addr] = val; return mem;
}
_Bool __remill_flag_computation_zero(_Bool r, ...) { return r; }
_Bool __remill_flag_computation_sign(_Bool r, ...) { return r; }
_Bool __remill_flag_computation_carry(_Bool r, ...) { return r; }
_Bool __remill_flag_computation_overflow(_Bool r, ...) { return r; }
_Bool __remill_compare_eq(_Bool r) { return r; }
_Bool __remill_compare_neq(_Bool r) { return r; }
_Bool __remill_compare_ult(_Bool r) { return r; }
uint8_t __remill_undefined_8(void) { return 0; }
void *__remill_function_return(void *st, uint32_t pc, void *mem) {
  (void)st; (void)pc; g_return_seen = 1; return mem;
}
void *__remill_missing_block(void *st, uint32_t pc, void *mem) {
  (void)st; g_missing_seen = 1; g_missing_pc = pc; return mem;
}
void *sub_a2ac20(void *st, uint32_t pc, void *mem) {
  (void)pc;
  g_a2ac20_calls++;
  g_a2ac20_esp = rd32((uint8_t *)st + OFF_ESP);
  return mem;
}

extern void *sub_40c090(void *state, uint32_t pc, void *mem);

static int failures = 0;
static void check(int cond, const char *what) {
  if (cond) printf("ok   %s\n", what);
  else { printf("FAIL %s\n", what); failures++; }
}

static void put_str(uint32_t addr, const char *s) {
  memcpy(guest + addr, s, strlen(s) + 1);
}

static void cpu_reset(void) {
  memset(state, 0, sizeof(state));
  memset(guest, 0, sizeof(guest));
  wr32(state + OFF_ECX, 0x00100000u);
  wr32(state + OFF_ESP, 0x00f00000u);
  wr32(state + OFF_EIP, 0x0040c090u);
  g_return_seen = g_missing_seen = 0;
  g_a2ac20_calls = 0;
  g_a2ac20_esp = 0;
}

static void setup_anim(uint32_t count, uint32_t mask) {
  wr32(guest + 0x00100000u, 0x00200000u);   /* *in_ECX -> data struct */
  wr32(guest + 0x00100004u, 0x00200000u);   /* in_ECX[1] AnimationData ptr */
  wr32(guest + 0x00100018u, mask);          /* in_ECX[6] bitmask */
  wr32(guest + 0x00200090u, count);         /* count */
  wr32(guest + 0x0020008cu, 0x00300000u);   /* entries array */
  /* entry 0: inline name "Idle" */
  put_str(0x00300000u, "Idle");
  wr32(guest + 0x00300014u, 4);
  /* entry 1: heap name "Walk" */
  wr32(guest + 0x00300018u, 0x00300100u);
  wr32(guest + 0x00300018u + 0x14u, 0x20);
  put_str(0x00300100u, "Walk");
}

static void run(void) {
  sub_40c090(state, 0x0040c090u, guest);
}

int main(void) {
  /* Case A: AnimationData NULL -> calls sub_a2ac20(0x10, string) */
  cpu_reset();
  run();
  check(g_a2ac20_calls == 1, "caseA sub_a2ac20 called once");
  check(rd32(guest + g_a2ac20_esp + 4) == 0x10u, "caseA arg1 = 0x10");
  check(rd32(guest + g_a2ac20_esp + 8) == 0x00b3d570u, "caseA arg2 = string 0x00b3d570");

  /* Case B: found entry 1 ("Walk"), mask bit 1 set -> returns 1 */
  cpu_reset();
  setup_anim(2, 2);
  wr32(guest + 0x00f00004u, 0x00100050u);
  put_str(0x00100050u, "Walk");
  run();
  printf("   caseB EAX=0x%08x ret=%d miss=%d\n", rd32(state + OFF_EAX), g_return_seen, g_missing_seen);
  check(rd32(state + OFF_EAX) == 1u, "caseB Walk & bit1 -> 1");

  /* Case C: found entry 1, mask bit 1 clear -> returns 0 */
  cpu_reset();
  setup_anim(2, 0);
  wr32(guest + 0x00f00004u, 0x00100050u);
  put_str(0x00100050u, "Walk");
  run();
  printf("   caseC EAX=0x%08x ret=%d miss=%d\n", rd32(state + OFF_EAX), g_return_seen, g_missing_seen);
  check((rd32(state + OFF_EAX) & 0xffu) == 0u, "caseC Walk & bit1 clear -> 0 low byte");

  /* Case D: found entry 0 (inline "Idle"), mask bit 0 set -> returns 1 */
  cpu_reset();
  setup_anim(2, 1);
  wr32(guest + 0x00f00004u, 0x00100050u);
  put_str(0x00100050u, "Idle");
  run();
  printf("   caseD EAX=0x%08x ret=%d miss=%d\n", rd32(state + OFF_EAX), g_return_seen, g_missing_seen);
  check(rd32(state + OFF_EAX) == 1u, "caseD Idle & bit0 -> 1");

  /* Case E: name not found -> 0 */
  cpu_reset();
  setup_anim(2, 3);
  wr32(guest + 0x00f00004u, 0x00100050u);
  put_str(0x00100050u, "Run");
  run();
  printf("   caseE EAX=0x%08x ret=%d miss=%d\n", rd32(state + OFF_EAX), g_return_seen, g_missing_seen);
  check((rd32(state + OFF_EAX) & 0xffu) == 0u, "caseE unknown name -> 0 low byte");

  printf("RESULT %s (%d failures)\n", failures ? "FAIL" : "PASS", failures);
  return failures ? 1 : 0;
}
