#!/usr/bin/env python3
"""Minimal x86-32 subset lifter prototype (private, F1.2 lifting proof).

Decodes the on-disk bytes of two tiny functions from the owner's local EXE and
emits textual LLVM IR for them.  This is NOT a general lifter: the decoder
accepts only the handful of opcodes exercised by the two proof functions

    0041e9a0  mov dword [ecx+0x14], 0 ; mov dword [ecx+0x18], 0 ; ret
    0069ab50  mov eax,[ecx+4] ; test eax,eax ; je ret ; push 0x20 ; push eax ;
              call 0xb1000c ; add esp,8 ; ret

and the IR emitter pattern-matches those decoded streams.  It exists to prove
the pipeline (real bytes -> decoder -> LLVM IR -> clang --target=aarch64 -c)
and to seed the private skeleton harness.

Writes: .swarm/recomp-work/skeleton/isaec_lifted.ll
"""
from __future__ import annotations

import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[1]
sys.path.insert(0, str(REPO / "tools"))
from pe_vaddr import PEImage  # noqa: E402

EXE = Path(
    "/home/caos/.local/share/Steam/steamapps/common/"
    "The Binding of Isaac Rebirth/isaac-ng.exe"
)
OUT = HERE / "skeleton" / "isaec_lifted.ll"

REGS = ["eax", "ecx", "edx", "ebx", "esp", "ebp", "esi", "edi"]


def decode(code: bytes, base_va: int) -> list[dict]:
    """Decode the narrow opcode subset; raise on anything unsupported."""
    ops: list[dict] = []
    i = 0

    def modrm(off: int) -> tuple[int, int, int, int | None]:
        b = code[off]
        mod, reg, rm = b >> 6, (b >> 3) & 7, b & 7
        if mod == 1 and rm != 4:  # disp8, no SIB
            return reg, rm, 0, code[off + 1]
        if mod == 0 and rm != 4:  # register direct
            return reg, rm, 1, None
        raise ValueError(f"unsupported modrm {b:#x} at +{off:#x}")

    while i < len(code):
        va = base_va + i
        b = code[i]
        if b == 0x8B:  # mov r32, [base+disp8]
            reg, rm, n, disp = modrm(i + 1)
            if n != 0:
                raise ValueError(f"expected disp8 form at {va:#x}")
            ops.append({"op": "load", "va": va, "dst": REGS[reg],
                        "base": REGS[rm], "disp": disp})
            i += 3
        elif b == 0x85:  # test r32, r32
            m = code[i + 1]
            reg, rm = (m >> 3) & 7, m & 7
            ops.append({"op": "test", "va": va,
                        "a": REGS[reg], "b": REGS[rm]})
            i += 2
        elif b == 0x74:  # je rel8
            rel = code[i + 1]
            if rel >= 0x80:
                rel -= 0x100
            ops.append({"op": "je", "va": va, "target": va + 2 + rel})
            i += 2
        elif b == 0x6A:  # push imm8
            imm = code[i + 1]
            if imm >= 0x80:
                imm -= 0x100
            ops.append({"op": "push_imm", "va": va, "imm": imm & 0xFFFFFFFF})
            i += 2
        elif 0x50 <= b <= 0x57:  # push r32
            ops.append({"op": "push_reg", "va": va, "reg": REGS[b - 0x50]})
            i += 1
        elif b == 0xE8:  # call rel32
            rel = int.from_bytes(code[i + 1:i + 5], "little", signed=True)
            ops.append({"op": "call", "va": va, "target": va + 5 + rel})
            i += 5
        elif b == 0x83:  # add r/m32, imm8 (only esp, /0 accepted)
            m = code[i + 1]
            if (m >> 3) & 7 != 0 or (m & 7) != 4:
                raise ValueError(f"unsupported 0x83 modrm {m:#x} at {va:#x}")
            imm = code[i + 2]
            if imm >= 0x80:
                imm -= 0x100
            ops.append({"op": "add_esp", "va": va, "imm": imm})
            i += 3
        elif b == 0xC7:  # mov dword [base+disp8], imm32
            reg, rm, n, disp = modrm(i + 1)
            if n != 0 or reg != 0:
                raise ValueError(f"unsupported 0xc7 form at {va:#x}")
            imm = int.from_bytes(code[i + 3:i + 7], "little")
            ops.append({"op": "store_imm", "va": va,
                        "base": REGS[rm], "disp": disp, "imm": imm})
            i += 7
        elif b == 0xC3:  # ret
            ops.append({"op": "ret", "va": va})
            i += 1
        else:
            raise ValueError(f"unsupported opcode {b:#04x} at {va:#x}")
    return ops


def emit_fn(name: str, va: int, ops: list[dict]) -> str:
    lines = [f"define void @{name}(ptr %guest_base, i32 %this_addr) {{", "entry:"]
    stack: list[str] = []
    branchy = (
        len(ops) >= 3
        and ops[0]["op"] == "load"
        and ops[1]["op"] == "test"
        and ops[2]["op"] == "je"
    )
    if branchy:
        load, test, je = ops[0], ops[1], ops[2]
        assert je["target"] == ops[-1]["va"], (va, ops)
        lines.append("  %this64 = zext i32 %this_addr to i64")
        lines.append(f"  %p = add i64 %this64, {load['disp']}")
        lines.append("  %addr = getelementptr i8, ptr %guest_base, i64 %p")
        lines.append(f"  %{load['dst']} = load i32, ptr %addr, align 4")
        lines.append(f"  %{test['a']}_is_zero = icmp eq i32 %{test['a']}, 0")
        lines.append(f"  br i1 %{test['a']}_is_zero, label %done, label %call")
        lines.append("call:")
        rest = ops[3:]
    else:
        lines.append("  %this64 = zext i32 %this_addr to i64")
        rest = list(ops)
        for op in rest:
            if op["op"] == "store_imm":
                lines.append(f"  %p_{op['disp']} = add i64 %this64, {op['disp']}")
                lines.append(f"  %a_{op['disp']} = getelementptr i8, ptr %guest_base, i64 %p_{op['disp']}")
                lines.append(f"  store i32 {op['imm']}, ptr %a_{op['disp']}, align 4")
            elif op["op"] != "ret":
                raise ValueError(f"unsupported straight-line op {op}")
        lines.append("  br label %done")
        lines.append("done:")
        lines.append("  ret void")
        lines.append("}")
        return "\n".join(lines)

    callee = None
    for op in rest:
        if op["op"] == "push_imm":
            stack.append(str(op["imm"]))
        elif op["op"] == "push_reg":
            stack.append("%" + op["reg"])
        elif op["op"] == "call":
            assert stack, "call with no args"
            args = ", ".join(
                f"i32 {a}" for a in reversed(stack)
            )
            callee = f"@isaec_call_{op['target']:08x}"
            lines.append(f"  call void {callee}(ptr %guest_base, {args})")
            stack.clear()
        elif op["op"] == "add_esp":
            pass  # cdecl caller cleanup; stack simulated abstractly above
        elif op["op"] == "ret":
            pass
        else:
            raise ValueError(f"unsupported call-path op {op}")
    assert not stack, stack
    lines.append("  br label %done")
    lines.append("done:")
    lines.append("  ret void")
    lines.append("}")
    if callee:
        lines.append("")
        lines.append(f"declare void {callee}(ptr, i32, i32)")
    return "\n".join(lines)


def main() -> int:
    pe = PEImage(EXE)
    targets = [("isaec_fn_0041e9a0", 0x41E9A0, 15),
               ("isaec_fn_0069ab50", 0x69AB50, 19)]
    chunks = [
        "; Generated by .swarm/recomp-work/tiny_lifter.py (private proof only).",
        "; Hand-written minimal x86-32 subset -> LLVM IR for two real functions.",
        "; Guard: guest addresses are 32-bit offsets from a host guest_base.",
        'target triple = "aarch64-unknown-linux-gnu"',
        "",
    ]
    for name, va, size in targets:
        # NOTE: pe_vaddr.read_va takes an RVA (Section.vma is the PE RVA),
        # despite the parameter name; convert VA -> RVA first.
        code = pe.read_va(pe.va_to_rva(va), size)
        ops = decode(code, va)
        chunks.append(f"; {name} from VA {va:#x}, {size} bytes, {len(ops)} instrs")
        chunks.append(emit_fn(name, va, ops))
        chunks.append("")
    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text("\n".join(chunks))
    print(f"wrote {OUT}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
