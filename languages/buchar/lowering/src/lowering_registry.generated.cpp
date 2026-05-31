// =============================================
// File: languages\buchar\lowering\src\lowering_registry.generated.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCHAR's Universal Computational Hammer for Analysis and Research

// Generated composition wrapper — lowering extension registry.
// Wires the handwritten dynamic lowerer and Tier C dispatcher into the
// BUCLE dynamic lowering pipeline. Driven by buchar_lower.json.
// Regenerate: bucle gen init --language buchar

#include "bucle/langs/buchar/lowering/lower_ops.hpp"
#include <bucle/compiler/dyn-lower/context.hpp>
#include <bucle/compiler/dyn-lower/execution.hpp>
#include <bucle/compiler/dyn-lower/interpreter.hpp>
#include <bucle/compiler/dyn-lower/package.hpp>
#include <bucle/compiler/dyn-lower/validator.hpp>
#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/sem/context.hpp>
#include <bucle/compiler/bir/module.hpp>
#include <string>

namespace bucle::langs::buchar::lowering {

// Forward declarations from dynamic_lowerer.cpp.
extern bool buchar_stmt_dispatcher(
    const std::string& op,
    ::bucle::lower::LoweringContext& ctx,
    const ::bucle::ast::BaseASTNode& node,
    const ::bucle::lower::LoweringInstruction& step);

extern bool buchar_dynamic_lower(
    const ::bucle::ast::BaseASTNode& root,
    const ::bucle::sem::Context& sem,
    ::bucle::bir::Module& out,
    const ::bucle::lower::LoweringPackage& package,
    std::string& err);

namespace {
struct BucharGeneratedLoweringRegistrar {
  BucharGeneratedLoweringRegistrar() {
    ::bucle::lower::registerDynamicLowerer("buchar", &buchar_dynamic_lower);
    ::bucle::lower::registerLangOpcodeDispatcher("buchar", &buchar_stmt_dispatcher);
    ::bucle::lower::registerLanguageOpcodes("buchar",
      {
      },
      {
        "buchar_lower_program",
        "buchar_lower_value_decl",
        "buchar_lower_def_fn",
        "buchar_lower_return",
        "buchar_lower_stmt_sequence",
        "buchar_lower_seq_item_decl",
      });
  }
} g_buchar_generated_lowering_registrar;
} // namespace

} // namespace bucle::langs::buchar::lowering
