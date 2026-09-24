// =============================================
// File: languages\bubas\sem\src\json_hooks.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUBAS's Ultrasimple BUCLE Applied Syntax

#include <bucle/langs/bubas/sem/json_hooks.hpp>
#include <bucle/langs/bubas/sem/package.hpp>

#include <bucle/compiler/sem/hook_registry.hpp>
#include <bucle/compiler/sem/package.hpp>

namespace bucle::langs::bubas::sem {

void registerBubasSemExtensions() {
  // ::bucle::sem::registerSemStateHook("bubas", "hook_name", &hook_fn);
  ::bucle::sem::registerLanguageNamePolicy(
      "bubas", get_bubas_semantic_package().namePolicy);
}

} // namespace bucle::langs::bubas::sem
