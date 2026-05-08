// =============================================
// File: languages\buchar\ast\include\bucle\langs\buchar\ast\registry.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef BUCLE_LANGUAGES_BUCHAR_AST_REGISTRY_HPP
#define BUCLE_LANGUAGES_BUCHAR_AST_REGISTRY_HPP

#include <bucle/compiler/frontend/ast/lang_scoped.hpp> // bucle::ast::LangRegistrar (prefix helper)

namespace bucle::langs::buchar::ast {
  // Register Buchar AST nodes under the language prefix held by LangRegistrar.
  // (Prefixed ONLY; no plain names.)
  void register_buchar_nodes(::bucle::ast::LangRegistrar* reg);
}

#endif // BUCLE_LANGUAGES_BUCHAR_AST_REGISTRY_HPP
