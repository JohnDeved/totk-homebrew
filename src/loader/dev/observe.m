/* Watch, log, window, shot, help. */

#include "loader/dev/dev_int.h"

/* ---- watch, log, window, shot ---- */

/* The value now, as text (a chain is followed again each time). */
static void watch_sample(const char *expr_text, const char *type, int size, uint64_t *at, char *cur, size_t n) {
    uint8_t b[8];
    if (!eval(expr_text, at) || !zn_read(*at, b, (size_t)size)) {
        snprintf(cur, n, "(not readable)");
        return;
    }
    format(type, b, cur, n);
}

int cmd_watch(char **a, int n) {
    uint64_t at = 0;
    const int size = n > 2 ? type_size(a[2]) : 0;
    if (n < 3 || !size || !eval(a[1], &at)) {
        return fail("watch <expr> <u8|u16|u32|u64|i32|f32|f64|ptr> [seconds] [hz]");
    }
    const double seconds = arg(a, n, 3, 10);
    const double hz = arg(a, n, 4, 30);
    const uint64_t t0 = zn_now_ns();
    char prev[160] = "";
    char cur[160];
    char w[96];
    int changes = 0;
    while (zn_now_ns() - t0 < (uint64_t)(seconds * 1e9) && !gone) {
        watch_sample(a[1], a[2], size, &at, cur, sizeof cur);
        if (strcmp(cur, prev) != 0) {
            reply("+%.3f s %s %s\n", (double)(zn_now_ns() - t0) / 1e9, where(at, w, sizeof w), cur);
            snprintf(prev, sizeof prev, "%s", cur);
            changes++;
        }
        usleep((useconds_t)(1e6 / hz));
    }
    reply("%d changes in %.0f s\n", changes > 1 ? changes - 1 : 0, seconds);
    return 1;
}

/* the last lines */
static void log_tail(FILE *f, int want) {
    char line[1200];
    long *ends = calloc(4096, sizeof *ends);
    int count = 0;
    if (want > 4000) {
        want = 4000;
    }
    while (fgets(line, sizeof line, f)) {
        ends[count++ % 4096] = ftell(f);
    }
    const int from = count > want ? count - want : 0;
    if (fseek(f, from ? ends[(from - 1) % 4096] : 0, SEEK_SET) == 0) {
        while (fgets(line, sizeof line, f)) {
            reply("%s", line);
        }
    }
    free(ends);
}

/* the new lines, for a while (whole lines only) */
static void log_follow(FILE *f, double seconds) {
    char line[1200];
    const uint64_t t0 = zn_now_ns();
    if (fseek(f, 0, SEEK_END) != 0) {
        return;
    }
    long at = ftell(f);
    while (zn_now_ns() - t0 < (uint64_t)(seconds * 1e9) && !gone) {
        if (fgets(line, sizeof line, f) && strchr(line, '\n')) {
            reply("%s", line);
            at = ftell(f);
            continue;
        }
        clearerr(f); /* nothing new yet, or half a line: from the last whole one again */
        if (fseek(f, at, SEEK_SET) != 0) {
            return;
        }
        usleep(100000);
    }
}

int cmd_log(char **a, int n, int follow) {
    FILE *f = fopen(zn_log_path(), "r");
    if (!f) {
        return fail("no log");
    }
    if (follow) {
        log_follow(f, arg(a, n, 1, 10));
    } else {
        log_tail(f, (int)arg(a, n, 1, 30));
    }
    (void)fclose(f); /* read only: nothing to lose */
    return 1;
}

/* the game window's number (tools/zn capture photographs it) */
int cmd_window(char **a, int n) {
    (void)a;
    (void)n;
    __block long number = 0;
    __block NSRect frame = NSZeroRect;
    dispatch_sync(dispatch_get_main_queue(), ^{
        Class game = NSClassFromString(@"TOTKInputView");
        for (NSWindow *w in NSApp.windows) {
            if (game && [w.contentView isKindOfClass:game]) {
                number = w.windowNumber;
                frame = w.frame;
            }
        }
    });
    if (!number) {
        return fail("no game window yet");
    }
    reply(
        "window %ld %.0f %.0f %.0f %.0f\n",
        number,
        frame.origin.x,
        frame.origin.y,
        frame.size.width,
        frame.size.height
    );
    return 1;
}

/* upstream's input file: TOTK_INPUT_FILE, or input.txt by the layouts */
static int input_file(char *path, size_t n) {
    const char *in = zn_env("TOTK_INPUT_FILE");
    const char *c = zn_env("TOTK_CONTROLS");
    if (in && *in) {
        snprintf(path, n, "%s", in);
        return 1;
    }
    snprintf(path, n, "%s", c && *c ? c : "");
    char *slash = strrchr(path, '/');
    if (!slash) {
        return 0;
    }
    snprintf(slash + 1, n - (size_t)(slash + 1 - path), "input.txt");
    return 1;
}

/* the game picture, through upstream's input file */
int cmd_shot(char **a, int n) {
    char path[1200];
    struct stat st;
    if (n < 2 || a[1][0] != '/') {
        return fail("shot <absolute path>");
    }
    if (!input_file(path, sizeof path)) {
        return fail("no input file");
    }
    unlink(a[1]);
    char why[128];
    FILE *f = fopen(path, "a");
    if (!f) {
        return fail("%s: %s", path, zn_error_text(errno, why, sizeof why));
    }
    const int wrote = fprintf(f, "shot %s\n", a[1]) > 0;
    if (fclose(f) != 0 || !wrote) {
        return fail("%s: not written", path);
    }
    for (int i = 0; i < 60 && stat(a[1], &st) != 0; i++) {
        usleep(100000);
    }
    if (stat(a[1], &st) != 0) {
        return fail("no picture in 6 s (a paused or hidden window draws none)");
    }
    usleep(200000);
    stat(a[1], &st);
    reply("%s (%lld bytes)\n", a[1], (long long)st.st_size);
    return 1;
}

int cmd_help(char **a, int n) {
    (void)a;
    (void)n;
    reply(
        "read write dis find refine scan xref trace watch log follow window shot | reload[!] load unload keep start "
        "latest set value state word panel mark (see src/loader/dev)\n"
    );
    return 1;
}
