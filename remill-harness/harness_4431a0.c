/* Host harness for 0x004431a0: FP/SSE ctor (thiscall, plain ret). */
#include "harness_remill.h"

extern void *sub_4431a0(void *state, uint32_t pc, void *mem);

static int32_t g_rng = 0;
static int g_rng_calls = 0;

/* 0x6f5910: no args, plain ret, returns int in EAX (RNG). */
void *sub_6f5910(void *st, uint32_t pc, void *mem) {
  (void)pc;
  g_rng_calls++;
  wr32((uint8_t *)st + OFF_EAX, (uint32_t)g_rng);
  wr32((uint8_t *)st + OFF_ESP, rd32((uint8_t *)st + OFF_ESP) + 4u);
  return mem;
}

static void wrf64(uint8_t *p, double v) { memcpy(p, &v, 8); }

static float expected_theta(int32_t rng) {
  double d = (double)rng + (rng < 0 ? 4294967296.0 : 0.0);
  float x = (float)d;
  x = x * 2.3283064365386963e-10f;
  x = x * 3.1415927410125732f;
  return x;
}

static void setup_consts(void) {
  double t0 = 0.0, t1 = 4294967296.0;
  wrf64(guest + 0xbd1dc0, t0);
  wrf64(guest + 0xbd1dc8, t1);
  wrf32(guest + 0xbcf1dc, 2.3283064365386963e-10f);
  wrf32(guest + 0xbcf8f8, 3.1415927410125732f);
  wrf32(guest + 0xca16f8, 1.5f);
  wrf32(guest + 0xca16fc, -2.25f);
}

static void reset_case(int32_t rng) {
  cpu_reset(0x004431a0u, 0x00100000u, 0x00f00000u);
  setup_consts();
  g_rng = rng;
  g_rng_calls = 0;
  if (setjmp(g_jmp) == 0) sub_4431a0(state, 0x004431a0u, guest);
}

static int nearf(float a, float b) {
  float d = a - b;
  if (d < 0) d = -d;
  return d <= 1e-6f * (1.0f + (b < 0 ? -b : b));
}

static void check_common(const char *tag, int32_t rng) {
  char msg[160];
  const uint8_t *t = guest + 0x00100000u;
#define CM(cond, name) do { snprintf(msg, sizeof msg, "%s %s", tag, name); check((cond), msg); } while (0)
  CM(g_return_seen && !g_error_seen && !g_missing_seen, "returned normally");
  CM(g_rng_calls == 1, "called RNG once");
  CM(t[0] == 1, "byte +0 = 1");
  CM(rd32(t + 4) == 0 && rd32(t + 8) == 0 && rd32(t + 0xc) == 0, "+4,+8,+c = 0");
  CM(rdf32(t + 0x10) == 1.0f && rdf32(t + 0x14) == 1.0f, "+10,+14 = 1.0f");
  float exp_t = expected_theta(rng);
  CM(nearf(rdf32(t + 0x18), exp_t), "+18 = theta(expected)");
  CM(rd32(t + 0x1c) == 0x3f800000u, "+1c = 1.0f");
  CM(rd32(t + 0x20) == 0x3ba3d70au, "+20 = 0x3ba3d70a");
  CM(rd32(t + 0x24) == 0x3f8147aeu, "+24 = 0x3f8147ae");
  CM(rd32(t + 0x28) == 0x3f800000u, "+28 = 1.0f");
  int ok = 1;
  for (int off = 0x2c; off <= 0x38; off += 4) ok &= (rd32(t + off) == 0x3f800000u);
  CM(ok, "+2c..+38 = 1.0f");
  ok = 1;
  for (int off = 0x3c; off <= 0x5c; off += 4) ok &= (rd32(t + off) == 0);
  CM(ok, "+3c..+5c = 0");
  CM(rdf32(t + 0x60) == 1.5f && rdf32(t + 0x64) == -2.25f, "+60=ca16f8, +64=ca16fc");
  CM(rdf32(t + 0x68) == 1.5f && rdf32(t + 0x6c) == -2.25f, "+68=ca16f8, +6c=ca16fc");
  CM(rdf32(t + 0x70) == 1.5f && rdf32(t + 0x74) == -2.25f, "+70=ca16f8, +74=ca16fc");
  CM(rd32(t + 0x78) == 0xc47a0000u, "+78 = -1000.0f");
  ok = 1;
  for (int off = 0x7c; off <= 0x88; off += 4) ok &= (rd32(t + off) == 0);
  CM(ok, "+7c..+88 = 0");
  CM(rd32(t + 0x8c) == 30u, "+8c = 30");
  CM(rd32(t + 0x90) == 0 && rd32(t + 0x94) == 0, "+90,+94 = 0");
  CM(t[0x98] == 0, "byte +98 = 0");
  CM(rd32(t + 0x9c) == 0xbf800000u, "+9c = -1.0f");
  CM(rd32(t + 0xa0) == 0, "+a0 = 0");
  CM(t[0xa4] == 0, "byte +a4 = 0");
  CM(get_eax() == 0x00100000u, "returns this in EAX");
  CM(get_esp() == 0x00f00004u, "plain ret popped 4 (ESP=0xf00004)");
#undef CM
}

int main(void) {
  reset_case(123456789);
  check_common("pos", 123456789);
  reset_case(-5);
  check_common("neg", -5);
  reset_case(0);
  check_common("zero", 0);

  printf("RESULT %s (%d failures), return_pc=0x%08x missing=%d error=%d\n",
         failures ? "FAIL" : "PASS", failures, g_return_pc, g_missing_seen,
         g_error_seen);
  return failures ? 1 : 0;
}
