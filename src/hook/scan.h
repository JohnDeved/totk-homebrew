/* Searches over AArch64 code, shared by the developer socket (dev.m: the running game's main) and the static tool
   (re.c: main.patched.bin, no game): what a branch or an adrp pair reaches, and byte patterns with wildcards. */
#pragma once
#include <stddef.h>
#include <stdint.h>

/* What the instruction x at pc reaches: b / bl, b.cond / cbz / cbnz (*kind names it), else 0. */
uint64_t scan_branch_target(uint32_t x, uint64_t pc, const char **kind);
/* The address the adrp at code[i] (pc) makes with an add or a load / store on its register in the next five words
   (within n), its kind in *kind; 0 when none follows. */
uint64_t scan_adrp_target(const uint32_t *code, size_t i, size_t n, uint64_t pc, const char **kind);
/* Whether the adrp at code[i] (pc), with any add or load / store on its register in the next five words, reaches t: its
   kind, or NULL. */
const char *scan_adrp_reaches(const uint32_t *code, size_t i, size_t n, uint64_t pc, uint64_t t);
/* The words args[0..n) as bytes (hex pairs, ?? any) into pat / mask: their count, or -1 (not hex). */
int scan_pattern(char *const *args, int n, uint8_t pat[64], uint8_t mask[64]);
/* the bytes at p equal to pat under mask */
int scan_matches(const uint8_t *p, const uint8_t *pat, const uint8_t *mask, size_t len);
