// =============================================
// File: languages\bubas\lowering\include\bucle\langs\bubas\lowering\visitor_api.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUBAS’s Ultrasimple BUCLE Applied Syntax

#ifndef BUCLE_LANGS_BUBAS_LOWERING_VISITOR_API_HPP
#define BUCLE_LANGS_BUBAS_LOWERING_VISITOR_API_HPP

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>

namespace bucle::langs::bubas::lowering {

// Pure-virtual visitor interface for bubas AST nodes.
// Add a typed visit() overload for each AST node type the lowering visitor handles.
struct IBubasVisitor : ::bucle::ast::IAstVisitor {
};

} // namespace bucle::langs::bubas::lowering
#endif // BUCLE_LANGS_BUBAS_LOWERING_VISITOR_API_HPP
