// A function at an address (tools/hb decomp, when Ghidra has none there): its code disassembled, then the function.
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.Address;
import ghidra.program.model.listing.Function;

public class TotkFunction extends GhidraScript {
    @Override
    protected void run() throws Exception {
        Address a = toAddr(Long.decode(getScriptArgs()[0]));
        disassemble(a);
        Function f = getFunctionAt(a);
        if (f == null) {
            f = createFunction(a, null);
        }
        println(f == null ? "none" : "function " + f.getName() + " " + f.getBody().getNumAddresses() + " bytes");
    }
}
