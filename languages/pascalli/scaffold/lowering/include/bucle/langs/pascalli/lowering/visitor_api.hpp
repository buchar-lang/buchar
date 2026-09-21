// =============================================
// File: languages\pascalli\lowering\include\bucle\langs\pascalli\lowering\visitor_api.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef BUCLE_LANGS_PASCALLI_LOWERING_VISITOR_API_HPP
#define BUCLE_LANGS_PASCALLI_LOWERING_VISITOR_API_HPP

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>

namespace bucle::langs::pascalli::lowering {

// Pure-virtual visitor interface for pascalli AST nodes.
// Add a typed visit() overload for each AST node type the lowering visitor handles.
struct IPascalliVisitor : ::bucle::ast::IAstVisitor {
};

} // namespace bucle::langs::pascalli::lowering
#endif // BUCLE_LANGS_PASCALLI_LOWERING_VISITOR_API_HPP
