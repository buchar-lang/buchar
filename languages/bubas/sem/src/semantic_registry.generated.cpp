// =============================================
// File: languages\bubas\sem\src\semantic_registry.generated.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUBAS's Ultrasimple BUCLE Applied Syntax

// Generated composition wrapper — sem extension registry.
// Regenerate: bucle gen init --language bubas

#include <bucle/langs/bubas/sem/semantic_registry.generated.hpp>
#include <bucle/compiler/sem/package.hpp>
#include "bucle/langs/bubas/sem/json_hooks.hpp"

namespace bucle::langs::bubas::sem {

void register_bubas_semantic_extensions() {
  ::bucle::sem::registerLanguageNamePolicy("bubas", {
    /*caseSensitive*/      false,
    /*canonicalization*/   "ascii",
    /*literalIntTypeName*/ "number",
    /*literalRealTypeName*/"number"
  });
  registerBubasSemExtensions();
}

} // namespace bucle::langs::bubas::sem
