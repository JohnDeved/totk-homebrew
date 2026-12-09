/* The developer's interface: a Unix socket (<data>/zonai/dev.sock, mode 0600; tools/zn is its client) answering one
   request line per connection, then "ok" or "error: ...". The loader's commands (commands.m) run on the command thread
   with their log lines as the answer; the tools here (TOOLS, at the end: each with its words, for help and
   docs/reference/socket.md) on the socket's thread. An expression: numbers, main, an upstream export, sw:<switch>,
   value:<key>, + / -, [x] the 8 bytes at x. */
#include "loader/dev/dev_int.h"

static int out_fd = -1;

int gone;

void reply(const char *fmt, ...) {
    va_list ap = NULL;
    va_start(ap, fmt);
    if (vdprintf(out_fd, fmt, ap) < 0) {
        gone = 1;
    }
    va_end(ap);
}

/* an "error: ..." answer; 0 for the command to return */
int fail(const char *fmt, ...) {
    va_list ap = NULL;
    va_start(ap, fmt);
    reply("error: ");
    if (vdprintf(out_fd, fmt, ap) < 0) {
        gone = 1;
    }
    va_end(ap);
    reply("\n");
    return 0;
}

uint64_t main_address(void) {
    return (uint64_t)(uintptr_t)zn_main();
}

/* A path's last part (basename may keep its result in shared storage). */
static const char *file_name(const char *path) {
    const char *slash = strrchr(path, '/');
    return slash ? slash + 1 : path;
}

int in_main(uint64_t a) {
    return main_address() && a >= main_address() && a < main_address() + IMAGE;
}

/* An address as main+off, an upstream symbol and offset, an image and offset, or the number. */
const char *where(uint64_t a, char *buf, size_t n) {
    Dl_info d = {0};
    if (in_main(a)) {
        snprintf(buf, n, "main+%#llx", (unsigned long long)(a - main_address()));
    } else if (dladdr((const void *)(uintptr_t)a, &d) && d.dli_sname) {
        snprintf(buf, n, "%s+%#llx", d.dli_sname, (unsigned long long)(a - (uint64_t)(uintptr_t)d.dli_saddr));
    } else if (d.dli_fname) {
        snprintf(
            buf,
            n,
            "%s+%#llx",
            file_name(d.dli_fname),
            (unsigned long long)(a - (uint64_t)(uintptr_t)d.dli_fbase)
        );
    } else {
        snprintf(buf, n, "%#llx", (unsigned long long)a);
    }
    return buf;
}

/* The i-th argument as a number, or the fallback when it is missing, not a number or not above 0. */
double arg(char **a, int n, int i, double fallback) {
    if (i >= n) {
        return fallback;
    }
    char *end = NULL;
    const double v = strtod(a[i], &end);
    return *end == 0 && v > 0 ? v : fallback;
}

/* ---- the socket ---- */
static int cmd_find_new(char **a, int n) {
    return cmd_find(a, n, 0);
}

static int cmd_refine(char **a, int n) {
    return cmd_find(a, n, 1);
}

static int cmd_log_tail(char **a, int n) {
    return cmd_log(a, n, 0);
}

static int cmd_follow(char **a, int n) {
    return cmd_log(a, n, 1);
}

/* ---- the commands: each a function of its words ---- */
static int cmd_help(char **a, int n);

/* the socket's own commands: each with its words and what it does (help; docs/reference/socket.md is made from this) */
static const struct {
    const char *name;
    int (*run)(char **a, int n);
    const char *usage, *what;
} TOOLS[] = {
    {
        "read",
        cmd_read,
        "<expr> [n] [hex|u8|u16|u32|u64|i32|f32|f64|ptr|str]",
        "memory at expr: n bytes (64), or n values of a type",
    },
    {"write", cmd_write, "<expr> <type> <value>...", "values written at expr (main's code through its writable view)"},
    {"dis", cmd_dis, "<expr> [n]", "the live words at expr, as instructions (tools/zn disassembles them)"},
    {"find", cmd_find_new, "<u8..f64|str|hex> <value> [in <from> <size>]", "a value in writable memory: a new search"},
    {"refine", cmd_refine, "<value>", "the last search's hits that hold value now"},
    {"places", cmd_places, "[from] [n]", "the last search's hits"},
    {"scan", cmd_scan, "<hex bytes, ?? any>", "bytes in main's code (memory order)"},
    {"xref", cmd_xref, "<expr>", "main's code that reaches expr (adrp+add, adr, ldr literal, b, bl)"},
    {
        "trace",
        cmd_trace,
        "<expr>[,<expr>...] [hits] [seconds] [x<n>=<value>]",
        "temporary hooks: each site's first hits with registers and backtraces",
    },
    {"watch", cmd_watch, "<expr> <type> [seconds] [hz]", "a value read over time, each change"},
    {"log", cmd_log_tail, "[n]", "the log's last lines"},
    {"follow", cmd_follow, "[seconds]", "the log as it is written"},
    {"window", cmd_window, "", "the game window: its number, frame and screen"},
    {"shot", cmd_shot, "<path>", "the game window as a picture"},
    {
        "pad",
        cmd_pad,
        "<buttons a+zr+up... | none> [seconds] [lx= ly= rx= ry=] [lt= rt=] [then <buttons> ...]",
        "Switch buttons and sticks held for the game, lt= rt= the analog triggers pad_now gives (alone: what it reads)",
    },
    {"key", cmd_key, "<code>", "a Mac key down as the mods see it (29: the 0 key)"},
    {"tick", cmd_tick, "[tap] [lt=<0..1>] [rt=<0..1>]", "a 120 Hz tick with a stand-in controller (tap: its touchpad)"},
    {"await", cmd_await, "[<event> [seconds] [after <seq>]]", "an event emitted after seq (alone: the newest seq)"},
    {"frames", cmd_frames, "<n> [seconds]", "once n more of the game's frames have run"},
    {"watchw", cmd_watchw, "<expr> [size] [seconds] [r|w|rw]", "who reads or writes some bytes: hardware watchpoints"},
    {"profile", cmd_profile, "[seconds] [hz]", "which of main's code runs, sampled, with its callers"},
    {
        "dualsense",
        cmd_dualsense,
        "slope <start> <end> <lo> <hi> | off",
        "the DualSense handlers as if the game set a trigger effect, on a stand-in whose own effect is a log line",
    },
    {"help", cmd_help, "[command]", "the commands, or one"},
};

/* help [command]: the socket's commands and the loader's, each with its words and what it does */
static int cmd_help(char **a, int n) {
    const char *only = n > 1 ? a[1] : NULL;
    int found = 0;
    for (size_t t = 0; t < sizeof TOOLS / sizeof TOOLS[0]; t++) {
        if (!only || is(only, TOOLS[t].name)) {
            reply("%-9s %s\n          %s\n", TOOLS[t].name, TOOLS[t].usage, TOOLS[t].what);
            found = 1;
        }
    }
    const char *verb = NULL;
    const char *usage = NULL;
    const char *what = NULL;
    for (int i = 0; zn_command_help(i, &verb, &usage, &what); i++) {
        if (!only || is(only, verb)) {
            reply("%-9s %s\n          %s (the command thread)\n", verb, usage, what);
            found = 1;
        }
    }
    if (!only) {
        reply("a library's own: sdk's call, node, nodes, enums, events, patches (docs/reference/socket.md)\n");
    }
    return found || fail("help: no command %s", only);
}

/* a library's request (on_request): its answer; 0 when no library has the line's first word */
static int library_request(const char *line) {
    char *answer = malloc(ANSWER);
    const int asked = answer ? zn_request(line, answer, ANSWER) : -1;
    if (asked > 0) {
        const size_t len = strlen(answer);
        reply("%s%sok\n", answer, len && answer[len - 1] != '\n' ? "\n" : "");
    } else if (asked == 0) {
        fail("%s", answer);
    }
    free(answer);
    return asked >= 0;
}

static void request(char *line) {
    line[strcspn(line, "\r\n")] = 0;
    char copy[4096];
    char *a[MAX_ARGS];
    int n = 0;
    snprintf(copy, sizeof copy, "%s", line);
    for (char *save = NULL, *w = strtok_r(copy, " ", &save); w && n < MAX_ARGS; w = strtok_r(NULL, " ", &save)) {
        a[n++] = w;
    }
    if (!n) {
        fail("empty");
        return;
    }
    if (!main_address() && !is(a[0], "help") && !is(a[0], "log")) {
        fail("no 1.4.3 main yet");
        return;
    }
    for (size_t t = 0; t < sizeof TOOLS / sizeof TOOLS[0]; t++) {
        if (is(a[0], TOOLS[t].name)) {
            if (TOOLS[t].run(a, n)) {
                reply("ok\n");
            }
            return;
        }
    }
    if (library_request(line)) {
        return;
    }
    /* a loader command: on the command thread, its log lines the answer */
    if (!zn_run(line, out_fd)) {
        fail("the command queue is full");
        return;
    }
    reply("ok\n");
}

static void *serve(void *arg_path) {
    const char *path = arg_path;
    struct sockaddr_un addr = {.sun_family = AF_UNIX};
    const int s = socket(AF_UNIX, SOCK_STREAM, 0);
    if (strlen(path) >= sizeof addr.sun_path) {
        zn_say("dev: the socket's path is too long: %s", path);
        return NULL;
    }
    snprintf(addr.sun_path, sizeof addr.sun_path, "%s", path);
    unlink(path);
    if (s < 0 || bind(s, (struct sockaddr *)&addr, sizeof addr) != 0 || listen(s, 4) != 0) {
        char why[128];
        zn_say("dev: no socket at %s (%s)", path, zn_error_text(errno, why, sizeof why));
        return NULL;
    }
    chmod(path, 0600);
    zn_say("dev: the developer socket at %s", path);
    for (;;) {
        const int c = accept(s, NULL, NULL);
        if (c < 0) {
            continue;
        }
        int one = 1;
        setsockopt(c, SOL_SOCKET, SO_NOSIGPIPE, &one, sizeof one);
        char line[4096];
        size_t n = 0;
        while (n < sizeof line - 1 && read(c, line + n, 1) == 1 && line[n] != '\n') {
            n++;
        }
        line[n] = 0;
        out_fd = c;
        gone = 0;
        request(line);
        out_fd = -1;
        close(c);
    }
    return NULL;
}

void dev_start(const char *socket_path) {
    pthread_t t = NULL;
    pthread_create(&t, NULL, serve, strdup(socket_path));
    pthread_detach(t);
}
