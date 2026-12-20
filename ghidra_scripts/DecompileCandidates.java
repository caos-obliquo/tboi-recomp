import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.DecompInterface;
import ghidra.app.decompiler.DecompileResults;
import ghidra.app.decompiler.DecompileOptions;
import ghidra.program.model.address.Address;
import ghidra.program.model.address.AddressSpace;
import ghidra.program.model.listing.Function;
import ghidra.program.model.listing.Instruction;
import ghidra.program.model.listing.InstructionIterator;
import ghidra.program.model.listing.Program;
import ghidra.program.model.symbol.FlowType;
import java.io.BufferedReader;
import java.io.FileReader;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.List;
import java.util.TreeMap;

public class DecompileCandidates extends GhidraScript {
    private static long parseAddr(String s) {
        s = s.trim().toLowerCase();
        if (s.startsWith("0x")) s = s.substring(2);
        return Long.parseUnsignedLong(s, 16);
    }

    private static boolean isX87(String m) {
        return m.startsWith("F");
    }

    private static boolean isSse(String m) {
        String[] keys = {
            "MOVAP", "MOVUP", "MOVSS", "MOVSD", "MOVDQ", "MOVD", "MOVQ",
            "ADDPS", "ADDSS", "ADDPD", "ADDSD", "SUBPS", "SUBSS", "SUBPD", "SUBSD",
            "MULPS", "MULSS", "MULPD", "MULSD", "DIVPS", "DIVSS", "DIVPD", "DIVSD",
            "SQRTPS", "SQRTSS", "SQRTPD", "SQRTSD", "MAXPS", "MAXSS", "MINPS", "MINSS",
            "RCPPS", "RCPSS", "RSQRTPS", "RSQRTSS", "CVT", "XORPS", "XORPD", "ANDPS",
            "ANDPD", "ORPS", "ORPD", "COMISS", "COMISD", "UCOMISS", "UCOMISD",
            "SHUFPS", "SHUFPD", "UNPCK", "PXOR", "POR", "PAND", "PANDN", "PADD",
            "PSUB", "PMUL", "PCMP", "PSHUF", "LDMXCSR", "STMXCSR", "BLEND", "INSERTPS",
            "EXTRACTPS", "ROUNDPS", "ROUNDSS", "ROUNDPD", "ROUNDSD", "DPPS", "DPPD",
            "HADDPS", "HSUBPS", "ADDSUBPS", "MOVHLPS", "MOVLHPS", "MOVMSK"
        };
        for (String k : keys) {
            if (m.contains(k)) return true;
        }
        return false;
    }

    @Override
    public void run() throws Exception {
        String work = System.getenv("GHIDRA_WORK_DIR");
        if (work == null || work.isEmpty()) work = "/home/caos/src/isaac-engine/.swarm/recomp-work";
        String candFile = System.getenv("GHIDRA_CANDIDATES_FILE");
        if (candFile == null || candFile.isEmpty()) candFile = work + "/f1.2-candidates.txt";
        String outPath = System.getenv("GHIDRA_ANALYSIS_OUT");
        if (outPath == null || outPath.isEmpty()) outPath = work + "/f12-candidate-decompile.txt";

        List<Long> addrs = new ArrayList<>();
        try (BufferedReader br = new BufferedReader(new FileReader(candFile))) {
            String line;
            while ((line = br.readLine()) != null) {
                line = line.trim();
                if (line.isEmpty() || line.startsWith("#")) continue;
                String[] parts = line.split("\\s+");
                addrs.add(parseAddr(parts[0]));
            }
        }

        PrintWriter w = new PrintWriter(outPath);
        Program p = currentProgram;
        AddressSpace space = p.getAddressFactory().getDefaultAddressSpace();
        DecompInterface di = new DecompInterface();
        DecompileOptions opts = new DecompileOptions();
        di.setOptions(opts);
        di.openProgram(p);

        w.println("program=" + p.getName() + " language=" + p.getLanguageID());
        w.println("candidates=" + addrs.size());
        w.println("== summary table ==");
        w.println("addr name size instrs calls direct_calls computed_calls computed_jumps x87 sse pcode_ops");

        for (long a : addrs) {
            Address addr = space.getAddress(a);
            Function f = getFunctionAt(addr);
            if (f == null) f = getFunctionContaining(addr);
            if (f == null) {
                w.println(String.format("%08x NONE", a));
                continue;
            }
            int instrs = 0, calls = 0, directCalls = 0, computedCalls = 0, computedJumps = 0;
            int x87 = 0, sse = 0;
            java.util.Set<Integer> pcodeOps = new java.util.TreeSet<>();
            InstructionIterator it = p.getListing().getInstructions(f.getBody(), true);
            while (it.hasNext()) {
                Instruction ins = it.next();
                instrs++;
                FlowType ft = ins.getFlowType();
                if (ft.isCall()) {
                    calls++;
                    if (ft.isComputed()) computedCalls++; else directCalls++;
                }
                if (ft.isJump() && ft.isComputed()) computedJumps++;
                String m = ins.getMnemonicString();
                if (isX87(m)) x87++;
                if (isSse(m)) sse++;
                for (ghidra.program.model.pcode.PcodeOp op : ins.getPcode()) {
                    pcodeOps.add(op.getOpcode());
                }
            }
            w.println(String.format("%08x %s size=%d instrs=%d calls=%d direct_calls=%d computed_calls=%d computed_jumps=%d x87=%d sse=%d pcode_ops=%s",
                f.getEntryPoint().getOffset(), f.getName(), f.getBody().getNumAddresses(), instrs,
                calls, directCalls, computedCalls, computedJumps, x87, sse, pcodeOps));
        }

        w.println();
        w.println("== per-function detail + decompilation ==");
        for (long a : addrs) {
            Address addr = space.getAddress(a);
            Function f = getFunctionAt(addr);
            if (f == null) f = getFunctionContaining(addr);
            w.println("================================================================");
            if (f == null) {
                w.println(String.format("ADDR %08x FUNCTION NONE", a));
                continue;
            }
            w.println(String.format("FUNC %s @ %08x size=%d body=%s",
                f.getName(), f.getEntryPoint().getOffset(), f.getBody().getNumAddresses(), f.getBody()));
            w.println("EXTERNAL=" + f.isExternal() + " THUNK=" + f.isThunk());
            String[] callers = f.getCallingFunctions(monitor).stream()
                .map(cf -> cf.getName() + "@" + cf.getEntryPoint()).toArray(String[]::new);
            String[] callees = f.getCalledFunctions(monitor).stream()
                .map(cf -> cf.getName() + "@" + cf.getEntryPoint()).toArray(String[]::new);
            w.println("CALLERS(" + callers.length + ")=" + String.join(",", callers));
            w.println("CALLEES(" + callees.length + ")=" + String.join(",", callees));
            DecompileResults res = di.decompileFunction(f, 60, monitor);
            if (res == null || !res.decompileCompleted()) {
                w.println("DECOMPILE FAILED: " + (res == null ? "null" : res.getErrorMessage()));
            } else {
                w.println("---- C ----");
                w.println(res.getDecompiledFunction().getC());
            }
        }
        di.dispose();
        w.close();
        println("DecompileCandidates wrote " + outPath);
    }
}
