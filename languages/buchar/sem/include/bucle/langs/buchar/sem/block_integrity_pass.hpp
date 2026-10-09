// =============================================
// File: languages\buchar\sem\include\bucle\langs\buchar\sem\block_integrity_pass.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SEM_BLOCK_INTEGRITY_PASS_HPP
#define LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SEM_BLOCK_INTEGRITY_PASS_HPP

#include <bucle/compiler/sem/passes/ast_pass.hpp>

namespace bucle::langs::buchar::sem {

// Validates that all dot-terminated block constructs in the AST have their
// body/rule child set. A missing closing '.' causes BGSYN error recovery to
// leave the body child null, producing confusing downstream semantic errors
// (e.g. "unknown dimensional system") instead of a clear parse diagnostic.
// This pass fires as the first bridge pass so the pipeline aborts before any
// hook sees the broken AST.
//
// It also refuses a `def` that is not at the top level (BUCHAR/2-2): the
// grammar accepts one in any statement list so that the refusal can name the
// block it is in, and no later pass ever sees a nested `def`.
class BlockIntegrityPass final : public ::bucle::passes::ASTPass {
public:
  const char* name() const override { return "BucharBlockIntegrityAST"; }
  bool run(::bucle::ast::BaseASTNode& root,
           ::bucle::passes::ASTPassContext& ctx) override;

  static void registerFactory();
};

} // namespace bucle::langs::buchar::sem

#endif // LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SEM_BLOCK_INTEGRITY_PASS_HPP
