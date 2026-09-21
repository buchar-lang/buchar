// =============================================
// File: languages\buchar\sem\src\semantic_registry.generated.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

// Generated composition wrapper — sem extension registry.
// Regenerate: bucle gen init --language buchar

#include <bucle/langs/buchar/sem/semantic_registry.generated.hpp>
#include <bucle/compiler/sem/package.hpp>
#include "bucle/langs/buchar/sem/json_hooks.hpp"

namespace bucle::langs::buchar::sem {

void register_buchar_semantic_extensions() {
  ::bucle::sem::registerLanguageNamePolicy("buchar", {
    /*caseSensitive*/      true,
    /*canonicalization*/   "ascii",
    /*literalIntTypeName*/ "int",
    /*literalRealTypeName*/"float"
  });
  registerBucharSemExtensions();
}

} // namespace bucle::langs::buchar::sem
