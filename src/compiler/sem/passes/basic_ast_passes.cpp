// =============================================
// File: src/compiler/sem/passes/basic_ast_passes.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/sem/passes/basic_ast_passes.hpp>
#include <bucle/compiler/sem/passes/registry.hpp>
#include <bucle/compiler/sem/passes/ast_pass.hpp>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>

#include <string>
#include <memory>

namespace bucle::passes {

namespace {
  // -------- CollectDeclsAST (no-op skeleton) --------
  class CollectDeclsAST final : public ASTPass {
  public:
    const char* name() const override { return "CollectDeclsAST"; }
    bool run(bucle::ast::BaseASTNode& /*root*/, ASTPassContext& /*ctx*/) override {
      // TODO: Stage 2 – build a trivial symbol table / unit scope.
      return true;
    }
  };

  // -------- WireUsesAST (no-op skeleton) --------
  class WireUsesAST final : public ASTPass {
  public:
    const char* name() const override { return "WireUsesAST"; }
    bool run(bucle::ast::BaseASTNode& /*root*/, ASTPassContext& /*ctx*/) override {
      // TODO: Stage 2 – resolve simple Identifier -> Decl links if available.
      return true;
    }
  };
} // namespace

void register_basic_ast_passes() {
  // Idempotent: registry ignores duplicates (we return bool, but we don't care).
  registerAstPassFactory("CollectDeclsAST",
    [](){ return std::make_unique<CollectDeclsAST>(); });
  registerAstPassFactory("WireUsesAST",
    [](){ return std::make_unique<WireUsesAST>(); });
}

} // namespace bucle::passes
