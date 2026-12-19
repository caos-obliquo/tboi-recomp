/* Private F1.2 skeleton harness: guest-memory array + two lifted functions.
 * Standalone (no libc headers) so it compiles freestanding for aarch64 too.
 * On the x86_64 host it is linked against a host build of the same LLVM IR
 * object and executed to validate the lifted semantics.
 */
typedef unsigned int u32;
typedef unsigned char u8;
typedef unsigned long long u64;

extern int printf(const char *, ...);

extern void isaec_fn_0069ab50(void *guest_base, u32 this_addr);
extern void isaec_fn_0041e9a0(void *guest_base, u32 this_addr);

static u8 guest[1u << 20] __attribute__((aligned(4096)));

static u32 calls;
static u32 last_ptr;
static u32 last_size;
static u32 last_guest_ok;

void isaec_call_00b1000c(void *guest_base, u32 ptr, u32 size) {
    calls++;
    last_ptr = ptr;
    last_size = size;
    last_guest_ok = ((u8 *)guest_base == guest) ? 1u : 0u;
}

static int failures;

static void check(int cond, const char *what) {
    if (cond) {
        printf("ok   %s\n", what);
    } else {
        printf("FAIL %s\n", what);
        failures++;
    }
}

static u32 load32(u32 addr) {
    u32 v;
    v = (u32)guest[addr] | ((u32)guest[addr + 1] << 8) |
        ((u32)guest[addr + 2] << 16) | ((u32)guest[addr + 3] << 24);
    return v;
}

static void store32(u32 addr, u32 v) {
    guest[addr] = (u8)(v & 0xffu);
    guest[addr + 1] = (u8)((v >> 8) & 0xffu);
    guest[addr + 2] = (u8)((v >> 16) & 0xffu);
    guest[addr + 3] = (u8)((v >> 24) & 0xffu);
}

int main(void) {
    /* object at guest VA 0x100; 0069ab50 reads field at +4 */
    store32(0x110, 0x12345678u);
    store32(0x104, 0);
    calls = 0;
    isaec_fn_0069ab50(guest, 0x100u);
    check(calls == 0, "null field -> no delete call");

    store32(0x104, 0x200u);
    calls = 0;
    last_ptr = 0;
    last_size = 0;
    last_guest_ok = 0;
    isaec_fn_0069ab50(guest, 0x100u);
    check(calls == 1, "nonzero field -> one delete call");
    check(last_ptr == 0x200u, "delete arg0 == field value");
    check(last_size == 0x20u, "delete arg1 == 0x20");
    check(last_guest_ok == 1u, "guest_base pointer preserved");

    /* 0041e9a0 clears +0x14 and +0x18, leaves +0x10 alone */
    store32(0x114, 0xdeadbeefu);
    store32(0x118, 0xdeadbeefu);
    isaec_fn_0041e9a0(guest, 0x100u);
    check(load32(0x114) == 0u, "0041e9a0 clears +0x14");
    check(load32(0x118) == 0u, "0041e9a0 clears +0x18");
    check(load32(0x110) == 0x12345678u, "neighbor +0x10 untouched");

    if (failures != 0) {
        printf("RESULT FAIL %d\n", failures);
        return 1;
    }
    printf("RESULT PASS\n");
    return 0;
}
