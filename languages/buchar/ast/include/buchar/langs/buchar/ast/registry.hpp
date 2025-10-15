// =============================================
// File: languages/buchar/ast/include/buchar/langs/buchar/ast/registry.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_LANGUAGES_BUCHAR_AST_REGISTRY_HPP
#define BUCHAR_LANGUAGES_BUCHAR_AST_REGISTRY_HPP

#include <buchar/ast/lang_scoped.hpp> // buchar::ast::LangRegistrar (prefix helper)

namespace buchar::langs::buchar::ast {

  // Legacy entry point: registers Buchar AST node types using legacy (plain) names.
  // Left as-is for backward compatibility.
  void register_buchar_nodes();

  // New entry point: optionally also register language-prefixed names via LangRegistrar.
  // If 'reg' is non-null, both legacy plain names and "buchar::..." names are registered.
  // If 'reg' is null, behaves like register_buchar_nodes().
  void register_buchar_nodes(::buchar::ast::LangRegistrar* reg);

} // namespace buchar::langs::buchar::ast

#endif // BUCHAR_LANGUAGES_BUCHAR_AST_REGISTRY_HPP
