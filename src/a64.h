/* A64 encodings, with absolute addresses (at: where the instruction is; to: where it goes). 0 when out of reach. */
#pragma once
#include <stdint.h>
#include <string.h>

/* d fits a signed immediate of imm_bits counting words: +-2^(imm_bits + 1) bytes (imm26, a b: +-128 MiB). */
static inline int a64_in(int64_t d, int imm_bits) { return d % 4 == 0 && d >= -(1ll << (imm_bits + 1)) && d < (1ll << (imm_bits + 1)); }
static inline uint32_t a64_b(uint64_t at, uint64_t to) {
    const int64_t d = (int64_t)(to - at); return a64_in(d, 26) ? 0x14000000u | ((uint32_t)(d >> 2) & 0x3ffffffu) : 0;
}
static inline uint32_t a64_off19(uint64_t at, uint64_t to) { return ((uint32_t)(((int64_t)(to - at)) >> 2) & 0x7ffffu) << 5; }
static inline uint32_t a64_off14(uint64_t at, uint64_t to) { return ((uint32_t)(((int64_t)(to - at)) >> 2) & 0x3fffu) << 5; }
static inline uint32_t a64_ldr_lit(uint64_t at, uint64_t lit, unsigned xt) { return 0x58000000u | a64_off19(at, lit) | xt; }   /* ldr xt, lit */
static inline uint32_t a64_cbz(uint64_t at, uint64_t to, unsigned wt) { return 0x34000000u | a64_off19(at, to) | wt; }       /* cbz wt */
static inline uint32_t a64_cbnz_x(uint64_t at, uint64_t to, unsigned xt) { return 0xb5000000u | a64_off19(at, to) | xt; }   /* cbnz xt */
static inline uint32_t a64_bcond(uint64_t at, uint64_t to, unsigned cond) { return 0x54000000u | a64_off19(at, to) | cond; }
static inline uint32_t a64_tbz(uint64_t at, uint64_t to, unsigned bit, unsigned wt, int nz) {   /* tbz / tbnz wt, #bit (< 32) */
    return (nz ? 0x37000000u : 0x36000000u) | (bit << 19) | a64_off14(at, to) | wt;
}
static inline uint32_t a64_adrp(unsigned rd, uint64_t at, uint64_t target) {   /* adrp rd, target's page */
    const int64_t pages = (int64_t)(target >> 12) - (int64_t)(at >> 12);
    if (pages < -(1ll << 20) || pages >= (1ll << 20)) return 0;
    const uint32_t imm = (uint32_t)pages & 0x1fffffu;
    return 0x90000000u | ((imm & 3) << 29) | ((imm >> 2) << 5) | rd;
}
static inline void a64_lit(uint32_t *w, unsigned word, const void *p) { const uint64_t a = (uint64_t)(uintptr_t)p; memcpy(&w[word], &a, 8); }
