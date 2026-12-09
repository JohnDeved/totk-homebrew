/* Memory: read, write, dis, regions. */

#include "loader/dev/dev_int.h"

/* ---- memory ---- */

/* a C string, its unprintable bytes escaped */
static void reply_string(uint64_t at, const uint8_t *buf, int count) {
    char w[96];
    reply("%s: \"", where(at, w, sizeof w));
    for (int i = 0; i < count && buf[i]; i++) {
        reply(isprint(buf[i]) ? "%c" : "\\x%02x", buf[i]);
    }
    reply("\"\n");
}

/* a hex dump, 16 bytes a line */
static void reply_hex(uint64_t at, const uint8_t *buf, int count) {
    char w[96];
    for (int i = 0; i < count; i += 16) {
        char line[128] = "";
        for (int k = i; k < i + 16 && k < count; k++) {
            snprintf(line + strlen(line), sizeof line - strlen(line), "%02x%s", buf[k], k % 4 == 3 ? " " : "");
        }
        reply("%-24s %s\n", where(at + (uint64_t)i, w, sizeof w), line);
    }
}

static int read_bytes(uint64_t at, int count, int text) {
    uint8_t *buf = calloc(1, (size_t)count + 1);
    if (!zn_read(at, buf, (size_t)count)) {
        free(buf);
        return fail("%#llx is not readable", (unsigned long long)at);
    }
    if (text) {
        reply_string(at, buf, count);
    } else {
        reply_hex(at, buf, count);
    }
    free(buf);
    return 1;
}

/* one value a line */
static int read_typed(uint64_t at, int count, const char *t) {
    const int size = type_size(t);
    char w[96];
    char v[160];
    if (!size) {
        return fail("no type %s", t);
    }
    for (int i = 0; i < count && i < 512; i++) {
        const uint64_t p = at + ((uint64_t)i * (uint64_t)size);
        uint8_t b[8];
        if (!zn_read(p, b, (size_t)size)) {
            return fail("%#llx is not readable", (unsigned long long)p);
        }
        format(t, b, v, sizeof v);
        reply("%-24s %s\n", where(p, w, sizeof w), v);
    }
    return 1;
}

int cmd_read(char **a, int n) {
    uint64_t at = 0;
    if (n < 2 || !eval(a[1], &at)) {
        return fail("no such address: %s", n > 1 ? a[1] : "");
    }
    const char *t = n > 3 ? a[3] : "hex";
    const int text = is(t, "str");
    if (text || is(t, "hex")) {
        return read_bytes(at, (int)fmin(arg(a, n, 2, text ? 256 : 64), 4096), text);
    }
    return read_typed(at, (int)arg(a, n, 2, 1), t);
}

/* data only: the game's code changes through a mod (taken back on unload) */
int cmd_write(char **a, int n) {
    uint64_t at = 0;
    uint64_t r = 0;
    uint64_t size = 0;
    int prot = 0;
    const int bytes = n > 2 ? type_size(a[2]) : 0;
    if (n < 4 || !eval(a[1], &at) || !bytes) {
        return fail("write <expr> <u8|u16|u32|u64|i32|f32|f64|ptr> <value>...");
    }
    if (main_address() && at < main_address() + TEXT && at + ((uint64_t)bytes * (uint64_t)(n - 3)) > main_address()) {
        return fail("main's code: write it with a mod");
    }
    r = at;
    if (!zn_region(&r, &size, &prot) || r > at || !(prot & VM_PROT_WRITE)) {
        return fail("%#llx is not writable memory", (unsigned long long)at);
    }
    for (int i = 3; i < n; i++) {
        uint8_t b[8];
        if (!parse_value(a[2], a[i], b)) {
            return fail("not a %s: %s", a[2], a[i]);
        }
        const uint64_t p = at + ((uint64_t)(i - 3) * (uint64_t)bytes);
        if (mach_vm_write(mach_task_self(), p, (vm_offset_t)b, (mach_msg_type_number_t)bytes)) {
            return fail("the write failed");
        }
    }
    return read_typed(at, n - 3, a[2]); /* what is there now */
}

/* the live words; tools/zn prints the instructions (vma: main offsets in main) */
int cmd_dis(char **a, int n) {
    uint64_t at = 0;
    if (n < 2 || !eval(a[1], &at)) {
        return fail("no such address");
    }
    const int count = (int)fmin(arg(a, n, 2, 16), 2048);
    const uint64_t vma = in_main(at) ? at - main_address() : at;
    char w[96];
    reply("base %#llx %s\n", (unsigned long long)vma, where(at, w, sizeof w));
    for (int i = 0; i < count; i++) {
        uint32_t x = 0;
        if (!zn_read(at + (4ULL * (uint64_t)i), &x, 4)) {
            break;
        }
        reply("%#llx %08x\n", vma + (4ULL * (uint64_t)i), x);
    }
    return 1;
}
