// =============================================
// File: languages\bubas\sem\include\bucle\langs\bubas\sem\semantic_filter_pass.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUBAS's Ultrasimple BUCLE Applied Syntax

#ifndef BUCLE_LANGS_BUBAS_SEM_SEMANTIC_FILTER_PASS_HPP
#define BUCLE_LANGS_BUBAS_SEM_SEMANTIC_FILTER_PASS_HPP

#include <bucle/compiler/sem/passes/ast_pass.hpp>

namespace bucle::langs::bubas::sem {

class BubasSemanticFilterPass final : public ::bucle::passes::ASTPass {
public:
  const char* name() const override { return "bubas_semantic_filter"; }
  bool run(::bucle::ast::BaseASTNode& root,
           ::bucle::passes::ASTPassContext& ctx) override;

  static void registerFactory();
};

} // namespace bucle::langs::bubas::sem

#endif // BUCLE_LANGS_BUBAS_SEM_SEMANTIC_FILTER_PASS_HPP
