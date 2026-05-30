// =============================================
// File: languages\buchar\ast\include\bucle\langs\buchar\ast\registry.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_REGISTRY_HPP
#define LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_REGISTRY_HPP

#include <bucle/compiler/frontend/ast/lang_scoped.hpp>

namespace bucle::langs::buchar::ast {
void register_buchar_nodes(::bucle::ast::LangRegistrar* reg);
} // namespace bucle::langs::buchar::ast

#endif // LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_REGISTRY_HPP
