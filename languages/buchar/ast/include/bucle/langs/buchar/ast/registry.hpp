// =============================================
// File: languages\buchar\ast\include\bucle\langs\buchar\ast\registry.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_REGISTRY_HPP
#define LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_REGISTRY_HPP

#include <bucle/compiler/frontend/ast/lang_scoped.hpp>

namespace bucle::langs::buchar::ast {
void register_buchar_nodes(::bucle::ast::LangRegistrar* reg);
} // namespace bucle::langs::buchar::ast

#endif // LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_REGISTRY_HPP
