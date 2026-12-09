/* The developer socket, shared between its files: replies, addresses, arguments. */

#pragma once

#include "game_build.h"
#include "hook/scan.h"
#include "loader/dev/profile.h"
#include "loader/dev/watchpoint.h"
#include "loader/loader.h"

#import <AppKit/AppKit.h>

#include <ctype.h>
#include <dlfcn.h>
#include <errno.h>
#include <mach/mach.h>
#include <mach/mach_vm.h>
#include <math.h>
#include <pthread.h>
#include <stdarg.h>
#include <stdatomic.h>
#include <sys/socket.h>
#include <sys/stat.h>
#include <sys/un.h>
#include <time.h>
#include <unistd.h>

enum {
    TEXT = MAIN_TEXT_END,
    IMAGE = MAIN_IMAGE,
    MAX_ARGS = 24,
    ANSWER = 1 << 16, /* a library's answer to a request, at most */
};

/* ---- shared state (defined in the file named) ---- */

/* socket.m */
extern int gone;

/* ---- shared functions ---- */

/* socket.m */
void reply(const char *fmt, ...) __attribute__((format(printf, 1, 2)));
int fail(const char *fmt, ...) __attribute__((format(printf, 1, 2)));
uint64_t main_address(void);
int in_main(uint64_t a);
const char *where(uint64_t a, char *buf, size_t n);
double arg(char **a, int n, int i, double fallback);

/* expr.m */
int eval(const char *s, uint64_t *out);
int is(const char *a, const char *b);
int type_size(const char *t);
void format(const char *t, const uint8_t *b, char *out, size_t n);
int parse_value(const char *t, const char *s, uint8_t *b);

/* memory.m */
int cmd_read(char **a, int n);
int cmd_write(char **a, int n);
int cmd_dis(char **a, int n);

/* search.m */
int cmd_find(char **a, int n, int refine);
int cmd_places(char **a, int n);
int cmd_scan(char **a, int n);
int cmd_xref(char **a, int n);

/* trace.m */
void arg_text(uint64_t x, char *out, size_t n);
int cmd_trace(char **a, int n);

/* observe.m */
int cmd_watch(char **a, int n);
int cmd_log(char **a, int n, int follow);
int cmd_window(char **a, int n);
int cmd_shot(char **a, int n);

/* pad.m */
int cmd_pad(char **a, int n);
int cmd_dualsense(char **a, int n);
int cmd_key(char **a, int n);
int cmd_tick(char **a, int n);

/* await.m */
int cmd_await(char **a, int n);
int cmd_frames(char **a, int n);

/* research.m */
int cmd_watchw(char **a, int n);
int cmd_profile(char **a, int n);
