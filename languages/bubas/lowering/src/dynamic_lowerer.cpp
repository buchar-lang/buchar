// =============================================
// File: languages\bubas\lowering\src\dynamic_lowerer.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUBAS's Ultrasimple BUCLE Applied Syntax

#include <bucle/langs/bubas/lowering/bubas_lower_ops.hpp>
#include <bucle/langs/bubas/lowering/context.hpp>

#include <bucle/compiler/dyn-lower/interpreter.hpp>
#include <bucle/compiler/dyn-lower/context.hpp>
#include <bucle/compiler/dyn-lower/execution.hpp>
#include <bucle/compiler/dyn-lower/package.hpp>
#include <bucle/compiler/dyn-lower/validator.hpp>
#include <bucle/compiler/sem/context.hpp>
#include <bucle/compiler/bir/module.hpp>

namespace bucle::langs::bubas::lowering {
namespace {

// BUBAS dynamic lowerer always constructs bubas::lowering::Context;
// dispatcher downcast is safe by construction.
static bool bubas_dispatcher(const std::string& op,
                              ::bucle::lower::LoweringContext& ctx,
                              const ::bucle::ast::BaseASTNode& node,
                              const ::bucle::lower::LoweringInstruction& step) {
  auto& C = static_cast<Context&>(ctx);
  const auto& args = step.args;
  namespace bops = ::bucle::langs::bubas::lowering::ops;

  if (op == "emit_raw_cstr") {
    bops::impl_emit_raw_cstr(C, node, args.value("fieldName", "text"));
    return true;
  }

  if (op == "emit_f64_const") {
    bops::impl_emit_f64_const(C, node, args.value("valueField", "value"));
    return true;
  }

  if (op == "emit_f64_unary") {
    bops::impl_emit_f64_unary(C, node,
      args.value("operField",    "oper"),
      args.value("operandField", "OPERAND"));
    return true;
  }

  if (op == "emit_f64_binary") {
    bops::impl_emit_f64_binary(C, node,
      args.value("operField", "oper"),
      args.value("lhsField",  "LHS"),
      args.value("rhsField",  "RHS"));
    return true;
  }

  if (op == "load_f64_var") {
    bops::impl_load_f64_var(C, node,
      args.value("identField", "identifier"),
      args.value("roleField",  "role"),
      args.value("addrRole",   "assignment_target"));
    return true;
  }

  if (op == "lower_sm_for") {
    bops::impl_lower_sm_for(C, node,
      args.value("varField",  "VARIABLE"),
      args.value("fromField", "FROM"),
      args.value("toField",   "TO"),
      args.value("stepField", "STEP"));
    return true;
  }

  if (op == "lower_sm_next") {
    bops::impl_lower_sm_next(C, node, args.value("varField", "VARIABLE"));
    return true;
  }

  if (op == "lower_sm_program") {
    bops::impl_lower_sm_program(C, node, args.value("linesField", "LINES"));
    return true;
  }

  if (op == "lower_sm_goto") {
    bops::impl_lower_sm_goto(C, node, args.value("targetField", "TARGET"));
    return true;
  }

  if (op == "lower_sm_gosub") {
    bops::impl_lower_sm_gosub(C, node, args.value("targetField", "TARGET"));
    return true;
  }

  if (op == "lower_sm_return") {
    bops::impl_lower_sm_return(C, node);
    return true;
  }

  if (op == "lower_basic_if") {
    bops::impl_lower_basic_if(C, node,
      args.value("conditionField", "CONDITION"),
      args.value("thenField",      "THEN_BRANCH"));
    return true;
  }

  if (op == "lower_f64_assign") {
    bops::impl_lower_f64_assign(C, node,
      args.value("lhsField", "TARGET"),
      args.value("rhsField", "VALUE"));
    return true;
  }

  if (op == "lower_basic_stop") {
    bops::impl_lower_basic_stop(C, node);
    return true;
  }

  if (op == "lower_basic_print") {
    bops::impl_lower_basic_print(C, node,
      args.value("sequenceField", "SEQUENCE"),
      args.value("printNumFn",    "bubas_print_number"),
      args.value("printStrFn",    "bubas_print_string"),
      args.value("printNlFn",     "bubas_print_newline"),
      args.value("printTabFn",    "bubas_print_tab"));
    return true;
  }

  if (op == "lower_basic_program") {
    bops::impl_lower_basic_program(C, node, args.value("linesField", "LINES"));
    return true;
  }

  if (op == "lower_bubas_dim") {
    bops::impl_lower_bubas_dim(C, node,
      args.value("identField", "IDENT"),
      args.value("dimsField",  "DIMENSIONS"));
    return true;
  }

  if (op == "lower_bubas_array_access") {
    bops::impl_lower_bubas_array_access(C, node,
      args.value("varField",   "ARRAY_VAR"),
      args.value("indexField", "INDEX"),
      args.value("roleField",  "role"));
    return true;
  }

  if (op == "lower_bubas_string_literal") {
    bops::impl_lower_bubas_string_literal(C, node, args.value("valueField", "text"));
    return true;
  }

  if (op == "lower_bubas_identifier") {
    bops::impl_lower_bubas_identifier(C, node,
      args.value("identField", "identifier"),
      args.value("roleField",  "role"));
    return true;
  }

  if (op == "lower_bubas_assign") {
    bops::impl_lower_bubas_assign(C, node,
      args.value("targetField", "TARGET"),
      args.value("valueField",  "VALUE"));
    return true;
  }

  if (op == "lower_bubas_binary_op") {
    bops::impl_lower_bubas_binary_op(C, node,
      args.value("opField",  "oper"),
      args.value("lhsField", "LHS"),
      args.value("rhsField", "RHS"));
    return true;
  }

  if (op == "lower_bubas_string_unary_fn") {
    bops::impl_lower_bubas_string_unary_fn(C, node,
      args.value("nameField", "name"),
      args.value("argField",  "ARG"));
    return true;
  }

  if (op == "lower_bubas_string_arg_numeric_fn") {
    bops::impl_lower_bubas_string_arg_numeric_fn(C, node,
      args.value("nameField", "name"),
      args.value("argField",  "ARG"));
    return true;
  }

  if (op == "lower_bubas_def_fn") {
    bops::impl_lower_bubas_def_fn(C, node,
      args.value("nameField",   "NAME"),
      args.value("paramsField", "PARAMETERS"),
      args.value("bodyField",   "BODY"));
    return true;
  }

  if (op == "lower_bubas_fn_call") {
    bops::impl_lower_bubas_fn_call(C, node,
      args.value("calleeField",    "CALLEE"),
      args.value("argumentsField", "ARGUMENTS"));
    return true;
  }

  if (op == "lower_bubas_input") {
    bops::impl_lower_bubas_input(C, node, args.value("targetField", "TARGET"));
    return true;
  }

  if (op == "lower_bubas_numeric_unary_fn") {
    bops::impl_lower_bubas_numeric_unary_fn(C, node,
      args.value("nameField", "name"),
      args.value("argField",  "ARG"));
    return true;
  }

  if (op == "lower_bubas_rnd") {
    bops::impl_lower_bubas_rnd(C, node);
    return true;
  }

  return false;
}

bool bubas_dynamic_lower(const ::bucle::ast::BaseASTNode& root,
                         const ::bucle::sem::Context& sem,
                         ::bucle::bir::Module& out,
                         const ::bucle::lower::LoweringPackage& package,
                         std::string& err) {
  Context C(out, &sem);
  ::bucle::lower::LoweringInterpreter interp(C, package);
  return interp.lower(root, err);
}

struct BubasLoweringRegistrar {
  BubasLoweringRegistrar() {
    ::bucle::lower::registerDynamicLowerer("bubas", &bubas_dynamic_lower);
    ::bucle::lower::registerLangOpcodeDispatcher("bubas", &bubas_dispatcher);
    ::bucle::lower::registerLanguageOpcodes("bubas",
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
