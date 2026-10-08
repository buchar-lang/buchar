// =============================================
// File: languages\buchar\lowering\src\lowering_registry.generated.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

// Generated composition wrapper — lowering extension registry.
// Wires the handwritten dynamic lowerer, optional Tier C dispatcher, and
// runtime registrar into the BUCLE lowering pipeline. Driven by buchar_lower.json.
// Regenerate: bucle gen init --language buchar

#include <bucle/langs/buchar/lowering/lowering_registry.generated.hpp>
#include "bucle/langs/buchar/lowering/dynamic_lowerer.hpp"
#include "bucle/langs/buchar/lowering/runtime.hpp"
#include <bucle/compiler/dyn-lower/execution.hpp>
#include <bucle/compiler/dyn-lower/interpreter.hpp>
#include <bucle/compiler/dyn-lower/validator.hpp>

namespace bucle::langs::buchar::lowering {

void registerBucharLoweringExtensions() {
    ::bucle::lower::registerDynamicLowerer("buchar", &buchar_dynamic_lower);
    ::bucle::lower::registerLangOpcodeDispatcher("buchar", &buchar_stmt_dispatcher);
    ::bucle::lower::registerLanguageOpcodes("buchar",
      {
        "buchar_lower_noop",
        "buchar_lower_tuple_literal",
        "buchar_lower_list_construct",
        "buchar_lower_set_construct",
        "buchar_lower_assoc_construct",
        "buchar_lower_sparsematrix_construct",
        "buchar_lower_array_construct",
        "buchar_lower_dynarray_construct",
        "buchar_lower_view_construct",
        "buchar_lower_string_slice",
        "buchar_lower_subscript",
        "buchar_lower_member_expr",
        "buchar_lower_variant_is",
        "buchar_lower_variant_as",
        "buchar_lower_call",
        "buchar_lower_binary_op",
        "buchar_lower_unary_op",
        "buchar_lower_identifier",
        "buchar_lower_ref_expr",
      },
      {
        "buchar_lower_using",
        "buchar_lower_with",
        "buchar_lower_rebase",
        "buchar_lower_show",
        "buchar_lower_program",
        "buchar_lower_value_decl",
        "buchar_lower_grouped_value_decl",
        "buchar_lower_def_fn",
        "buchar_lower_return",
        "buchar_lower_stmt_sequence",
        "buchar_lower_seq_item_decl",
        "buchar_lower_noop",
        "buchar_lower_while",
        "buchar_lower_for_in",
        "buchar_lower_aug_assign",
        "buchar_lower_tuple_unpack",
        "buchar_lower_match",
        "buchar_lower_assign",
      });
    ::bucle::runtime::registerBucharRuntime();
}

} // namespace bucle::langs::buchar::lowering
