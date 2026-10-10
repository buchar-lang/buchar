// =============================================
// File: languages/pascalli/lowering/src/pascalli_runtime.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
//
// BUCLE/RUNTIME-3A converted PASCALLI's runtime algorithms to C. What is left
// here is the two things the campaign says stay: fragment registration, and the
// call into the core fixed-string runtime, which is a name-parameterized Tier-B
// facility shared with BUCHAR rather than a PASCALLI algorithm (RUNTIME-4 and
// RUNTIME-5 own that one).
//
// Twenty-five symbols and roughly 540 lines of IRBuilder became three C
// translation units under languages/pascalli/runtime/. With them went the
// dependency ordering this file used to document in prose and enforce by the
// order of its calls - a definer could only fill a function some earlier definer
// had already declared, and getting that order wrong left an undefined symbol in
// one source pattern and nowhere else. A translation unit has no such rule.

#include <bucle/langs/pascalli/lowering/runtime.hpp>

#include <bucle/compiler/backend/runtime/llvm_runtime.hpp>
#include <bucle/compiler/backend/runtime/runtime_fragment.hpp>

#include "embedded_pascalli_string_rt.hpp"
#include "embedded_pascalli_math_rt.hpp"
#include "embedded_pascalli_set_rt.hpp"

namespace bucle::runtime {

void registerPascalliRuntime() {
  // Three fragments for three ABI clusters (DG-RT-B). The string closure is
  // indivisible - alloc reaches strings_init, which publishes the descriptor
  // that names arc_destructor - while the scalar builtins and the set bitset
  // share nothing with it or with each other.
  //
  // `provides` is the selection key: a fragment is linked only into a module
  // that declared one of these and left it empty, which is the same condition an
  // IRBuilder definer uses. That is what lets the two coexist.
  registerRuntimeFragment(RuntimeFragment{
      "pascalli_string_rt",
      fragments::kPascalliStringRuntimeBitcode,
      fragments::kPascalliStringRuntimeBitcode_size,
      {"pascal_strings_init", "pascal_string_alloc",
       "pascal_string_arc_destructor", "pascal_string_from_literal",
       "pascal_string_ensure", "pascal_string_free", "pascal_string_copy_heap",
       "pascal_string_length",
       "pascal_string_eq", "pascal_string_pos", "pascal_string_concat",
       "pascal_string_copy", "pascal_string_insert", "pascal_string_delete",
       "write_cstr",
       // BUCLE/RUNTIME-4: the ARC adapter protocol, six symbols since
       // BUCHAR/6-9. BUCLE declares these; PASCALLI defines them, which is
       // what lets the shared string fragment produce and consume a PASCALLI
       // string without naming one.
       "bucle_string_arc_data", "bucle_string_arc_length",
       "bucle_string_arc_length_address", "bucle_string_arc_capacity",
       "bucle_string_arc_from_bytes", "bucle_string_arc_reserve"}});

  registerRuntimeFragment(RuntimeFragment{
      "pascalli_math_rt",
      fragments::kPascalliMathRuntimeBitcode,
      fragments::kPascalliMathRuntimeBitcode_size,
      {"pascal_abs_i64", "pascal_abs_f64", "pascal_sqrt", "pascal_trunc",
       "pascal_round", "pascal_ord_bool"}});

  registerRuntimeFragment(RuntimeFragment{
      "pascalli_set_rt",
      fragments::kPascalliSetRuntimeBitcode,
      fragments::kPascalliSetRuntimeBitcode_size,
      {"pascal_set_fill_range"}});

  // BUCLE/RUNTIME-4: PASCALLI registers no language materializer. Everything it
  // used to name here - the shared fixed-string algorithms - is BUCLE's own
  // fragment now, selected by the BUCLE names lowering emits, and everything
  // PASCALLI still owns is in the three fragments above. BUBAS reached this
  // shape in RUNTIME-3B; PASCALLI reaches it here.
}

} // namespace bucle::runtime
