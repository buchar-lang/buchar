/* =============================================
 * File: languages\pascalli\runtime\pascalli_set_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
 *
 * Derivation: original. Written for this runtime; no other implementation was
 * a source.
 *
 * BUCLE/RUNTIME-3A - PASCALLI's set support, as a runtime fragment.
 *
 * One symbol, its own fragment: it shares nothing with the string closure or
 * with the scalar builtins, so a program that uses sets and no strings links
 * this and nothing else.
 *
 * This is PASCALLI `set of`, a value bitset laid out as an array of 64-bit
 * words with a fixed low bound - deliberately a different type from BUCHAR's
 * `set[T]`, which is an ARC-managed hash table. The two share a word in the
 * source languages and nothing in the runtime.
 */

#include "bucle_rt_platform.h"
#include "pascalli_rt_abi.h"

/* Set every bit for the inclusive ordinal range [lo, hi], where bit 0 of word 0
 * represents `base_low`. The description spells `words` as an opaque pointer,
 * so the cast is here rather than in the prototype; RUNTIME-7 owns giving the
 * description a typed pointer spelling. */
void pascal_set_fill_range(void* words, int64_t lo, int64_t hi,
                           int64_t base_low) {
  uint64_t* w = (uint64_t*)words;
  for (int64_t i = lo; i <= hi; ++i) {
    const uint64_t offset = (uint64_t)(i - base_low);
    w[offset >> 6] |= (uint64_t)1 << (offset & 63u);
  }
}
