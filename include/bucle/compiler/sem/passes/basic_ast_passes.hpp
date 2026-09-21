// =============================================
// File: include/bucle/compiler/sem/passes/basic_ast_passes.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

// A couple of minimal AST passes and a helper to register them.

#ifndef BUCLE_PASSES_BASIC_AST_PASSES_HPP
#define BUCLE_PASSES_BASIC_AST_PASSES_HPP

namespace bucle::passes {

// Registers factories for:
///   "CollectDeclsAST"
///   "WireUsesAST"
void register_basic_ast_passes();

} // namespace bucle::passes

#endif // BUCLE_PASSES_BASIC_AST_PASSES_HPP
