/* Shared host harness support for Remill-lifted x86 functions (remill 6.0.1, LLVM 22).
 * Guest memory is a flat 32 MiB array indexed by guest 32-bit virtual address.
 * State is the raw 3504-byte X86State image (x86 32-bit, no AVX).
 * Each harness defines its own stubs for external sub_* callees and main().
 */
#ifndef HARNESS_REMILL_H
#define HARNESS_REMILL_H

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
static void wr8(uint8_t *p, uint8_t v) { *p = v; }
static uint8_t rd8(const uint8_t *p) { return *p; }
static float rdf32(const uint8_t *p) {
  float v;
  memcpy(&v, p, 4);
  return v;
}
static void wrf32(uint8_t *p, float v) { memcpy(p, &v, 4); }
static uint32_t get_eax(void) { return rd32(state + OFF_EAX); }
static uint32_t get_ecx(void) { return rd32(state + OFF_ECX); }
static uint32_t get_esp(void) { return rd32(state + OFF_ESP); }
static void set_eax(uint32_t v) { wr32(state + OFF_EAX, v); }
static void set_esp(uint32_t v) { wr32(state + OFF_ESP, v); }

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
  (void)st;
  g_return_seen = 1;
  g_return_pc = pc;
  return mem;
}
void *__remill_missing_block(void *st, uint32_t pc, void *mem) {
  (void)st;
  g_missing_seen = 1;
  g_missing_pc = pc;
  return mem;
}
void *__remill_error(void *st, uint32_t pc, void *mem) {
  (void)st;
  g_error_seen = 1;
  g_error_pc = pc;
  longjmp(g_jmp, 1);
  return mem;
}
void *__remill_sync_hyper_call(void *st, void *mem, uint32_t name) {
  (void)st;
  g_hypercall_seen = 1;
  g_hypercall_name = name;
  return mem;
}
void *__remill_async_hyper_call(void *st, uint32_t pc, void *mem) {
  (void)st; (void)pc;
  g_hypercall_seen = 1;
  return mem;
}
uint32_t __remill_fpu_exception_test_and_clear(int read_mask, int clear_mask) {
  (void)read_mask; (void)clear_mask;
  return 0;
}
void __remill_fpu_exception_clear(int mask) { (void)mask; }
int __remill_fpu_exception_test(int mask) { (void)mask; return 0; }

static int failures = 0;
static void check(int cond, const char *what) {
  if (cond) printf("ok   %s\n", what);
  else { printf("FAIL %s\n", what); failures++; }
}

static void reset_globals(void) {
  g_error_seen = g_return_seen = g_missing_seen = g_hypercall_seen = 0;
  g_error_pc = g_return_pc = g_missing_pc = g_hypercall_name = 0;
}

/* Clear state/guest, set ECX/ESP, seed EIP with the entry address. */
static void cpu_reset(uint32_t eip, uint32_t ecx, uint32_t esp) {
  memset(state, 0, sizeof(state));
  memset(guest, 0, sizeof(guest));
  wr32(state + OFF_ECX, ecx);
  wr32(state + OFF_ESP, esp);
  wr32(state + OFF_EIP, eip);
  reset_globals();
}

#endif /* HARNESS_REMILL_H */
