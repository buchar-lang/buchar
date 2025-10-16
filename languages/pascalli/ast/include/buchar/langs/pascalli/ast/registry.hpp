// =============================================
// File: languages/buchar/ast/include/buchar/langs/buchar/ast/registry.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_LANGUAGES_BUCHAR_AST_REGISTRY_HPP
#define BUCHAR_LANGUAGES_BUCHAR_AST_REGISTRY_HPP

#include <buchar/ast/lang_scoped.hpp> // buchar::ast::LangRegistrar (prefix helper)

namespace buchar::langs::buchar::ast {
  // Register Buchar AST nodes under the language prefix held by LangRegistrar.
  // (Prefixed ONLY; no plain names.)
  void register_buchar_nodes(::buchar::ast::LangRegistrar* reg);
}

#endif // BUCHAR_LANGUAGES_BUCHAR_AST_REGISTRY_HPP
