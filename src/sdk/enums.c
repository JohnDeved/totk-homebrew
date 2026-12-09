/* The game's enums by name: <data>/zonai/enums.txt (tools/gen/enums.py data), read at install. "E <name>
   <member>=<value>
   ..." lines are the named enums (the natives enums.*, natives' {Type} arguments, scripts' game.enum); "G <hash>
   <member> ..." lines a game data enum value's members (its value is a member's murmur3). Only read after the load:
   any thread. */
#include "sdk_int.h"

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

typedef struct {
    const char *name;    /* "PouchCategory" (E), or NULL (G) */
    uint32_t hash;       /* a game data value's name hash (G) */
    const char *members; /* "Weapon=0 Bow=1 ..." (E), "Close Open" (G): to the line's end */
} Line;

typedef struct {
    const char *name;
    size_t len;
    int value;
} Member;

static char *text; /* the file: lines point into it */
static Line *lines;
static size_t nlines;

uint32_t sdk_murmur3(const char *s) {
    const uint32_t c1 = 0xcc9e2d51U;
    const uint32_t c2 = 0x1b873593U;
    const size_t n = strlen(s);
    uint32_t h = 0;
    size_t i = 0;
    for (; i + 4 <= n; i += 4) {
        uint32_t k = 0;
        memcpy(&k, s + i, 4);
        k *= c1;
        k = (k << 15) | (k >> 17);
        h ^= k * c2;
        h = (h << 13) | (h >> 19);
        h = (h * 5) + 0xe6546b64U;
    }
    uint32_t k = 0;
    for (size_t j = n - i; j > 0; j--) {
        k = (k << 8) | (uint8_t)s[i + j - 1];
    }
    if (n > i) {
        k *= c1;
        k = (k << 15) | (k >> 17);
        h ^= k * c2;
    }
    h ^= (uint32_t)n;
    h = (h ^ (h >> 16)) * 0x85ebca6bU;
    h = (h ^ (h >> 13)) * 0xc2b2ae35U;
    return h ^ (h >> 16);
}

/* one line of the file (NUL-terminated) as an E or G line: 1, or 0 for another one */
static int add_line(char *line, Line *to) {
    if ((line[0] != 'E' && line[0] != 'G') || line[1] != ' ') {
        return 0;
    }
    char *name = line + 2;
    char *members = strchr(name, ' ');
    if (!members) {
        return 0;
    }
    *members++ = 0;
    to->name = line[0] == 'E' ? name : NULL;
    to->hash = line[0] == 'G' ? (uint32_t)strtoul(name, NULL, 16) : 0;
    to->members = members;
    return 1;
}

/* the whole file, NUL-terminated (NULL when there is none); *count its lines */
static char *read_all(const char *path, size_t *count) {
    FILE *f = fopen(path, "rb");
    if (!f) {
        return NULL;
    }
    (void)fseek(f, 0, SEEK_END);
    const long size = ftell(f);
    (void)fseek(f, 0, SEEK_SET);
    char *t = size > 0 ? calloc((size_t)size + 1, 1) : NULL; /* its NUL: calloc's */
    if (t && fread(t, 1, (size_t)size, f) != (size_t)size) {
        free(t);
        t = NULL;
    }
    (void)fclose(f);
    *count = 0;
    if (t) {
        for (const char *p = t; (p = strchr(p, '\n')) != NULL; p++) {
            (*count)++;
        }
    }
    return t;
}

int enums_load(const char *path) {
    size_t count = 0;
    char *t = read_all(path, &count);
    Line *ls = t ? calloc(count + 1, sizeof *ls) : NULL;
    if (!ls) {
        free(t);
        return -1;
    }
    size_t n = 0;
    for (char *save = NULL, *line = strtok_r(t, "\n", &save); line && n <= count; line = strtok_r(NULL, "\n", &save)) {
        n += (size_t)add_line(line, &ls[n]);
    }
    free(lines); /* an earlier load's (once per install: before other threads read them) */
    free(text);
    text = t;
    lines = ls;
    nlines = n;
    return (int)n;
}

static const Line *named(const char *type) {
    for (size_t i = 0; type && i < nlines; i++) {
        if (lines[i].name && strcmp(lines[i].name, type) == 0) {
            return &lines[i];
        }
    }
    return NULL;
}

/* the next "member=value" of an E line from *at: 1 (into m, *at past it), or 0 at its end */
static int next_member(const char **at, Member *m) {
    const char *p = *at + strspn(*at, " ");
    const size_t word = strcspn(p, " ");
    const char *eq = word ? memchr(p, '=', word) : NULL;
    if (!eq) {
        return 0;
    }
    m->name = p;
    m->len = (size_t)(eq - p);
    m->value = (int)strtol(eq + 1, NULL, 10);
    *at = p + word;
    return 1;
}

int sdk_enums_value(const char *type, const char *member, int *value) {
    const Line *l = named(type);
    const char *at = l ? l->members : "";
    Member m;
    while (member && next_member(&at, &m)) {
        if (strlen(member) == m.len && strncmp(m.name, member, m.len) == 0) {
            *value = m.value;
            return 1;
        }
    }
    return 0;
}

int sdk_enums_name(const char *type, int value, char *out) {
    const Line *l = named(type);
    const char *at = l ? l->members : "";
    Member m;
    while (next_member(&at, &m)) {
        if (m.value == value && m.len < SDK_NAME) {
            memcpy(out, m.name, m.len);
            out[m.len] = 0;
            return 1;
        }
    }
    return 0;
}

int sdk_enums_members(const char *type, char *out) {
    const Line *l = named(type);
    const char *at = l ? l->members : "";
    Member m;
    size_t used = 0;
    int count = 0;
    out[0] = 0;
    while (next_member(&at, &m) && used < SDK_TEXT) {
        used += (size_t)snprintf(out + used, SDK_TEXT - used, "%.*s = %d\n", (int)m.len, m.name, m.value);
        count++;
    }
    return count;
}

int enum_arg(const char *type, const char *word, int *value) {
    char *end = NULL;
    const long n = word ? strtol(word, &end, 0) : 0;
    if (word && end != word && *end == 0) {
        *value = (int)n;
        return 1;
    }
    return sdk_enums_value(type, word, value);
}

int enums_list(const char *start, char *out, size_t n) {
    size_t used = 0;
    int count = 0;
    out[0] = 0;
    for (size_t i = 0; i < nlines && used < n; i++) {
        if (lines[i].name && strncmp(lines[i].name, start, strlen(start)) == 0) {
            used += (size_t)snprintf(out + used, n - used, "%s\n", lines[i].name);
            count++;
        }
    }
    return count;
}

/* the member of a G line's members whose murmur3 is hash: 1 (its name into out), or 0 */
static int member_hashed(const char *members, uint32_t hash, char *out, size_t n) {
    char word[SDK_NAME];
    for (const char *p = members; *p; p += strspn(p, " ")) {
        const size_t len = strcspn(p, " ");
        snprintf(word, sizeof word, "%.*s", (int)len, p);
        p += len;
        if (sdk_murmur3(word) == hash) {
            snprintf(out, n, "%s", word);
            return 1;
        }
    }
    return 0;
}

int gd_enum_member(uint32_t value_hash, uint32_t member_hash, char *out, size_t n) {
    for (size_t i = 0; i < nlines; i++) {
        if (!lines[i].name && (!value_hash || lines[i].hash == value_hash)
            && member_hashed(lines[i].members, member_hash, out, n)) {
            return 1;
        }
    }
    return 0;
}
