// =============================================
// File: src\passes\pass_manager.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

// Keep the header lightweight; include complete types here
#include <bucle/ast/ast_kernel.hpp>

#include <bucle/passes/pass_manager.hpp>
#include <bucle/passes/ast_pass.hpp>
#include <bucle/passes/bir_pass.hpp>
// TODO: wire real registries; for now, resolve nothing and return true if lists empty.

namespace bucle::passes {

bool PassManager::addASTByName(const std::string&) {
  // TODO: real registry
  return true;
}
bool PassManager::addBIRByName(const std::string&) {
  // TODO: real registry
  return true;
}

bool PassManager::runOnAST(::bucle::ast::BaseASTNode& root) {
  for (auto& p : ast_) {
    if (!p->run(root)) return false;
  }
  return true;
}

bool PassManager::runOnAST(const ::bucle::ast::BaseASTNode& root) {
  // forward to the non-const overload
  return runOnAST(const_cast<::bucle::ast::BaseASTNode&>(root));
}

bool PassManager::runOnBIR(::bucle::bir::Module& m) {
  for (auto& p : bir_) {
    if (!p->run(m)) return false;
  }
  return true;
}

} // namespace bucle::passes
