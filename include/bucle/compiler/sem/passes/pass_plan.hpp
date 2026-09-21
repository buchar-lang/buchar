// =============================================
// File: include/bucle/compiler/sem/passes/pass_plan.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

// BUCLE pass plans & aliasing (per-language)
//
// A tiny registry that lets each language declare:
//   - a default ordered pass list (AST / BIR)
//   - language-scoped aliases -> concrete pass type names
//
// The compile/parse engines (or a PassManager helper) can:
//   - pull the default plan when CLI didn't specify one
//   - resolve aliases before constructing passes

#ifndef BUCLE_PASSES_PASS_PLAN_HPP
#define BUCLE_PASSES_PASS_PLAN_HPP

#include <string>
#include <string_view>
#include <vector>

namespace bucle::passes {

// ---------- AST: default plans ----------
void registerDefaultAstPassPlan(std::string lang,
                                std::vector<std::string> plan);

std::vector<std::string> getDefaultAstPassPlan(std::string_view lang);

// ---------- AST: aliasing ----------
// Example: registerAstPassAlias("pascalli", "collect-decls", "CollectDeclsAST");
void registerAstPassAlias(std::string lang,
                          std::string alias,
                          std::string concrete);

// Returns `name` unchanged if no alias exists.
std::string resolveAstPassAlias(std::string_view lang,
                                std::string_view name);

// (Optional/future) BIR mirrors – already exposed so languages can use one API.
void registerDefaultBirPassPlan(std::string lang,
                                std::vector<std::string> plan);
std::vector<std::string> getDefaultBirPassPlan(std::string_view lang);
void registerBirPassAlias(std::string lang,
                          std::string alias,
                          std::string concrete);
std::string resolveBirPassAlias(std::string_view lang,
                                std::string_view name);

} // namespace bucle::passes

#endif // BUCLE_PASSES_PASS_PLAN_HPP
