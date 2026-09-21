// =============================================
// File: languages\bubas\sem\src\json_hooks.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUBAS’s Ultrasimple BUCLE Applied Syntax

#include <bucle/langs/bubas/sem/json_hooks.hpp>

#include <bucle/compiler/sem/hook_registry.hpp>
#include <bucle/compiler/sem/ops/sem_ops.hpp>
#include <bucle/compiler/sem/package.hpp>

namespace bucle::langs::bubas::sem {

// Implement language-specific semantic hooks here.
// Add a declaration to json_hooks.hpp for each hook function and register it
// in registerBubasSemExtensions() so the dynamic sem interpreter can call it.

void registerBubasSemExtensions() {
    // ::bucle::sem::registerSemStateHook("bubas", "hook_name", &hook_fn);

    // UNLINKED FROM THE GENERATED CONTRACT — READ BEFORE EDITING.
    // BUBAS's `sem.enabled` is `false` in manifest.json, so `bucle gen` never
    // produces a compiled-in SemanticPackage (no get_bubas_semantic_package()
    // exists, unlike BUCHAR/PASCALLI). The value below is therefore a
    // hand-maintained duplicate of `namePolicy.caseSensitive` in
    // languages/bubas/sem/bubas_sem.json, NOT sourced from it. If that JSON
    // value ever changes, this literal MUST change to match — otherwise the
    // hardcoded pipeline (which reads this registry) and the dynamic pipeline
    // (which loads the JSON contract directly) will silently disagree on
    // identifier case-sensitivity, breaking dynamic == hardcoded parity.
    // The proper long-term fix is to enable BUBAS sem generation
    // (`sem.enabled: true` + `bucle gen`/`submit --what sem`) and source this
    // from get_bubas_semantic_package().namePolicy the same way BUCHAR and
    // PASCALLI do — see registerBucharSemExtensions() / registerPascalliSemExtensions().
    ::bucle::sem::registerLanguageNamePolicy("bubas", {
        /*caseSensitive*/      false,
        /*canonicalization*/   "ascii",
        /*literalIntTypeName*/ "integer",
        /*literalRealTypeName*/"real"
    });
}

} // namespace bucle::langs::bubas::sem
