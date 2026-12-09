// The game's main in Ghidra (make ghidra): main.patched.bin imported raw at 0 (offsets are main's), cut into its
// segments from its MOD0 header and dynamic section (code, read-only data, data and bss, upstream's tail), code from
// every bl target, a function at each, the PLT stubs named after the imports; then the names in data/names.txt
// (TotkNames.java).
import ghidra.app.cmd.disassemble.DisassembleCommand;
import ghidra.app.cmd.function.CreateFunctionCmd;
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.Address;
import ghidra.program.model.address.AddressSet;
import ghidra.program.model.address.AddressSpace;
import ghidra.program.model.listing.Function;
import ghidra.program.model.mem.Memory;
import ghidra.program.model.mem.MemoryBlock;
import ghidra.program.model.symbol.SourceType;

public class TotkSetup extends GhidraScript {
    private static final long TEXT = 0x2bbc000L;   // end of code: MAIN_TEXT_END in src/game_build.h
    private static final long RODATA = 0x3569000L; // end of read-only data (INIT_ARRAY starts the data)
    private static final long DATA = 0x3adf000L;   // end of data and bss (bss end 0x3adefd0); upstream's tail after

    private AddressSpace space;

    private Address at(long off) {
        return space.getAddress(off);
    }

    // the one raw block cut at each boundary, each part named and with its permissions
    private void segments() throws Exception {
        Memory mem = currentProgram.getMemory();
        long[] cuts = {TEXT, RODATA, DATA};
        for (long c : cuts) {
            if (c < mem.getMaxAddress().getOffset()) {
                mem.split(mem.getBlock(at(c - 1)), at(c));
            }
        }
        String[] names = {"text", "rodata", "data", "tail"};
        boolean[][] rwx = {{true, false, true}, {true, false, false}, {true, true, false}, {true, true, true}};
        long[] starts = {0, TEXT, RODATA, DATA};
        for (int i = 0; i < starts.length; i++) {
            MemoryBlock b = mem.getBlock(at(starts[i]));
            if (b == null) {
                continue;
            }
            b.setName(names[i]);
            b.setPermissions(rwx[i][0], rwx[i][1], rwx[i][2]);
        }
    }

    // every bl's target inside the code
    private AddressSet callTargets() throws Exception {
        byte[] code = new byte[(int) TEXT];
        currentProgram.getMemory().getBytes(at(0), code);
        AddressSet set = new AddressSet();
        for (int i = 0; i + 4 <= code.length; i += 4) {
            int w = (code[i] & 0xff) | (code[i + 1] & 0xff) << 8 | (code[i + 2] & 0xff) << 16 | (code[i + 3] & 0xff) << 24;
            if ((w & 0xfc000000) != 0x94000000) {
                continue;
            }
            long imm = w & 0x3ffffff;
            if ((imm & 0x2000000) != 0) {
                imm -= 0x4000000;
            }
            long t = i + 4 * imm;
            if (t >= 0 && t < TEXT) {
                set.add(at(t));
            }
        }
        return set;
    }

    private long u64(long off) throws Exception {
        return currentProgram.getMemory().getLong(at(off));
    }

    private long u32(long off) throws Exception {
        return currentProgram.getMemory().getInt(at(off)) & 0xffffffffL;
    }

    // the dynamic section's value for a tag (the dynamic section from the MOD0 header), or 0
    private long dynamic(long tag) throws Exception {
        long mod0 = u32(4);
        long dyn = mod0 + (int) u32(mod0 + 4);
        for (long e = dyn; u64(e) != 0; e += 16) {
            if (u64(e) == tag) {
                return u64(e + 8);
            }
        }
        return 0;
    }

    // the imports: each PLT stub (adrp x16 / ldr x17, [x16, #o] / add x16 / br x17) a function named after the symbol
    // its GOT slot is bound to (the jump-slot relocations)
    private int imports() throws Exception {
        long jmprel = dynamic(23), size = dynamic(2), symtab = dynamic(6), strtab = dynamic(5);
        java.util.HashMap<Long, String> bySlot = new java.util.HashMap<>();
        for (long r = jmprel; r + 24 <= jmprel + size; r += 24) {
            long name = strtab + u32(symtab + 24 * (u64(r + 8) >>> 32));
            StringBuilder b = new StringBuilder();
            for (long c = name; currentProgram.getMemory().getByte(at(c)) != 0; c++) {
                b.append((char) currentProgram.getMemory().getByte(at(c)));
            }
            bySlot.put(u64(r), b.toString());
        }
        int n = 0;
        for (long stub = TEXT - 0x10000; stub < TEXT; stub += 4) {
            long adrp = u32(stub), ldr = u32(stub + 4);
            if ((adrp & 0x9f00001fL) != 0x90000010L || (ldr & 0xffc003ffL) != 0xf9400211L || u32(stub + 12) != 0xd61f0220L) {
                continue;
            }
            long imm = ((adrp >>> 29) & 3) | (((adrp >>> 5) & 0x7ffff) << 2);
            if ((imm & 0x100000) != 0) {
                imm -= 0x200000;
            }
            long slot = (stub & ~0xfffL) + (imm << 12) + ((ldr >>> 10) & 0xfff) * 8;
            String name = bySlot.get(slot);
            if (name != null) {
                disassemble(at(stub));
                Function f = getFunctionAt(at(stub));
                if (f == null) {
                    f = createFunction(at(stub), name);
                } else {
                    f.setName(name, SourceType.IMPORTED);
                }
                n++;
            }
        }
        return n;
    }

    @Override
    protected void run() throws Exception {
        space = currentProgram.getAddressFactory().getDefaultAddressSpace();
        segments();
        println("imports: " + imports());
        AddressSet targets = callTargets();
        println("bl targets: " + targets.getNumAddresses());
        new DisassembleCommand(targets, null, true).applyTo(currentProgram, monitor);
        new CreateFunctionCmd(targets, SourceType.ANALYSIS).applyTo(currentProgram, monitor);
        println("functions: " + currentProgram.getFunctionManager().getFunctionCount());
        runScript("TotkNames.java", getScriptArgs());
    }
}
