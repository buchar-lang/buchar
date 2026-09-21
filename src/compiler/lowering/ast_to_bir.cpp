// =============================================
// File: src\compiler\lowering\ast_to_bir.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/lowering/ast_to_bir.hpp>
#include <bucle/compiler/bir/module.hpp>
#include <unordered_map>
#include <mutex>
#include <stdexcept>

namespace bucle::lowering {

namespace {
  using MapT = std::unordered_map<std::string, AstToBirFn>;
  MapT& getMap() {
    static MapT* m = new MapT(); // leak-by-design for safe static destruction across DLLs
    return *m;
  }
  std::mutex& getMutex() {
    static std::mutex* mu = new std::mutex();
    return *mu;
  }
}

void registerAstToBirLowerer(std::string_view languageKey, AstToBirFn fn) {
  std::lock_guard<std::mutex> lock(getMutex());
  getMap()[std::string(languageKey)] = fn; // last-one-wins
}

bool hasAstToBirLowerer(std::string_view languageKey) {
  std::lock_guard<std::mutex> lock(getMutex());
  return getMap().count(std::string(languageKey)) != 0;
}

void lowerASTtoBIR(const ::bucle::ast::BaseASTNode& root, ::bucle::bir::Module& out, const ASTLoweringOptions& opt) {
  (void)out; (void)opt;
  AstToBirFn fn = nullptr;
  {
    std::lock_guard<std::mutex> lock(getMutex());
    auto it = getMap().find(opt.languageKey);
    if (it != getMap().end()) fn = it->second;
  }
  if (!fn) {
    throw std::runtime_error("AST -> BIR lowerer not registered for language: " + opt.languageKey);
  }
  fn(root, out, opt);
}

} // namespace bucle::lowering
