// =============================================
// File: languages\buchar\sem\src\semantic_registry.generated.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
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
