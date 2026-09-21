// =============================================
// File: languages\pascalli\sem\src\json_hooks.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/sem/json_hooks.hpp>

#include <bucle/compiler/sem/hook_registry.hpp>
#include <bucle/compiler/sem/ops/sem_ops.hpp>

namespace bucle::langs::pascalli::sem {

// Implement language-specific semantic hooks here.
// Add a declaration to json_hooks.hpp for each hook function and register it
// in registerPascalliSemExtensions() so the dynamic sem interpreter can call it.

void registerPascalliSemExtensions() {
    // ::bucle::sem::registerSemStateHook("pascalli", "hook_name", &hook_fn);
}

} // namespace bucle::langs::pascalli::sem
