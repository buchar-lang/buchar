// =============================================
// File: languages/bubas/lowering/src/bubas_runtime.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research
//
// BUCLE/RUNTIME-3B finished converting the BUBAS runtime to C. What is left
// here is fragment registration, which is all a language whose runtime is
// entirely C needs: BUBAS has no shared Tier-B facility to call into, so unlike
// PASCALLI it registers no language materializer at all, and materializeBuiltinRuntime
// simply finds no "bubas" callback to run.
//
// Twenty-one symbols and roughly 400 lines of IRBuilder became two C
// translation units under languages/bubas/runtime/. With them went the
// dependency ordering this file used to document in prose and enforce by the
// order of its calls - including a second pass over the
// from_cstr -> alloc -> init -> destructor chain, run in case read_string had
// introduced a fresh declaration. A translation unit has no such rule.

#include <bucle/langs/bubas/lowering/runtime.hpp>

#include <bucle/compiler/backend/runtime/runtime_fragment.hpp>

#include "embedded_bubas_rt.hpp"
#include "embedded_bubas_string_rt.hpp"

namespace bucle::runtime {

void registerBubasRuntime() {
  // Two fragments for two ABI clusters (DG-RT-B). The split is the BubasString
  // layout: bubas_string_rt.c is every symbol that reads or writes it, so the
  // layout has one C spelling, and bubas_rt.c is the scalar surface, which
  // touches no payload and is what a BUBAS program with no strings links alone.
  //
  // `provides` is the selection key: a fragment is linked only into a module
  // that declared one of these and left it empty, which is the same condition an
  // IRBuilder definer uses. That is what let the two coexist while this
  // conversion was half done.
  registerRuntimeFragment(RuntimeFragment{
      "bubas_rt",
      fragments::kBubasRuntimeBitcode,
      fragments::kBubasRuntimeBitcode_size,
      {"bubas_print_number", "bubas_print_newline", "bubas_print_tab",
       "bubas_pow", "bubas_sgn", "bubas_rnd", "bubas_rng_init",
       "bubas_input_number", "bubas_error"}});

  registerRuntimeFragment(RuntimeFragment{
      "bubas_string_rt",
      fragments::kBubasStringRuntimeBitcode,
      fragments::kBubasStringRuntimeBitcode_size,
      {"bubas_strings_init", "bubas_string_alloc",
       "bubas_string_arc_destructor", "bubas_string_from_cstr",
       "bubas_string_concat", "bubas_string_cmp", "bubas_chr", "bubas_code",
       "bubas_str_fn", "bubas_val", "bubas_read_string",
       "bubas_print_string", "bucle_string_arc_from_bytes",
       "bucle_string_arc_data"}});
}

} // namespace bucle::runtime
