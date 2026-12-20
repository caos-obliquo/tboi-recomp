import ghidra.app.script.GhidraScript;
import ghidra.program.model.listing.*;
import ghidra.program.model.address.*;
import java.io.PrintWriter;

public class DumpBodyRanges extends GhidraScript {
    private static final long[] TARGETS = {
        0x00409190L, 0x0040a0d0L, 0x0040a300L, 0x0040b890L, 0x0040bfa0L,
        0x0040c090L, 0x0040d010L, 0x0040d1f0L, 0x0040d2c0L, 0x0040e1d0L,
        0x00416840L, 0x0041bc20L, 0x004223a0L, 0x00430a60L, 0x00435350L,
        0x004431a0L, 0x004d5850L, 0x006b3500L, 0x006dfcb0L, 0x0070a590L,
        0x00748580L, 0x007798e0L, 0x007d42c0L, 0x0081b5e0L, 0x00943210L,
        0x0096c4c0L, 0x009d6060L, 0x00a28eb0L, 0x00a3b180L, 0x00a84770L
    };

    @Override
    public void run() throws Exception {
        String out = System.getenv("GHIDRA_BODY_OUT");
        if (out == null) out = "/home/caos/src/isaac-engine/.swarm/recomp-work/body-ranges.txt";
        PrintWriter w = new PrintWriter(out);
        FunctionManager fm = currentProgram.getFunctionManager();
        AddressSpace space = currentProgram.getAddressFactory().getDefaultAddressSpace();
        for (long va : TARGETS) {
            Address ep = space.getAddress(va);
            Function f = fm.getFunctionAt(ep);
            if (f == null) {
                w.println("MISSING 0x" + String.format("%08x", va));
                continue;
            }
            AddressSetView body = f.getBody();
            AddressRangeIterator it = body.getAddressRanges();
            StringBuilder sb = new StringBuilder();
            Address min = null, max = null;
            while (it.hasNext()) {
                AddressRange r = it.next();
                if (sb.length() > 0) sb.append(" ");
                sb.append("[").append(r.getMinAddress().toString()).append(",").append(r.getMaxAddress().toString()).append("]");
                if (min == null || r.getMinAddress().compareTo(min) < 0) min = r.getMinAddress();
                if (max == null || r.getMaxAddress().compareTo(max) > 0) max = r.getMaxAddress();
            }
            long span = (max != null) ? (max.subtract(min) + 1) : 0;
            w.println("BODY 0x" + String.format("%08x", va)
                + " size=" + body.getNumAddresses()
                + " span=" + span
                + " start=0x" + String.format("%08x", min != null ? min.getOffset() : 0)
                + " end=0x" + String.format("%08x", max != null ? max.getOffset() : 0)
                + " ranges=" + sb);
        }
        w.close();
        println("DumpBodyRanges wrote " + TARGETS.length + " targets to " + out);
    }
}
