// =============================================
// File: languages\buchar\lowering\src\dynamic_lowerer.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/lowering/context.hpp>
#include <bucle/langs/buchar/lowering/lower_ops.hpp>

#include <bucle/compiler/dyn-lower/interpreter.hpp>
#include <bucle/compiler/dyn-lower/execution.hpp>
#include <bucle/compiler/dyn-lower/package.hpp>
#include <bucle/compiler/dyn-lower/validator.hpp>
#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/sem/context.hpp>

#include <string>
#include <vector>

namespace bucle::langs::buchar::lowering {

// ─────────────────────────────────────────────────────────────────────────────
// Dynamic dispatcher for BUCHAR Tier C opcodes.
// ─────────────────────────────────────────────────────────────────────────────
static bool buchar_stmt_dispatcher(
    const std::string&                          opName,
    ::bucle::lower::LoweringContext&            base,
    const ::bucle::ast::BaseASTNode&            node,
    const ::bucle::lower::LoweringInstruction&  step)
{
  auto& C    = static_cast<Context&>(base);
  const auto& args = step.args;

  if (opName == "buchar_lower_program") {
    std::string declsField = args.value("declsField", "DECLS");
    std::vector<std::string> runtimeInitFns;
    if (args.contains("runtimeInitFns") && args["runtimeInitFns"].is_array())
      for (const auto& v : args["runtimeInitFns"])
        if (v.is_string()) runtimeInitFns.push_back(v.get<std::string>());
    ops::impl_buchar_lower_program(C, node, declsField, runtimeInitFns);
    return true;
  }

  if (opName == "buchar_lower_value_decl") {
    ops::impl_buchar_lower_value_decl(C, node,
        args.value("nameField",  "NAME"),
        args.value("typeField",  "TYPE"),
        args.value("valueField", "VALUE"));
    return true;
  }

  if (opName == "buchar_lower_def_fn") {
    ops::impl_buchar_lower_def_fn(C, node,
        args.value("nameField",       "NAME"),
        args.value("paramsField",     "PARAMS"),
        args.value("returnTypeField", "RETURN_TYPE"),
        args.value("bodyField",       "BODY"));
    return true;
  }

  if (opName == "buchar_lower_return") {
    ops::impl_buchar_lower_return(C, node,
        args.value("valueField", "VALUE"));
    return true;
  }

  if (opName == "buchar_lower_stmt_sequence") {
    ops::impl_buchar_lower_stmt_sequence(C, node,
        args.value("stmtField", "STMT"),
        args.value("nextField", "NEXT"));
    return true;
  }

  if (opName == "buchar_lower_seq_item_decl") {
    ops::impl_buchar_lower_seq_item_decl(C, node,
        args.value("itemField", "ITEM"),
        args.value("nextField", "NEXT"));
    return true;
  }

  return false;
}

// ─────────────────────────────────────────────────────────────────────────────
// buchar_dynamic_lower — DynamicLowerFn entry point.
// Creates a BUCHAR Context and drives the LoweringInterpreter over the AST.
// ─────────────────────────────────────────────────────────────────────────────
static bool buchar_dynamic_lower(
    const ::bucle::ast::BaseASTNode&    root,
    const ::bucle::sem::Context&        sem,
    ::bucle::bir::Module&               out,
    const ::bucle::lower::LoweringPackage& package,
    std::string&                        err) {
  Context C(out, &sem);
  ::bucle::lower::LoweringInterpreter interp(C, package);
  return interp.lower(root, err);
}

// ─────────────────────────────────────────────────────────────────────────────
// Static registrar: runs before main().
// ─────────────────────────────────────────────────────────────────────────────
namespace {
struct BucharLowerRegistrar {
  BucharLowerRegistrar() {
    ::bucle::lower::registerDynamicLowerer("buchar", &buchar_dynamic_lower);

    ::bucle::lower::registerLanguageOpcodes("buchar",
      {},  // no BUCHAR Tier C expr ops
      {    // BUCHAR Tier C stmt ops
        "buchar_lower_program",
        "buchar_lower_value_decl",
        "buchar_lower_def_fn",
        "buchar_lower_return",
        "buchar_lower_stmt_sequence",
        "buchar_lower_seq_item_decl"
      });

    ::bucle::lower::registerLangOpcodeDispatcher(
        "buchar", &buchar_stmt_dispatcher);
  }
} g_buchar_lower_registrar;
} // namespace

} // namespace bucle::langs::buchar::lowering
