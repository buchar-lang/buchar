// =============================================
// File: include\bucle\sem\symbol.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_SEM_SYMBOL_HPP
#define BUCLE_SEM_SYMBOL_HPP

#include <bucle/compiler/sem/type.hpp>
#include <string>

namespace bucle { namespace ast { class BaseASTNode; } }

namespace bucle::sem {

struct Scope;

enum class SymbolKind {
  Variable,
  Constant,
  Parameter,
  Procedure,
  Function,
  TypeName,
  Label,
  Builtin
};

struct Symbol {
  SymbolKind kind = SymbolKind::Variable;
  std::string name;

  const bucle::ast::BaseASTNode* declNode = nullptr;
  const Type* declaredType = nullptr;
  const Scope* scope = nullptr;

  bool isMutable = false;
  bool isExternal = false;
  bool isForward = false;
  ParamMode paramMode = ParamMode::Value;

  // Set by check_forward_refs pass (BUCHAR-DIM3).
  // -1 = declaration not yet reached in program order.
  // >= 0 = declaration order stamp (set when the pass first visits the decl node).
  int declOrder = -1;
};

} // namespace bucle::sem

#endif // BUCLE_SEM_SYMBOL_HPP
