import ghidra.app.script.GhidraScript;
import ghidra.program.model.listing.*;
import ghidra.program.model.symbol.Reference;
import ghidra.program.model.symbol.ReferenceIterator;
import ghidra.program.model.symbol.ReferenceManager;
import ghidra.program.model.address.Address;
import java.io.PrintWriter;
import java.util.*;

public class DumpInventory extends GhidraScript {
    @Override
    public void run() throws Exception {
        String out = System.getenv("GHIDRA_INVENTORY_OUT");
        if (out == null) out = "/home/caos/recomp-work/ghidra-functions.csv";
        PrintWriter w = new PrintWriter(out);
        FunctionManager fm = currentProgram.getFunctionManager();
        ReferenceManager rm = currentProgram.getReferenceManager();
        w.println("addr,size,name,callers,callees,thunk,external");
        long count = 0;
        long indirectCalls = 0;
        for (Function f : fm.getFunctions(true)) {
            if (monitor.isCancelled()) break;
            Address ep = f.getEntryPoint();
            Set<Address> callers = new HashSet<Address>();
            ReferenceIterator refsTo = rm.getReferencesTo(ep);
            while (refsTo != null && refsTo.hasNext()) {
                Reference r = refsTo.next();
                Function cf = fm.getFunctionContaining(r.getFromAddress());
                if (cf != null && !cf.equals(f)) callers.add(cf.getEntryPoint());
            }
            Set<Address> callees = new HashSet<Address>();
            InstructionIterator ii = currentProgram.getListing().getInstructions(f.getBody(), true);
            while (ii.hasNext()) {
                Instruction ins = ii.next();
                if (ins.getFlowType().isCall()) {
                    Address[] targets = ins.getFlows();
                    if (targets != null && targets.length > 0) {
                        for (Address t : targets) {
                            Function cf = fm.getFunctionAt(t);
                            if (cf != null) callees.add(t);
                        }
                    }
                    if (ins.getFlowType().isComputed()) indirectCalls++;
                }
            }
            Function thunked = f.getThunkedFunction(true);
            w.println(ep + "," + f.getBody().getNumAddresses() + ",\"" + f.getName().replace("\"", "'") + "\"," + callers.size() + "," + callees.size() + "," + (thunked != null) + "," + f.isExternal());
            count++;
        }
        w.println("# total_functions=" + count);
        w.println("# computed_calls=" + indirectCalls);
        w.close();
        println("DumpInventory wrote " + count + " functions to " + out);
    }
}
