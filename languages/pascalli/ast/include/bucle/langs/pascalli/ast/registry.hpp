// =============================================
// File: languages\pascalli\ast\include\bucle\langs\pascalli\ast\registry.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef BUCLE_LANGUAGES_PASCALLI_AST_REGISTRY_HPP
#define BUCLE_LANGUAGES_PASCALLI_AST_REGISTRY_HPP

#include <bucle/ast/lang_scoped.hpp> // bucle::ast::LangRegistrar (prefix helper)

namespace bucle::langs::pascalli::ast {
  // Register Buchar AST nodes under the language prefix held by LangRegistrar.
  // (Prefixed ONLY; no plain names.)
  void register_pascalli_nodes(::bucle::ast::LangRegistrar* reg);
}

#endif // BUCLE_LANGUAGES_PASCALLI_AST_REGISTRY_HPP
