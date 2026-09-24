// =============================================
// File: languages\bubas\interface\src\bubas_control_panel.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUBAS’s Ultrasimple BUCLE Applied Syntax

#include <bucle/compiler/frontend/lang/language_init.hpp>
#include <bucle/compiler/lowering/ast_to_bir.hpp>
#include <bucle/langs/bubas/interface/lowering_entrypoint.hpp>
#include <bucle/langs/bubas/lowering/lowering_registry.generated.hpp>
#include <bucle/langs/bubas/sem/semantic_filter_pass.hpp>
#include <bucle/langs/bubas/sem/semantic_registry.generated.hpp>
#include <bucle/langs/bubas/sem/passes.hpp>
#include <bucle/compiler/sem/passes/pass_plan.hpp>
#include <bucle/compiler/sem/passes/basic_ast_passes.hpp>

namespace {

static void register_bubas_language() {
    bucle::passes::register_basic_ast_passes();
    ::bucle::langs::bubas::sem::BubasSemanticFilterPass::registerFactory();
    ::bucle::langs::bubas::sem::register_bubas_semantic_extensions();
    ::bucle::langs::bubas::sem::register_bubas_semantic_passes();
    ::bucle::langs::bubas::lowering::registerBubasLoweringExtensions();

    bucle::lowering::registerAstToBirLowerer(
      "bubas",
      &::bucle::langs::bubas::lowering::lower_ast_to_bir_entrypoint);

    ::bucle::passes::registerDefaultAstPassPlan(
      "bubas", {"bubas_semantic_filter"});
}

} // namespace

BUCLE_REGISTER_LANGUAGE_INIT("bubas", register_bubas_language)
