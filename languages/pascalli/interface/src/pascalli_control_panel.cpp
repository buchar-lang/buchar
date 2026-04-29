// =============================================
// File: languages\pascalli\interface\src\pascalli_control_panel.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
//
// Purpose:
//   Centralized "control panel" that wires Pascalli-specific infrastructure
//   into the shared BUCLE pipeline. It registers once, via the global
//   LanguageInit registry, and can be activated from CLIs by calling:
//
//       bucle::lang::initLanguage("pascalli");
//
// What gets wired here:
//   - AST → BIR lowerer for "pascalli"
//   - AST pass aliases and the default AST pass plan
//   - (Optionally) BIR pass aliases / default plan (none yet)
//
// Notes:
//   - The actual lowerer function must be visible (non-static) somewhere:
//         void lower_pascalli_ast_to_bir(const bucle::ast::BaseASTNode&,
//                                        bucle::bir::Module&,
//                                        const bucle::lowering::ASTLoweringOptions&);
//
//   - This TU only *registers*; it does not own implementations of passes or lowerers.
//

#include <bucle/lang/language_init.hpp>      // register_language_init, BUCLE_REGISTER_LANGUAGE_INIT
#include <bucle/lowering/ast_to_bir.hpp>     // registerAstToBirLowerer, ASTLoweringOptions
#include <bucle/langs/pascalli/interface/lowering_entrypoint.hpp>  // lower_ast_to_bir_entrypoint(...)
#include <bucle/langs/pascalli/sem/json_hooks.hpp>
#include <bucle/langs/pascalli/sem/passes.hpp>
#include <bucle/langs/pascalli/lowering/lower_hook_registry.hpp>

#include <bucle/passes/pass_plan.hpp>
#include <bucle/passes/basic_ast_passes.hpp> // register_basic_ast_passes()

// Use the public entrypoint you implemented:
using bucle::langs::pascalli::lowering::lower_ast_to_bir_entrypoint;

namespace {

// One function that wires the entire language “pascalli” into the pipeline.
// It is registered below via BUCLE_REGISTER_LANGUAGE_INIT and will be invoked
// when bucle::lang::initLanguage("pascalli") is called.
static void register_pascalli_language()
{
    // 0) Ensure common AST pass factories are available (idempotent).
    bucle::passes::register_basic_ast_passes();
    ::bucle::langs::pascalli::sem::register_pascalli_semantic_json_hooks();
    ::bucle::langs::pascalli::sem::register_pascalli_semantic_passes();
    ::bucle::langs::pascalli::lowering::register_pascalli_lowering_hooks();

    // 1) AST → BIR lowerer
    bucle::lowering::registerAstToBirLowerer(
      "pascalli",
      &::bucle::langs::pascalli::lowering::lower_ast_to_bir_entrypoint);

    // 2) AST pass aliases + default plan
    bucle::passes::registerAstPassAlias("pascalli", "build-scopes",     "PascalliBuildScopesAST");
    bucle::passes::registerAstPassAlias("pascalli", "collect-decls",    "PascalliCollectDeclsAST");
    bucle::passes::registerAstPassAlias("pascalli", "resolve-names",    "PascalliResolveNamesAST");
    bucle::passes::registerAstPassAlias("pascalli", "resolve-builtins", "PascalliResolveBuiltinsAST");
    bucle::passes::registerAstPassAlias("pascalli", "resolve-types",    "PascalliResolveTypesAST");
    bucle::passes::registerAstPassAlias("pascalli", "wire-uses",        "PascalliResolveNamesAST");
    bucle::passes::registerDefaultAstPassPlan("pascalli",
        { "build-scopes", "collect-decls", "resolve-names", "resolve-builtins", "resolve-types" }
    );

    // 3) (Optional) BIR pass aliases / defaults — none for now.
    // bucle::passes::registerBirPassAlias("pascalli", "dce", "DeadCodeElim");
    // bucle::passes::registerDefaultBirPassPlan("pascalli", { "dce" });
}

} // namespace

// Register the control-panel function with the LanguageInit registry.
// Linking this TU is sufficient; CLIs just call initLanguage("pascalli").
BUCLE_REGISTER_LANGUAGE_INIT("pascalli", register_pascalli_language)
