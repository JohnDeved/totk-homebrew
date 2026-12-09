/* Text helpers the loader and the libraries share (header only): a whole file read, and "x,y,z" parsed. */
#pragma once
#include <stdio.h>
#include <stdlib.h>

/* the whole file at path, NUL-terminated (free it), or NULL when there is none, it cannot be read, or it is longer than
   most bytes (0: any length) */
static inline char *zn_file_text(const char *path, size_t most) {
    FILE *f = fopen(path, "rbe");
    if (!f) {
        return NULL;
    }
    char *t = NULL;
    const long size = fseek(f, 0, SEEK_END) == 0 ? ftell(f) : -1;
    if (size >= 0 && (!most || (size_t)size <= most) && fseek(f, 0, SEEK_SET) == 0) {
        t = calloc((size_t)size + 1, 1); /* its NUL: calloc's */
    }
    if (t && fread(t, 1, (size_t)size, f) != (size_t)size) {
        free(t);
        t = NULL;
    }
    (void)fclose(f); /* read only: nothing to lose */
    return t;
}

/* "x,y,z" (three numbers, commas between, nothing after) into out: 1, or 0 */
static inline int zn_vec3_text(const char *text, float out[3]) {
    const char *p = text;
    for (int i = 0; i < 3; i++) {
        char *end = NULL;
        out[i] = strtof(p, &end);
        if (end == p || *end != (i < 2 ? ',' : 0)) {
            return 0;
        }
        p = end + 1;
    }
    return 1;
}
