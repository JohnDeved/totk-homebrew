/* The log: stderr and <data>/zonai/zonai.log (ZONAI_LOG); a command's lines to its socket too. */

#include "loader/internal.h"

/* ---- the log: stderr and <data>/zonai/zonai.log (ZONAI_LOG) ---- */
__thread int reply_fd = -1; /* the command thread, while it runs a request from the developer socket */

/* A line in the log file, after the time. A failed write is not worth saying anywhere. */
static void log_write(const char *line) {
    const time_t t = time(NULL);
    struct tm tm = {0};
    char ts[16] = "";
    localtime_r(&t, &tm);
    (void)strftime(ts, sizeof ts, "%H:%M:%S", &tm);
    (void)fprintf(logfile, "%s %s\n", ts, line);
    (void)fflush(logfile);
}

static void vsay(const char *fmt, va_list ap) __attribute__((format(printf, 1, 0)));

static void vsay(const char *fmt, va_list ap) {
    char line[1024];
    vsnprintf(line, sizeof line, fmt, ap);
    (void)fprintf(stderr, "[zonai] %s\n", line); /* the same */
    if (reply_fd >= 0) {
        dprintf(reply_fd, "%s\n", line);
    }
    /* a mod out: the last thing said while it installed */
    if (staging) {
        snprintf(staging_line, sizeof staging_line, "%s", line);
    }
    if (logfile) {
        log_write(line);
    }
}

void say(const char *fmt, ...) {
    va_list ap = NULL;
    va_start(ap, fmt);
    vsay(fmt, ap);
    va_end(ap);
}

void zn_say(const char *fmt, ...) {
    va_list ap = NULL;
    va_start(ap, fmt);
    vsay(fmt, ap);
    va_end(ap);
}

const char *zn_log_path(void) {
    return logpath;
}

const char *zn_env(const char *name) {
    return getenv(name); /* NOLINT(concurrency-mt-unsafe): set before the game starts, never changed */
}

const char *zn_error_text(int err, char *buf, size_t n) {
    if (strerror_r(err, buf, n) != 0) {
        snprintf(buf, n, "error %d", err);
    }
    return buf;
}

NSString *zn_string(const char *s) {
    NSString *t = s ? @(s) : nil;
    return t ? t : @"";
}

/* whole or not at all: a temporary file renamed over it */
void save_file(const char *path, const char *text) {
    char tmp[1300];
    snprintf(tmp, sizeof tmp, "%s.new", path);
    FILE *f = fopen(tmp, "w");
    if (!f) {
        say("%s: not saved (no file)", path);
        return;
    }
    const int wrote = fputs(text, f) >= 0;
    if (fclose(f) != 0 || !wrote || rename(tmp, path) != 0) {
        say("%s: not saved", path);
        unlink(tmp);
    }
}
