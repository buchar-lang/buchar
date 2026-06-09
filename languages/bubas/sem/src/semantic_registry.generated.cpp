// =============================================
// File: languages\bubas\sem\src\semantic_registry.generated.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUBAS’s Ultrasimple BUCLE Applied Syntax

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
    /*literalIntTypeName*/ "integer",
    /*literalRealTypeName*/"real"
  });
  registerBubasSemExtensions();
}

} // namespace bucle::langs::bubas::sem
