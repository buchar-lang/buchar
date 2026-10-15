// =============================================
// File: languages\pascalli\ast\include\bucle\langs\pascalli\ast\registry.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef LANGUAGES_PASCALLI_AST_INCLUDE_BUCLE_LANGS_PASCALLI_AST_REGISTRY_HPP
#define LANGUAGES_PASCALLI_AST_INCLUDE_BUCLE_LANGS_PASCALLI_AST_REGISTRY_HPP

#include <bucle/compiler/frontend/ast/lang_scoped.hpp>

namespace bucle::langs::pascalli::ast {
void register_pascalli_nodes(::bucle::ast::LangRegistrar* reg);
} // namespace bucle::langs::pascalli::ast

#endif // LANGUAGES_PASCALLI_AST_INCLUDE_BUCLE_LANGS_PASCALLI_AST_REGISTRY_HPP
