// =============================================
// File: include\bucle\passes\ast_pass.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_PASSES_AST_PASS_HPP
#define BUCLE_PASSES_AST_PASS_HPP

#include <string>

namespace bucle { namespace ast { struct BaseASTNode; } }
namespace bucle::sem { struct Context; }

namespace bucle::passes {

struct ASTPassContext {
  bucle::sem::Context* sem = nullptr;
};

struct ASTPass {
  virtual ~ASTPass() = default;
  virtual const char* name() const = 0;
  virtual bool run(bucle::ast::BaseASTNode& root, ASTPassContext& ctx) = 0; // return false on failure
};
} // namespace

#endif // BUCLE_PASSES_AST_PASS_HPP
