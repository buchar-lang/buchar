// =============================================
// File: languages\bubas\ast\include\bucle\langs\bubas\ast\registry.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUBAS's Ultrasimple BUCLE Applied Syntax

#ifndef LANGUAGES_BUBAS_AST_INCLUDE_BUCLE_LANGS_BUBAS_AST_REGISTRY_HPP
#define LANGUAGES_BUBAS_AST_INCLUDE_BUCLE_LANGS_BUBAS_AST_REGISTRY_HPP

#include <bucle/compiler/frontend/ast/lang_scoped.hpp>

namespace bucle::langs::bubas::ast {
void register_bubas_nodes(::bucle::ast::LangRegistrar* reg);
} // namespace bucle::langs::bubas::ast

#endif // LANGUAGES_BUBAS_AST_INCLUDE_BUCLE_LANGS_BUBAS_AST_REGISTRY_HPP
