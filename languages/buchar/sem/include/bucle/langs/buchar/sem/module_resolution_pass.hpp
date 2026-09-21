// =============================================
// File: languages\buchar\sem\include\bucle\langs\buchar\sem\module_resolution_pass.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SEM_MODULE_RESOLUTION_PASS_HPP
#define LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SEM_MODULE_RESOLUTION_PASS_HPP

#include <bucle/compiler/sem/passes/ast_pass.hpp>

namespace bucle::langs::buchar::sem {

class ModuleResolutionPass final : public ::bucle::passes::ASTPass {
public:
  const char* name() const override { return "BucharModuleResolutionAST"; }
  bool run(::bucle::ast::BaseASTNode& root,
           ::bucle::passes::ASTPassContext& ctx) override;

  static void registerFactory();
};

} // namespace bucle::langs::buchar::sem

#endif // LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SEM_MODULE_RESOLUTION_PASS_HPP
