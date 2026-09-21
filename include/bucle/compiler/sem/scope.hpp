// =============================================
// File: include\bucle\sem\scope.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_SEM_SCOPE_HPP
#define BUCLE_SEM_SCOPE_HPP

#include <string>
#include <unordered_map>

namespace bucle { namespace ast { class BaseASTNode; } }

namespace bucle::sem {

struct Symbol;

enum class ScopeKind {
  Global,
  Unit,
  Routine,
  Block,
  Loop,
  Conditional,
  Type,
  Using,
  Rebase,
  Show
};

struct Scope {
  ScopeKind kind = ScopeKind::Block;
  const Scope* parent = nullptr;
  const bucle::ast::BaseASTNode* owner = nullptr;

  std::unordered_map<std::string, const Symbol*> names;
};

} // namespace bucle::sem

#endif // BUCLE_SEM_SCOPE_HPP
