// =============================================
// File: languages/pascalli/lowering/src/pascalli_runtime.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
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

#include <bucle/compiler/backend/runtime/fixed_string_runtime.hpp>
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
       "pascal_string_free", "pascal_string_copy_heap", "pascal_string_length",
       "pascal_string_eq", "pascal_string_pos", "pascal_string_concat",
       "pascal_string_copy", "pascal_string_insert", "pascal_string_delete",
       "pascal_string_view_data", "pascal_string_view_length",
       "pascal_string_ref_length_address", "pascal_string_ref_capacity",
       "write_cstr"}});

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

  registerLanguageRuntime("pascalli", [](llvm::Module& M) {
    // The shared fixed-string runtime, parameterized by PASCALLI's names. It
    // reaches the ARC string only through the view adapters the string fragment
    // provides, and it may declare pascal_string_from_literal on demand - which
    // materializeBuiltinRuntime's second fragment-link pass then answers.
    ::bucle::runtime::materializeFixedStringRuntime(M, {
      "pascal",
      "write_fixed_cstr",
      "pascal_fixed_string_capacity_error",
      "pascal_fixed_string_init_literal",
      "pascal_fixed_string_copy",
      "pascal_fixed_string_from_arc",
      "pascal_fixed_string_to_arc",
      "pascal_fixed_string_view_data",
      "pascal_fixed_string_view_length",
      "pascal_fixed_string_ref_length_address",
      "pascal_string_view_equal",
      "pascal_string_view_concat",
      "pascal_string_view_copy",
      "pascal_string_view_pos",
      "pascal_fixed_string_ref_insert",
      "pascal_fixed_string_ref_delete",
      "pascal_string_view_data",
      "pascal_string_view_length",
      "pascal_string_from_literal"
    });
  });
}

} // namespace bucle::runtime
