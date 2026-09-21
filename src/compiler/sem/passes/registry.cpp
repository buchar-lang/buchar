// =============================================
// File: src\passes\registry.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/sem/passes/registry.hpp>
#include <mutex>
#include <string>
#include <string_view>
#include <unordered_map>

namespace bucle::passes {
namespace {
  struct Tables {
    std::unordered_map<std::string, AstPassFactory> ast;
    std::unordered_map<std::string, BirPassFactory> bir;
    std::mutex mu;
  };
  Tables& T() { static Tables t; return t; }

  static std::string key(std::string_view s){ return std::string(s); }
} // namespace

bool registerAstPassFactory(std::string name, AstPassFactory f) {
  std::lock_guard<std::mutex> lk(T().mu);
  return T().ast.emplace(std::move(name), std::move(f)).second;
}

std::unique_ptr<ASTPass> makeAstPassByName(std::string_view name) {
  std::lock_guard<std::mutex> lk(T().mu);
  auto it = T().ast.find(key(name));
  if (it == T().ast.end()) return {};
  return (it->second)();
}

bool registerBirPassFactory(std::string name, BirPassFactory f) {
  std::lock_guard<std::mutex> lk(T().mu);
  return T().bir.emplace(std::move(name), std::move(f)).second;
}

std::unique_ptr<BIRPass> makeBirPassByName(std::string_view name) {
  std::lock_guard<std::mutex> lk(T().mu);
  auto it = T().bir.find(key(name));
  if (it == T().bir.end()) return {};
  return (it->second)();
}

} // namespace bucle::passes
