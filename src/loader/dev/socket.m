/* The developer's interface: a Unix socket (<data>/zonai/dev.sock, mode 0600; tools/zn is its client) answering
   one command per connection, the command table, and the replies. */

#include "loader/dev/dev_int.h"

/* The developer's interface: a Unix socket (<data>/zonai/dev.sock, mode 0600; tools/zn is its client) answering one
   request line per connection, then "ok" or "error: ...". Loader commands (reload, load, unload, keep, start, latest,
   set, value, state, word, panel, mark, a mod's own) run on the command thread with their log lines as the
   answer. The tools here run on the socket's thread:
     read <expr> [n] [hex|u8|u16|u32|u64|i32|f32|f64|ptr|str]    write <expr> <type> <value>...    dis <expr> [n]
     find <u8..f64|str|hex> <value> [in <from> <size>]    refine <value>    places [from] [n]    scan <hex bytes in
   memory order, ?? any>    xref <expr> trace <expr>[,<expr>...] [hits] [seconds] [x<n>=<v>]    watchw <expr> [size]
   [seconds] [r|w|rw]    watch <expr> <type> [seconds] [hz]    log [n]    follow [seconds]    window shot <path>    pad
   <buttons a+zr+up... | none> [seconds] [lx= ly= rx= ry=] [then <buttons> ...] (alone: the reads) An expression:
   numbers, main, an upstream export, sw:<switch>, value:<key>, + / -, [x] the 8 bytes at x. */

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
static const struct {
    const char *name;
    int (*run)(char **a, int n);
} TOOLS[] = {
    {"read", cmd_read},
    {"write", cmd_write},
    {"dis", cmd_dis},
    {"find", cmd_find_new},
    {"refine", cmd_refine},
    {"places", cmd_places},
    {"scan", cmd_scan},
    {"xref", cmd_xref},
    {"trace", cmd_trace},
    {"watch", cmd_watch},
    {"log", cmd_log_tail},
    {"follow", cmd_follow},
    {"window", cmd_window},
    {"shot", cmd_shot},
    {"pad", cmd_pad},
    {"watchw", cmd_watchw},
    {"profile", cmd_profile},
    {"help", cmd_help},
};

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
