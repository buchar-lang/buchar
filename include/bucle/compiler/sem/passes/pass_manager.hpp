// =============================================
// File: include\bucle\passes\pass_manager.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_PASSES_PASS_MANAGER_HPP
#define BUCLE_PASSES_PASS_MANAGER_HPP

#include <memory>
#include <string>
#include <vector>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/sem/context.hpp>

#include <bucle/compiler/sem/passes/ast_pass.hpp>
#include <bucle/compiler/sem/passes/bir_pass.hpp>


namespace bucle { namespace ast { struct BaseASTNode; } namespace bir { struct Module; } }

namespace bucle::passes {

class PassManager {
public:
  void configureForLanguage(const std::string& lang) {
    lang_ = lang;
    sem_ = {};
    sem_.languageKey = lang;
  }
  void addAST(std::unique_ptr<ASTPass> P) { ast_.push_back(std::move(P)); }
  void addBIR(std::unique_ptr<BIRPass> P) { bir_.push_back(std::move(P)); }

  // Lookup and add by name (resolved by language + registry; stub for now):
  bool addASTByName(const std::string& name);
  bool addBIRByName(const std::string& name);

  bool runOnAST(::bucle::ast::BaseASTNode& root);
  // Allow pipelines to run when only a const AST is available (e.g., dynamic parser API).
  // Internally forwards to the non-const overload.
  bool runOnAST(const ::bucle::ast::BaseASTNode& root);

  bool runOnBIR(::bucle::bir::Module& m);
  const ::bucle::sem::Context& semanticContext() const { return sem_; }
  ::bucle::sem::Context& semanticContext() { return sem_; }
  ::bucle::sem::Context takeSemanticContext();
private:
  std::string lang_;
  std::vector<std::unique_ptr<ASTPass>> ast_;
  std::vector<std::unique_ptr<BIRPass>> bir_;
  ::bucle::sem::Context sem_;
};

} // namespace bucle::passes

#endif // BUCLE_PASSES_PASS_MANAGER_HPP
