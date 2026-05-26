// =============================================
// File: languages\bubas\lowering\src\dynamic_lowerer.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUBAS’s Ultrasimple BUCLE Applied Syntax

#include <bucle/compiler/dyn-lower/interpreter.hpp>
#include <bucle/compiler/dyn-lower/context.hpp>
#include <bucle/compiler/dyn-lower/execution.hpp>
#include <bucle/compiler/dyn-lower/package.hpp>
#include <bucle/compiler/dyn-lower/validator.hpp>
#include <bucle/compiler/sem/context.hpp>
#include <bucle/compiler/bir/module.hpp>

using namespace bucle::lower;

namespace bucle::langs::bubas::lowering {
namespace {

bool bubas_dynamic_lower(const ::bucle::ast::BaseASTNode& root,
                             const ::bucle::sem::Context& sem,
                             ::bucle::bir::Module& out,
                             const LoweringPackage& package,
                             std::string& err) {
  LoweringContext C(out, &sem);
  LoweringInterpreter interp(C, package);
  return interp.lower(root, err);
}

struct BubasLoweringRegistrar {
  BubasLoweringRegistrar() {
    registerDynamicLowerer("bubas", &bubas_dynamic_lower);
    registerLanguageOpcodes("bubas",
      // expr opcodes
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
      },
      // stmt opcodes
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
  }
} g_registrar;

} // namespace
} // namespace bucle::langs::bubas::lowering
