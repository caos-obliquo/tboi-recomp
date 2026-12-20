import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.DecompInterface;
import ghidra.app.decompiler.DecompileResults;
import ghidra.app.decompiler.DecompileOptions;
import ghidra.program.model.address.Address;
import ghidra.program.model.address.AddressIterator;
import ghidra.program.model.address.AddressSpace;
import ghidra.program.model.listing.Function;
import ghidra.program.model.listing.Instruction;
import ghidra.program.model.listing.InstructionIterator;
import ghidra.program.model.listing.Program;
import ghidra.program.model.mem.MemoryBlock;
import java.io.PrintWriter;

public class AnalyzeLoader extends GhidraScript {
    private static long parseAddr(String s) {
        s = s.trim().toLowerCase();
        if (s.startsWith("0x")) s = s.substring(2);
        return Long.parseUnsignedLong(s, 16);
    }

    @Override
    public void run() throws Exception {
        String outPath = System.getenv("GHIDRA_ANALYSIS_OUT");
        if (outPath == null || outPath.isEmpty()) {
            outPath = "/home/caos/src/isaac-engine/.swarm/recomp-work/ghidra-loader-report.txt";
        }
        PrintWriter w = new PrintWriter(outPath);
        Program p = currentProgram;
        AddressSpace space = p.getAddressFactory().getDefaultAddressSpace();
        w.println("program=" + p.getName());
        w.println("language=" + p.getLanguageID());
        w.println("imageBase=" + p.getImageBase());
        w.println("minAddress=" + p.getMinAddress());
        w.println("maxAddress=" + p.getMaxAddress());
        AddressIterator epIt = p.getSymbolTable().getExternalEntryPointIterator();
        StringBuilder eps = new StringBuilder();
        while (epIt.hasNext()) { if (eps.length() > 0) eps.append(","); eps.append(epIt.next()); }
        w.println("externalEntryPoints=" + eps);
        w.println("== memory blocks ==");
        for (MemoryBlock b : p.getMemory().getBlocks()) {
            w.println(b.getName() + " start=" + b.getStart() + " end=" + b.getEnd()
                + " size=" + b.getSize() + " exec=" + b.isExecute()
                + " read=" + b.isRead() + " write=" + b.isWrite()
                + " initialized=" + b.isInitialized());
        }

        long[][] regions = new long[][] {
            {0x00d25310L, 0x00d25390L, 1},
            {0x00d25390L, 0x00d27c00L, 1},
            {0x00b10b27L, 0x00b10b60L, 1}
        };
        for (long[] r : regions) {
            Address start = space.getAddress(r[0]);
            Address end = space.getAddress(r[1]);
            w.println("== region 0x" + Long.toHexString(r[0]) + "..0x" + Long.toHexString(r[1]) + " ==");
            Function f = getFunctionContaining(start);
            w.println("functionAtStart=" + (f == null ? "NONE" : f.getName() + " entry=" + f.getEntryPoint() + " body=" + f.getBody()));
            InstructionIterator it = p.getListing().getInstructions(start, true);
            while (it.hasNext()) {
                Instruction ins = it.next();
                Address a = ins.getAddress();
                if (a.compareTo(end) >= 0) break;
                w.println(a + "  " + ins.toString());
            }
        }

        w.println("== decompilation ==");
        DecompInterface di = new DecompInterface();
        DecompileOptions opts = new DecompileOptions();
        di.setOptions(opts);
        di.openProgram(p);
        long[] funcs = new long[] {0x00d25310L, 0x00d25390L, 0x00d27a7cL, 0x00b10b27L};
        for (long r : funcs) {
            Address a = space.getAddress(r);
            Function f = getFunctionAt(a);
            if (f == null) f = getFunctionContaining(a);
            w.println("---- decompile 0x" + Long.toHexString(r) + " -> " + (f == null ? "NONE" : f.getName() + " @ " + f.getEntryPoint()) + " ----");
            if (f == null) continue;
            DecompileResults res = di.decompileFunction(f, 120, monitor);
            if (res == null || !res.decompileCompleted()) {
                w.println("DECOMPILE FAILED: " + (res == null ? "null" : res.getErrorMessage()));
            } else {
                w.println(res.getDecompiledFunction().getC());
            }
        }
        di.dispose();
        w.close();
        println("AnalyzeLoader wrote " + outPath);
    }
}
