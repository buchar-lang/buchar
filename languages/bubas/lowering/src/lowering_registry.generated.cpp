// =============================================
// File: languages\bubas\lowering\src\lowering_registry.generated.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUBAS’s Ultrasimple BUCLE Applied Syntax

// Generated composition wrapper — lowering extension registry.
// Wires the handwritten dynamic lowerer, optional Tier C dispatcher, and
// runtime registrar into the BUCLE lowering pipeline. Driven by bubas_lower.json.
// Regenerate: bucle gen init --language bubas

#include <bucle/langs/bubas/lowering/lowering_registry.generated.hpp>
#include "bucle/langs/bubas/lowering/dynamic_lowerer.hpp"
#include "bucle/langs/bubas/lowering/runtime.hpp"
#include <bucle/compiler/dyn-lower/execution.hpp>
#include <bucle/compiler/dyn-lower/interpreter.hpp>
#include <bucle/compiler/dyn-lower/validator.hpp>

namespace bucle::langs::bubas::lowering {

void registerBubasLoweringExtensions() {
    ::bucle::lower::registerDynamicLowerer("bubas", &bubas_dynamic_lower);
    ::bucle::lower::registerLangOpcodeDispatcher("bubas", &bubas_dispatcher);
    ::bucle::lower::registerLanguageOpcodes("bubas",
      {
        "emit_raw_cstr",
        "emit_f64_const",
        "emit_f64_unary",
        "emit_f64_binary",
        "load_f64_var",
        "lower_bubas_array_access",
        "lower_bubas_string_literal",
        "lower_bubas_identifier",
        "lower_bubas_binary_op",
        "lower_bubas_string_unary_fn",
        "lower_bubas_string_arg_numeric_fn",
        "lower_bubas_fn_call",
        "lower_bubas_numeric_unary_fn",
        "lower_bubas_rnd",
        "lower_bubas_timer",
        "lower_bubas_ticks",
        "lower_bubas_msec",
        "lower_bubas_command_count",
        "lower_bubas_shell",
      },
      {
        "lower_sm_for",
        "lower_sm_next",
        "lower_sm_program",
        "lower_sm_goto",
        "lower_sm_gosub",
        "lower_sm_return",
        "lower_basic_if",
        "lower_f64_assign",
        "lower_basic_stop",
        "lower_basic_print",
        "lower_basic_program",
        "lower_bubas_dim",
        "lower_bubas_assign",
        "lower_bubas_def_fn",
        "lower_bubas_input",
      });
    ::bucle::runtime::registerBubasRuntime();
}

} // namespace bucle::langs::bubas::lowering
