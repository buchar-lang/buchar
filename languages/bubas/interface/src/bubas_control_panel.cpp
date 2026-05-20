// =============================================
// File: languages\bubas\interface\src\bubas_control_panel.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUBAS’s Ultrasimple BUCLE Applied Syntax

#include <bucle/compiler/frontend/lang/language_init.hpp>
#include <bucle/compiler/lowering/ast_to_bir.hpp>
#include <bucle/langs/bubas/interface/lowering_entrypoint.hpp>
#include <bucle/langs/bubas/sem/passes.hpp>
#include <bucle/compiler/sem/passes/pass_plan.hpp>
#include <bucle/compiler/sem/passes/basic_ast_passes.hpp>

namespace {

static void register_bubas_language() {
    bucle::passes::register_basic_ast_passes();
    ::bucle::langs::bubas::sem::register_bubas_semantic_passes();

    bucle::lowering::registerAstToBirLowerer(
      "bubas",
      &::bucle::langs::bubas::lowering::lower_ast_to_bir_entrypoint);

    bucle::passes::registerAstPassAlias(
      "bubas", "build-scopes", "BubasBuildScopesAST");
    bucle::passes::registerAstPassAlias(
      "bubas", "collect-decls", "BubasCollectDeclsAST");
    bucle::passes::registerAstPassAlias(
      "bubas", "resolve-builtins", "BubasResolveBuiltinsAST");
    bucle::passes::registerAstPassAlias(
      "bubas", "resolve-names", "BubasResolveNamesAST");
    bucle::passes::registerAstPassAlias(
      "bubas", "resolve-types", "BubasResolveTypesAST");
    bucle::passes::registerAstPassAlias(
      "bubas", "resolve-uses", "BubasModuleResolutionAST");
    bucle::passes::registerAstPassAlias(
      "bubas", "wire-uses", "BubasResolveNamesAST");

    bucle::passes::registerDefaultAstPassPlan("bubas",
        { "resolve-uses",  "build-scopes",  "collect-decls",  "resolve-names",  "resolve-builtins",  "resolve-types" });
}

} // namespace

BUCLE_REGISTER_LANGUAGE_INIT("bubas", register_bubas_language)
