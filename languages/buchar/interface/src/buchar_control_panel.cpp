// =============================================
// File: languages\buchar\interface\src\buchar_control_panel.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/compiler/frontend/lang/language_init.hpp>
#include <bucle/compiler/lowering/ast_to_bir.hpp>
#include <bucle/langs/buchar/lowering/lowering_registry.generated.hpp>
#include <bucle/langs/buchar/sem/block_integrity_pass.hpp>
#include <bucle/langs/buchar/sem/module_resolution_pass.hpp>
#include <bucle/langs/buchar/sem/semantic_registry.generated.hpp>
#include <bucle/langs/buchar/sem/passes.hpp>
#include <bucle/compiler/sem/passes/pass_plan.hpp>
#include <bucle/compiler/sem/passes/basic_ast_passes.hpp>

// Defined in lowering_entrypoint.cpp (external linkage required for function pointer).
void buchar_lower_ast_to_bir_entrypoint(
    const ::bucle::ast::BaseASTNode& root,
    ::bucle::bir::Module&            mod,
    const ::bucle::lowering::ASTLoweringOptions& opts);

namespace {
static void register_buchar_language() {
  ::bucle::passes::register_basic_ast_passes();
  ::bucle::langs::buchar::sem::BlockIntegrityPass::registerFactory();
  ::bucle::langs::buchar::sem::ModuleResolutionPass::registerFactory();
  ::bucle::langs::buchar::sem::register_buchar_semantic_extensions();
  ::bucle::langs::buchar::sem::register_buchar_semantic_passes();
  ::bucle::langs::buchar::lowering::registerBucharLoweringExtensions();

  ::bucle::lowering::registerAstToBirLowerer(
      "buchar", &buchar_lower_ast_to_bir_entrypoint);

  ::bucle::passes::registerAstPassAlias("buchar", "block-integrity",           "BucharBlockIntegrityAST");
  ::bucle::passes::registerAstPassAlias("buchar", "resolve-uses",              "BucharModuleResolutionAST");
  ::bucle::passes::registerAstPassAlias("buchar", "build-scopes",              "BucharBuildScopesAST");
  ::bucle::passes::registerAstPassAlias("buchar", "collect-decls",             "BucharCollectDeclsAST");
  ::bucle::passes::registerAstPassAlias("buchar", "validate-reserved-names",   "BucharValidateReservedNamesAST");
  ::bucle::passes::registerAstPassAlias("buchar", "resolve-names",             "BucharResolveNamesAST");
  ::bucle::passes::registerAstPassAlias("buchar", "check-forward-refs",        "BucharCheckForwardRefsAST");
  ::bucle::passes::registerAstPassAlias("buchar", "resolve-builtins",          "BucharResolveBuiltinsAST");
  ::bucle::passes::registerAstPassAlias("buchar", "resolve-types",             "BucharResolveTypesAST");
  ::bucle::passes::registerAstPassAlias("buchar", "fixup-recursive-call-types", "BucharFixupRecursiveCallTypesAST");

  // NOTE: this hardcoded-mode pass plan is hand-maintained and must mirror the
  // ordered `passes` array in languages/buchar/sem/buchar_sem.json (which drives
  // the dynamic-mode interpreter). A pass present in the JSON but missing here
  // runs only in dynamic mode — a parity defect. fixup-recursive-call-types runs
  // after resolve-types so every function declaredType is assembled (FS-7/REC).
  ::bucle::passes::registerDefaultAstPassPlan("buchar", {
      "block-integrity", "resolve-uses", "build-scopes", "collect-decls",
      "validate-reserved-names", "resolve-names",
      "check-forward-refs", "resolve-builtins", "resolve-types",
      "fixup-recursive-call-types"
  });
}

} // namespace

BUCLE_REGISTER_LANGUAGE_INIT("buchar", register_buchar_language)
