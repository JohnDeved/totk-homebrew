/* Expressions (main+0x.., registers, names, arithmetic) and typed values. */

#include "loader/dev/dev_int.h"

/* ---- expressions ---- */
static const char *ep;

static int eok;

static uint64_t expr(void);

/* main, sw:<switch>, value:<key>, an upstream export */
static uint64_t named(const char *name) {
    const void *p = NULL;
    if (strcmp(name, "main") == 0) {
        return main_address();
    }
    if (strncmp(name, "sw:", 3) == 0) {
        p = zn_sw_slot(name + 3);
    } else if (strncmp(name, "value:", 6) == 0) {
        p = zn_value_slot(name + 6);
    } else {
        p = dlsym(RTLD_DEFAULT, name);
    }
    if (!p) {
        eok = 0;
    }
    return (uint64_t)(uintptr_t)p;
}

static uint64_t term(void) {
    while (*ep == ' ') {
        ep++;
    }
    /* the 8 bytes there */
    if (*ep == '[') {
        ep++;
        const uint64_t a = expr();
        uint64_t v = 0;
        const int closed = *ep == ']';
        if (closed) {
            ep++;
        }
        if (!closed || !zn_read(a, &v, 8)) {
            eok = 0;
        }
        return v;
    }
    if (isdigit((unsigned char)*ep)) {
        char *end = NULL;
        const uint64_t v = strtoull(ep, &end, 0);
        ep = end;
        return v;
    }
    char name[96];
    int n = 0;
    while (*ep && (isalnum((unsigned char)*ep) || strchr("_:.", *ep)) && n < 95) {
        name[n++] = *ep++;
    }
    name[n] = 0;
    if (n) {
        return named(name);
    }
    eok = 0;
    return 0;
}

static uint64_t expr(void) {
    uint64_t v = term();
    for (;;) {
        while (*ep == ' ') {
            ep++;
        }
        if (*ep != '+' && *ep != '-') {
            return v;
        }
        const int minus = *ep++ == '-';
        const uint64_t t = term();
        v = minus ? v - t : v + t;
    }
}

int eval(const char *s, uint64_t *out) {
    ep = s;
    eok = 1;
    *out = expr();
    return eok && !*ep;
}

/* ---- typed values ---- */
int is(const char *a, const char *b) {
    return strcmp(a, b) == 0;
}

int type_size(const char *t) {
    if (is(t, "u8")) {
        return 1;
    }
    if (is(t, "u16")) {
        return 2;
    }
    if (is(t, "u32") || is(t, "i32") || is(t, "f32")) {
        return 4;
    }
    if (is(t, "u64") || is(t, "f64") || is(t, "ptr")) {
        return 8;
    }
    return 0;
}

/* f32 / f64 as a number: 1 when the type is one of them. */
static int format_float(const char *t, const uint8_t *b, char *out, size_t n) {
    if (is(t, "f32")) {
        float f = NAN;
        memcpy(&f, b, 4);
        snprintf(out, n, "%g", (double)f);
        return 1;
    }
    if (is(t, "f64")) {
        double f = 0;
        memcpy(&f, b, 8);
        snprintf(out, n, "%g", f);
        return 1;
    }
    return 0;
}

void format(const char *t, const uint8_t *b, char *out, size_t n) {
    uint64_t u = 0;
    char w[96];
    if (format_float(t, b, out, n)) {
        return;
    }
    memcpy(&u, b, (size_t)type_size(t));
    if (is(t, "i32")) {
        snprintf(out, n, "%d", (int32_t)u);
    } else if (is(t, "ptr")) {
        snprintf(out, n, "%#llx %s", (unsigned long long)u, u ? where(u, w, sizeof w) : "");
    } else {
        snprintf(out, n, "%#llx (%llu)", (unsigned long long)u, (unsigned long long)u);
    }
}

int parse_value(const char *t, const char *s, uint8_t *b) {
    char *end = NULL;
    if (is(t, "f32")) {
        const float f = strtof(s, &end);
        memcpy(b, &f, 4);
        return *end == 0;
    }
    if (is(t, "f64")) {
        const double f = strtod(s, &end);
        memcpy(b, &f, 8);
        return *end == 0;
    }
    const uint64_t u = strtoull(s, &end, 0);
    memcpy(b, &u, (size_t)type_size(t));
    return *end == 0 && type_size(t) > 0;
}
