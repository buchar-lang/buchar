// =============================================
// File: languages\pascalli\sem\include\bucle\langs\pascalli\sem\module_resolution_pass.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef LANGUAGES_PASCALLI_SEM_INCLUDE_BUCLE_LANGS_PASCALLI_SEM_MODULE_RESOLUTION_PASS_HPP
#define LANGUAGES_PASCALLI_SEM_INCLUDE_BUCLE_LANGS_PASCALLI_SEM_MODULE_RESOLUTION_PASS_HPP

#include <bucle/compiler/sem/passes/ast_pass.hpp>

namespace bucle::langs::pascalli::sem {

class ModuleResolutionPass final : public ::bucle::passes::ASTPass {
public:
  const char* name() const override { return "PascalliModuleResolutionAST"; }
  bool run(::bucle::ast::BaseASTNode& root,
           ::bucle::passes::ASTPassContext& ctx) override;

  static void registerFactory();
};

} // namespace bucle::langs::pascalli::sem

#endif // LANGUAGES_PASCALLI_SEM_INCLUDE_BUCLE_LANGS_PASCALLI_SEM_MODULE_RESOLUTION_PASS_HPP
