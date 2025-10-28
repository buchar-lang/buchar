// =============================================
// File: languages/buchar/ast/include/buchar/langs/buchar/ast/registry.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCLE_LANGUAGES_PASCALLI_AST_REGISTRY_HPP
#define BUCLE_LANGUAGES_PASCALLI_AST_REGISTRY_HPP

#include <bucle/ast/lang_scoped.hpp> // bucle::ast::LangRegistrar (prefix helper)

namespace bucle::langs::pascalli::ast {
  // Register Buchar AST nodes under the language prefix held by LangRegistrar.
  // (Prefixed ONLY; no plain names.)
  void register_pascalli_nodes(::bucle::ast::LangRegistrar* reg);
}

#endif // BUCLE_LANGUAGES_PASCALLI_AST_REGISTRY_HPP
