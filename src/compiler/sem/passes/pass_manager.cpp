// =============================================
// File: src\passes\pass_manager.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

// Keep the header lightweight; include complete types here
#include <bucle/compiler/frontend/ast/ast_kernel.hpp>

#include <bucle/compiler/sem/passes/pass_manager.hpp>
#include <bucle/compiler/sem/passes/ast_pass.hpp>
#include <bucle/compiler/sem/passes/bir_pass.hpp>
#include <bucle/compiler/sem/passes/pass_plan.hpp>
#include <bucle/compiler/sem/passes/registry.hpp>


namespace bucle::passes {

bool PassManager::addASTByName(const std::string& name) {
  // Resolve language-scoped alias → concrete
  auto concrete = resolveAstPassAlias(lang_, name);
  auto p = makeAstPassByName(concrete);
  if (!p) return false;
  ast_.push_back(std::move(p));
  return true;
}

bool PassManager::addBIRByName(const std::string& name) {
  auto concrete = resolveBirPassAlias(lang_, name);
  auto p = makeBirPassByName(concrete);
  if (!p) return false;
  bir_.push_back(std::move(p));
  return true;
}

bool PassManager::runOnAST(::bucle::ast::BaseASTNode& root) {
  // If caller provided nothing, auto-fill from per-language defaults.
  if (ast_.empty()) {
    for (auto& n : getDefaultAstPassPlan(lang_)) {
      (void)addASTByName(n); // ignore missing ones; plan is advisory
    }
  }
  ASTPassContext ctx;
  ctx.sem = &sem_;
  for (auto& p : ast_) {
    if (!p->run(root, ctx)) return false;
  }
  return true;
}

bool PassManager::runOnAST(const ::bucle::ast::BaseASTNode& root) {
  // forward to the non-const overload
  return runOnAST(const_cast<::bucle::ast::BaseASTNode&>(root));
}

bool PassManager::runOnBIR(::bucle::bir::Module& m) {
  if (bir_.empty()) {
    for (auto& n : getDefaultBirPassPlan(lang_)) {
      (void)addBIRByName(n);
    }
  }
  for (auto& p : bir_) {
    if (!p->run(m)) return false;
  }
  return true;
}

::bucle::sem::Context PassManager::takeSemanticContext() {
  return std::move(sem_);
}

} // namespace bucle::passes
