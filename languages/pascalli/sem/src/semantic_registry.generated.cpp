// =============================================
// File: languages\pascalli\sem\src\semantic_registry.generated.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

// Generated composition wrapper — sem extension registry.
// Regenerate: bucle gen init --language pascalli

#include <bucle/langs/pascalli/sem/semantic_registry.generated.hpp>
#include <bucle/compiler/sem/package.hpp>
#include "bucle/langs/pascalli/sem/json_hooks.hpp"

namespace bucle::langs::pascalli::sem {

void register_pascalli_semantic_extensions() {
  ::bucle::sem::registerLanguageNamePolicy("pascalli", {
    /*caseSensitive*/      false,
    /*canonicalization*/   "ascii",
    /*literalIntTypeName*/ "integer",
    /*literalRealTypeName*/"real"
  });
  registerPascalliSemExtensions();
}

} // namespace bucle::langs::pascalli::sem
