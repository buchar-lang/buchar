// =============================================
// File: languages\pascalli\interface\src\pascalli_control_panel.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/compiler/frontend/lang/language_init.hpp>
#include <bucle/compiler/lowering/ast_to_bir.hpp>
#include <bucle/langs/pascalli/interface/lowering_entrypoint.hpp>
#include <bucle/langs/pascalli/lowering/lowering_registry.generated.hpp>
#include <bucle/langs/pascalli/sem/module_resolution_pass.hpp>
#include <bucle/langs/pascalli/sem/semantic_registry.generated.hpp>
#include <bucle/langs/pascalli/sem/passes.hpp>
#include <bucle/compiler/sem/passes/pass_plan.hpp>
#include <bucle/compiler/sem/passes/basic_ast_passes.hpp>

namespace {

static void register_pascalli_language() {
    bucle::passes::register_basic_ast_passes();
    ::bucle::langs::pascalli::sem::ModuleResolutionPass::registerFactory();
    ::bucle::langs::pascalli::sem::register_pascalli_semantic_extensions();
    ::bucle::langs::pascalli::sem::register_pascalli_semantic_passes();
    ::bucle::langs::pascalli::lowering::registerPascalliLoweringExtensions();

    bucle::lowering::registerAstToBirLowerer(
      "pascalli",
      &::bucle::langs::pascalli::lowering::lower_ast_to_bir_entrypoint);

    bucle::passes::registerAstPassAlias(
      "pascalli", "build-scopes", "PascalliBuildScopesAST");
    bucle::passes::registerAstPassAlias(
      "pascalli", "collect-decls", "PascalliCollectDeclsAST");
    bucle::passes::registerAstPassAlias(
      "pascalli", "resolve-builtins", "PascalliResolveBuiltinsAST");
    bucle::passes::registerAstPassAlias(
      "pascalli", "resolve-names", "PascalliResolveNamesAST");
    bucle::passes::registerAstPassAlias(
      "pascalli", "resolve-types", "PascalliResolveTypesAST");
    bucle::passes::registerAstPassAlias(
      "pascalli", "validate-contracts", "PascalliValidateContractsAST");
    bucle::passes::registerAstPassAlias(
      "pascalli", "validate-function-names", "PascalliValidateFunctionNamesAST");
    bucle::passes::registerAstPassAlias(
      "pascalli", "resolve-uses", "PascalliModuleResolutionAST");
    bucle::passes::registerAstPassAlias(
      "pascalli", "wire-uses", "PascalliResolveNamesAST");

    bucle::passes::registerDefaultAstPassPlan("pascalli",
        { "resolve-uses", "build-scopes", "collect-decls", "resolve-names",
          "resolve-builtins", "resolve-types", "validate-contracts",
          "validate-function-names" });
}

} // namespace

BUCLE_REGISTER_LANGUAGE_INIT("pascalli", register_pascalli_language)
