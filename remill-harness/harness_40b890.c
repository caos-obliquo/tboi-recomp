/* Host harness for Remill-lifted x86 function 0x0040b890 (animation entry lookup/activate). */
#include <stdint.h>
#include <stdio.h>
#include <string.h>

#define STATE_SIZE 3504
#define GUEST_SIZE (1u << 25)
static uint8_t guest[GUEST_SIZE] __attribute__((aligned(4096)));
static uint8_t state[STATE_SIZE] __attribute__((aligned(16)));
#define OFF_EAX 2216
#define OFF_ECX 2248
#define OFF_ESP 2312
#define OFF_EIP 2472

static int g_return_seen = 0;
static uint32_t g_last_esp = 0;
static int g_c40 = 0, g_ae0 = 0, g_a2ac20 = 0;
static uint32_t g_c40_arg = 0, g_ae0_arg = 0;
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
  (void)st; (void)pc; return mem;
}
void *__remill_error(void *st, uint32_t pc, void *mem) {
  (void)st; (void)pc; printf("   UNEXPECTED __remill_error\n"); return mem;
}
void *sub_a2ac20(void *st, uint32_t pc, void *mem) {
  (void)pc; g_a2ac20++;
  g_a2ac20_esp = rd32((uint8_t *)st + OFF_ESP);
  return mem;
}
void *sub_409c40(void *st, uint32_t pc, void *mem) {
  (void)pc; g_c40++; g_last_esp = rd32((uint8_t *)st + OFF_ESP);
  g_c40_arg = rd32((uint8_t *)mem + g_last_esp + 4);
  return mem;
}
void *sub_409ae0(void *st, uint32_t pc, void *mem) {
  (void)pc; g_ae0++; g_last_esp = rd32((uint8_t *)st + OFF_ESP);
  g_ae0_arg = rd32((uint8_t *)mem + g_last_esp + 4);
  return mem;
}

extern void *sub_40b890(void *state, uint32_t pc, void *mem);

static int failures = 0;
static void check(int cond, const char *what) {
  if (cond) printf("ok   %s\n", what);
  else { printf("FAIL %s\n", what); failures++; }
}
static void put_str(uint32_t addr, const char *s) {
  memcpy(guest + addr, s, strlen(s) + 1);
}

static void cpu_reset(uint32_t thisp, uint32_t p1, uint32_t p2) {
  memset(state, 0, sizeof(state));
  memset(guest, 0, sizeof(guest));
  wr32(state + OFF_ECX, thisp);
  wr32(state + OFF_ESP, 0x00f00000u);
  wr32(state + OFF_EIP, 0x0040b890u);
  wr32(guest + 0x00f00004u, p1);
  wr32(guest + 0x00f00008u, p2);
  g_return_seen = 0; g_c40 = g_ae0 = g_a2ac20 = 0;
  g_c40_arg = g_ae0_arg = 0;
  g_a2ac20_esp = 0;
}

static void setup_anim(void) {
  wr32(guest + 0x00100078u, 2);          /* count */
  wr32(guest + 0x00100074u, 0x00300000u); /* entries */
  put_str(0x00300000u, "Idle");
  wr32(guest + 0x00300014u, 4);
  wr32(guest + 0x00300000u + 0x13cu, 0x00300100u);
  wr32(guest + 0x00300000u + 0x13cu + 0x14u, 0x20);
  put_str(0x00300100u, "Walk");
}

static void run(void) { sub_40b890(state, 0x0040b890u, guest); }

int main(void) {
  uint32_t walk_arg = 0x00300000u + 0x13cu;

  /* Case A: param_2 != 0, match "Walk" -> sub_409ae0(entry) and EAX = 1 */
  cpu_reset(0x00100000u, 0x00100050u, 1);
  setup_anim();
  put_str(0x00100050u, "Walk");
  run();
  printf("   caseA eax=0x%08x ret=%d ae0=%d c40=%d a2ac20=%d arg=0x%08x\n",
         rd32(state + OFF_EAX), g_return_seen, g_ae0, g_c40, g_a2ac20, g_ae0_arg);
  check(g_return_seen == 1, "caseA returned via function_return");
  check(g_ae0 == 1 && g_c40 == 0 && g_a2ac20 == 0, "caseA called only sub_409ae0");
  check(g_ae0_arg == walk_arg, "caseA sub_409ae0 arg = matched entry");
  check((rd32(state + OFF_EAX) & 0xffu) == 1u, "caseA AL = 1 (upper EAX undefined)");

  /* Case B: param_2 == 0, match "Idle" inline -> sub_409c40(entry) and EAX = 1 */
  cpu_reset(0x00100000u, 0x00100050u, 0);
  setup_anim();
  put_str(0x00100050u, "Idle");
  run();
  printf("   caseB eax=0x%08x ret=%d ae0=%d c40=%d a2ac20=%d arg=0x%08x\n",
         rd32(state + OFF_EAX), g_return_seen, g_ae0, g_c40, g_a2ac20, g_c40_arg);
  check(g_c40 == 1 && g_ae0 == 0 && g_a2ac20 == 0, "caseB called only sub_409c40");
  check(g_c40_arg == 0x00300000u, "caseB sub_409c40 arg = entry0");
  check((rd32(state + OFF_EAX) & 0xffu) == 1u, "caseB AL = 1 (upper EAX undefined)");

  /* Case C: no match -> sub_a2ac20(1, str, param_1) */
  cpu_reset(0x00100000u, 0x00100050u, 1);
  setup_anim();
  put_str(0x00100050u, "Run");
  run();
  printf("   caseC ret=%d ae0=%d c40=%d a2ac20=%d esp=0x%08x\n",
         g_return_seen, g_ae0, g_c40, g_a2ac20, g_a2ac20_esp);
  if (g_a2ac20) {
    printf("   caseC stack: +4=0x%08x +8=0x%08x +12=0x%08x\n",
           rd32(guest + g_a2ac20_esp + 4), rd32(guest + g_a2ac20_esp + 8),
           rd32(guest + g_a2ac20_esp + 12));
  }
  check(g_a2ac20 == 1, "caseC sub_a2ac20 called once");
  check(rd32(guest + g_a2ac20_esp + 4) == 1u, "caseC arg1 = 1");
  check(rd32(guest + g_a2ac20_esp + 8) == 0x00b3d674u, "caseC arg2 = fmt 0x00b3d674");
  check(rd32(guest + g_a2ac20_esp + 12) == 0x00100050u, "caseC arg3 = param_1");

  printf("RESULT %s (%d failures)\n", failures ? "FAIL" : "PASS", failures);
  return failures ? 1 : 0;
}
