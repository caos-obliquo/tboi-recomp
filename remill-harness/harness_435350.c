/* Host harness for Remill-lifted x86 functions (remill 6.0.1, LLVM 22).
 * Guest memory is a flat 32 MiB array indexed by guest 32-bit virtual address.
 * State is the raw 3504-byte X86State image (x86 32-bit, no AVX).
 */
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <setjmp.h>

#define STATE_SIZE 3504
#define GUEST_SIZE (1u << 25)

static uint8_t guest[GUEST_SIZE] __attribute__((aligned(4096)));
static uint8_t state[STATE_SIZE] __attribute__((aligned(16)));

/* x86-32 State byte offsets (from remill X86State layout). */
#define OFF_EAX 2216
#define OFF_ECX 2248
#define OFF_ESP 2312
#define OFF_EIP 2472

static int g_error_seen = 0;
static uint32_t g_error_pc = 0;
static int g_return_seen = 0;
static uint32_t g_return_pc = 0;
static uint32_t g_missing_pc = 0;
static int g_missing_seen = 0;
static int g_hypercall_seen = 0;
static uint32_t g_hypercall_name = 0;
static jmp_buf g_jmp;

static uint32_t rd32(const uint8_t *p) {
  uint32_t v;
  memcpy(&v, p, 4);
  return v;
}
static void wr32(uint8_t *p, uint32_t v) { memcpy(p, &v, 4); }

/* ---- Remill runtime intrinsics ---- */
uint32_t __remill_read_memory_32(void *mem, uint32_t addr) {
  uint32_t v;
  memcpy(&v, (uint8_t *)mem + addr, 4);
  return v;
}
void *__remill_write_memory_32(void *mem, uint32_t addr, uint32_t val) {
  memcpy((uint8_t *)mem + addr, &val, 4);
  return mem;
}
uint8_t __remill_read_memory_8(void *mem, uint32_t addr) {
  return ((uint8_t *)mem)[addr];
}
void *__remill_write_memory_8(void *mem, uint32_t addr, uint8_t val) {
  ((uint8_t *)mem)[addr] = val;
  return mem;
}
uint16_t __remill_read_memory_16(void *mem, uint32_t addr) {
  uint16_t v;
  memcpy(&v, (uint8_t *)mem + addr, 2);
  return v;
}
void *__remill_write_memory_16(void *mem, uint32_t addr, uint16_t val) {
  memcpy((uint8_t *)mem + addr, &val, 2);
  return mem;
}
uint64_t __remill_read_memory_64(void *mem, uint32_t addr) {
  uint64_t v;
  memcpy(&v, (uint8_t *)mem + addr, 8);
  return v;
}
void *__remill_write_memory_64(void *mem, uint32_t addr, uint64_t val) {
  memcpy((uint8_t *)mem + addr, &val, 8);
  return mem;
}
float __remill_read_memory_f32(void *mem, uint32_t addr) {
  float v;
  memcpy(&v, (uint8_t *)mem + addr, 4);
  return v;
}
void *__remill_write_memory_f32(void *mem, uint32_t addr, float val) {
  memcpy((uint8_t *)mem + addr, &val, 4);
  return mem;
}
double __remill_read_memory_f64(void *mem, uint32_t addr) {
  double v;
  memcpy(&v, (uint8_t *)mem + addr, 8);
  return v;
}
void *__remill_write_memory_f64(void *mem, uint32_t addr, double val) {
  memcpy((uint8_t *)mem + addr, &val, 8);
  return mem;
}

_Bool __remill_flag_computation_zero(_Bool r, ...) { return r; }
_Bool __remill_flag_computation_sign(_Bool r, ...) { return r; }
_Bool __remill_flag_computation_carry(_Bool r, ...) { return r; }
_Bool __remill_flag_computation_overflow(_Bool r, ...) { return r; }
_Bool __remill_compare_eq(_Bool r) { return r; }
_Bool __remill_compare_neq(_Bool r) { return r; }
_Bool __remill_compare_ult(_Bool r) { return r; }
_Bool __remill_compare_ule(_Bool r) { return r; }
_Bool __remill_compare_ugt(_Bool r) { return r; }
_Bool __remill_compare_uge(_Bool r) { return r; }
_Bool __remill_compare_slt(_Bool r) { return r; }
_Bool __remill_compare_sle(_Bool r) { return r; }
_Bool __remill_compare_sgt(_Bool r) { return r; }
_Bool __remill_compare_sge(_Bool r) { return r; }

uint8_t __remill_undefined_8(void) { return 0; }
uint16_t __remill_undefined_16(void) { return 0; }
uint32_t __remill_undefined_32(void) { return 0; }
uint64_t __remill_undefined_64(void) { return 0; }

void *__remill_function_return(void *st, uint32_t pc, void *mem) {
  g_return_seen = 1;
  g_return_pc = pc;
  return mem;
}
void *__remill_missing_block(void *st, uint32_t pc, void *mem) {
  g_missing_seen = 1;
  g_missing_pc = pc;
  return mem;
}
void *__remill_error(void *st, uint32_t pc, void *mem) {
  g_error_seen = 1;
  g_error_pc = pc;
  longjmp(g_jmp, 1);
  return mem;
}
void *__remill_sync_hyper_call(void *st, void *mem, uint32_t name) {
  g_hypercall_seen = 1;
  g_hypercall_name = name;
  return mem;
}
void *__remill_async_hyper_call(void *st, uint32_t pc, void *mem) {
  g_hypercall_seen = 1;
  return mem;
}
uint32_t __remill_fpu_exception_test_and_clear(int read_mask, int clear_mask) {
  (void)read_mask; (void)clear_mask;
  return 0;
}

/* Lifted entry point (remill signature: State*, pc, Memory*). */
extern void *sub_435350(void *state, uint32_t pc, void *mem);

static int failures = 0;
static void check(int cond, const char *what) {
  if (cond) printf("ok   %s\n", what);
  else { printf("FAIL %s\n", what); failures++; }
}

static void cpu_reset(uint32_t ecx, uint32_t esp) {
  memset(state, 0, sizeof(state));
  memset(guest, 0, sizeof(guest));
  wr32(state + OFF_ECX, ecx);
  wr32(state + OFF_ESP, esp);
  wr32(state + OFF_EIP, 0x00435350u);
  g_error_seen = g_return_seen = g_missing_seen = g_hypercall_seen = 0;
}

static void run(void) {
  if (setjmp(g_jmp) == 0) {
    sub_435350(state, 0x00435350u, guest);
  }
}

int main(void) {
  /* --- Case 1: param_1 == 0 (defaults path) --- */
  cpu_reset(0x00100000u, 0x00f00000u);
  wr32(guest + 0x00f00004u, 0);            /* stack arg param_1 */
  wr32(guest + 0x00ca16f8u, 0x11111111u);  /* DAT_00ca16f8 */
  wr32(guest + 0x00ca16fcu, 0x22222222u);  /* DAT_00ca16fc */
  run();
  check(g_return_seen && !g_error_seen, "case1 returned normally");
  check(rd32(guest + 0x00100000u) == 0 && rd32(guest + 0x00100004u) == 0 &&
        rd32(guest + 0x00100008u) == 0 && rd32(guest + 0x0010000cu) == 0,
        "case1 this[0..3] = 0");
  check(rd32(guest + 0x00100010u) == 0x11111111u &&
        rd32(guest + 0x00100014u) == 0x22222222u &&
        rd32(guest + 0x00100018u) == 0x11111111u &&
        rd32(guest + 0x0010001cu) == 0x22222222u,
        "case1 this[4..7] = DAT defaults");
  check(rd32(guest + 0x00100020u) == 0u, "case1 this[8] flags = 0");
  check(rd32(guest + 0x00100024u) == 0u, "case1 this[9] = param_1(0)");

  /* --- Case 2: non-zero param_1, all flag bits set --- */
  cpu_reset(0x00100000u, 0x00f00000u);
  wr32(guest + 0x00f00004u, 0x00200000u);
  wr32(guest + 0x00200028u, 11);
  wr32(guest + 0x0020002cu, 22);
  wr32(guest + 0x00200034u, 33);
  wr32(guest + 0x00200038u, 44);
  wr32(guest + 0x0020033cu, 55);
  wr32(guest + 0x00200340u, 66);
  wr32(guest + 0x00200360u, 77);
  wr32(guest + 0x00200364u, 88);
  wr32(guest + 0x00200168u, 0x20000100u);
  wr32(guest + 0x0020016cu, 0x00400000u);
  run();
  check(g_return_seen && !g_error_seen, "case2 returned normally");
  check(rd32(guest + 0x00100000u) == 11 && rd32(guest + 0x00100004u) == 22 &&
        rd32(guest + 0x00100008u) == 33 && rd32(guest + 0x0010000cu) == 44 &&
        rd32(guest + 0x00100010u) == 55 && rd32(guest + 0x00100014u) == 66 &&
        rd32(guest + 0x00100018u) == 77 && rd32(guest + 0x0010001cu) == 88,
        "case2 this[0..7] copied from param_1 fields");
  check(rd32(guest + 0x00100020u) == 7u, "case2 this[8] flags = 1|2|4 = 7");
  check(rd32(guest + 0x00100024u) == 0x00200000u, "case2 this[9] = param_1");

  /* --- Case 3: non-zero param_1, no flag bits --- */
  cpu_reset(0x00100000u, 0x00f00000u);
  wr32(guest + 0x00f00004u, 0x00200000u);
  wr32(guest + 0x00200168u, 0u);
  wr32(guest + 0x0020016cu, 0u);
  run();
  check(g_return_seen && !g_error_seen, "case3 returned normally");
  check(rd32(guest + 0x00100020u) == 0u, "case3 this[8] flags = 0");
  check(rd32(guest + 0x00100024u) == 0x00200000u, "case3 this[9] = param_1");

  /* --- Case 4: only bit 0x20000000 set -> flags = 2 --- */
  cpu_reset(0x00100000u, 0x00f00000u);
  wr32(guest + 0x00f00004u, 0x00200000u);
  wr32(guest + 0x00200168u, 0x20000000u);
  wr32(guest + 0x0020016cu, 0u);
  run();
  check(rd32(guest + 0x00100020u) == 2u, "case4 this[8] flags = 2");

  printf("RESULT %s (%d failures), return_pc=0x%08x missing=%d error=%d\n",
         failures ? "FAIL" : "PASS", failures, g_return_pc, g_missing_seen,
         g_error_seen);
  return failures ? 1 : 0;
}
