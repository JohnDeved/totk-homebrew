// The names in tools/names.txt given to Ghidra ("main+0x<offset> <name>  # what it is"): a function starting there is
// renamed, any other address gets a label. make ghidra runs it after the import; tools/hb decomp when the file changed.
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.Address;
import ghidra.program.model.listing.Function;
import ghidra.program.model.symbol.SourceType;
import java.nio.file.Files;
import java.nio.file.Path;

public class TotkNames extends GhidraScript {
    @Override
    protected void run() throws Exception {
        String[] args = getScriptArgs();
        Path file = args.length > 0 ? Path.of(args[0]) : null;
        if (file == null || !Files.exists(file)) {
            println("names: no file");
            return;
        }
        int n = 0;
        for (String line : Files.readAllLines(file)) {
            String[] f = line.replaceAll("#.*", "").trim().split("\\s+");
            if (f.length < 2 || !f[0].startsWith("main+0x")) {
                continue;
            }
            Address a = toAddr(Long.parseLong(f[0].substring(7), 16));
            Function fn = getFunctionAt(a);
            if (fn != null) {
                fn.setName(f[1], SourceType.USER_DEFINED);
            } else {
                createLabel(a, f[1], true, SourceType.USER_DEFINED);
            }
            n++;
        }
        println("names: " + n);
    }
}
