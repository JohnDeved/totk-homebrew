/* Searches over AArch64 code (scan.h): the decoders behind xref, callers, func and scan, live and static. */
#include "hook/scan.h"

#include <stdlib.h>
#include <string.h>

uint64_t scan_branch_target(uint32_t x, uint64_t pc, const char **kind) {
    if ((x & 0x7c000000U) == 0x14000000U) {
        *kind = x >> 31 ? "bl" : "b";
        return pc + (uint64_t)((int64_t)((uint64_t)x << 38) >> 36);
    }
    if ((x & 0xff000010U) == 0x54000000U || (x & 0x7e000000U) == 0x34000000U) {
        *kind = "branch (cond / cbz)";
        return pc + (uint64_t)((int64_t)((uint64_t)((x >> 5) & 0x7ffff) << 45) >> 43);
    }
    return 0;
}

/* The page an adrp at pc makes. */
static uint64_t adrp_page(uint32_t x, uint64_t pc) {
    const int64_t imm = (int64_t)((((uint64_t)((x >> 5) & 0x7ffff) << 2) | ((x >> 29) & 3)) << 43) >> 31;
    return (pc & ~0xfffULL) + (uint64_t)imm;
}

/* An add (immediate) on the page: the address, or 0. */
static uint64_t add_target(uint32_t y, uint64_t page) {
    const unsigned shift = (y >> 22) & 1 ? 12 : 0;
    return (y & 0xff800000U) == 0x91000000U ? page + (((y >> 10) & 0xfff) << shift) : 0;
}

/* A load / store (unsigned offset, scaled by its size) on the page: the address, or 0. */
static uint64_t load_store_target(uint32_t y, uint64_t page) {
    if ((y & 0x3b000000U) != 0x39000000U) {
        return 0;
    }
    const unsigned size = y >> 30;
    const unsigned simd_q = ((y >> 26) & 1) && size == 0 && ((y >> 22) & 3) >= 2;
    const unsigned scale = simd_q ? 16 : 1U << size;
    return page + ((uint64_t)((y >> 10) & 0xfff) * scale);
}

/* The adrp at code[i] (pc) with the adds and loads / stores on its register in the next five words: the first address
   one makes (want 0), or want when one makes it; else 0. */
static uint64_t adrp_use(const uint32_t *code, size_t i, size_t n, uint64_t pc, uint64_t want, const char **kind) {
    if ((code[i] & 0x9f000000U) != 0x90000000U) {
        return 0;
    }
    const uint64_t page = adrp_page(code[i], pc);
    const unsigned rd = code[i] & 31;
    for (size_t k = i + 1; k < i + 6 && k < n; k++) {
        const uint32_t y = code[k];
        if (((y >> 5) & 31) != rd) {
            continue;
        }
        const uint64_t a = add_target(y, page);
        const uint64_t l = load_store_target(y, page);
        if (a && (!want || a == want)) {
            *kind = "adrp+add";
            return a;
        }
        if (l && (!want || l == want)) {
            *kind = "adrp+load/store";
            return l;
        }
    }
    return 0;
}

uint64_t scan_adrp_target(const uint32_t *code, size_t i, size_t n, uint64_t pc, const char **kind) {
    return adrp_use(code, i, n, pc, 0, kind);
}

const char *scan_adrp_reaches(const uint32_t *code, size_t i, size_t n, uint64_t pc, uint64_t t) {
    const char *kind = NULL;
    return adrp_use(code, i, n, pc, t, &kind) ? kind : NULL;
}

int scan_pattern(char *const *args, int n, uint8_t pat[64], uint8_t mask[64]) {
    char hex[512] = "";
    int len = 0;
    for (int i = 0; i < n; i++) {
        strlcat(hex, args[i], sizeof hex);
    }
    for (const char *p = hex; p[0] && p[1] && len < 64; p += 2, len++) {
        const char b[3] = {p[0], p[1], 0};
        char *end = NULL;
        mask[len] = p[0] == '?' ? 0 : 0xff;
        pat[len] = p[0] == '?' ? 0 : (uint8_t)strtoul(b, &end, 16);
        if (mask[len] && *end) {
            return -1;
        }
    }
    return len;
}

int scan_matches(const uint8_t *p, const uint8_t *pat, const uint8_t *mask, size_t len) {
    for (size_t k = 0; k < len; k++) {
        if ((p[k] & mask[k]) != pat[k]) {
            return 0;
        }
    }
    return 1;
}
