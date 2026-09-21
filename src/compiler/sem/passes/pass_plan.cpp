// =============================================
// File: src/compiler/sem/passes/pass_plan.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

// Implementation of per-language pass plans & aliasing

#include <bucle/compiler/sem/passes/pass_plan.hpp>

#include <mutex>
#include <string>
#include <string_view>
#include <unordered_map>
#include <vector>

namespace bucle::passes {
namespace {
  struct Plans {
    // default ordered pass lists
    std::unordered_map<std::string, std::vector<std::string>> ast_defaults;
    std::unordered_map<std::string, std::vector<std::string>> bir_defaults;
    // alias tables: alias -> concrete
    std::unordered_map<std::string, std::unordered_map<std::string, std::string>> ast_aliases;
    std::unordered_map<std::string, std::unordered_map<std::string, std::string>> bir_aliases;
    std::mutex mu;
  };

  Plans& S() {
    static Plans s;
    return s;
  }

  static std::string to_key(std::string_view sv) {
    return std::string(sv);
  }
} // namespace

// ---------- AST defaults ----------
void registerDefaultAstPassPlan(std::string lang,
                                std::vector<std::string> plan) {
  std::lock_guard<std::mutex> lk(S().mu);
  S().ast_defaults[std::move(lang)] = std::move(plan);
}

std::vector<std::string> getDefaultAstPassPlan(std::string_view lang) {
  std::lock_guard<std::mutex> lk(S().mu);
  auto it = S().ast_defaults.find(to_key(lang));
  if (it == S().ast_defaults.end()) return {};
  return it->second; // copy; small vectors expected
}

// ---------- AST aliases ----------
void registerAstPassAlias(std::string lang,
                          std::string alias,
                          std::string concrete) {
  std::lock_guard<std::mutex> lk(S().mu);
  S().ast_aliases[std::move(lang)][std::move(alias)] = std::move(concrete);
}

std::string resolveAstPassAlias(std::string_view lang,
                                std::string_view name) {
  std::lock_guard<std::mutex> lk(S().mu);
  auto lit = S().ast_aliases.find(to_key(lang));
  if (lit == S().ast_aliases.end()) return std::string(name);
  auto nit = lit->second.find(to_key(name));
  if (nit == lit->second.end()) return std::string(name);
  return nit->second;
}

// ---------- BIR defaults ----------
void registerDefaultBirPassPlan(std::string lang,
                                std::vector<std::string> plan) {
  std::lock_guard<std::mutex> lk(S().mu);
  S().bir_defaults[std::move(lang)] = std::move(plan);
}

std::vector<std::string> getDefaultBirPassPlan(std::string_view lang) {
  std::lock_guard<std::mutex> lk(S().mu);
  auto it = S().bir_defaults.find(to_key(lang));
  if (it == S().bir_defaults.end()) return {};
  return it->second;
}

// ---------- BIR aliases ----------
void registerBirPassAlias(std::string lang,
                          std::string alias,
                          std::string concrete) {
  std::lock_guard<std::mutex> lk(S().mu);
  S().bir_aliases[std::move(lang)][std::move(alias)] = std::move(concrete);
}

std::string resolveBirPassAlias(std::string_view lang,
                                std::string_view name) {
  std::lock_guard<std::mutex> lk(S().mu);
  auto lit = S().bir_aliases.find(to_key(lang));
  if (lit == S().bir_aliases.end()) return std::string(name);
  auto nit = lit->second.find(to_key(name));
  if (nit == lit->second.end()) return std::string(name);
  return nit->second;
}

} // namespace bucle::passes
