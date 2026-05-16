// =============================================
// File: include\bucle\sem\symbol.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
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
};

} // namespace bucle::sem

#endif // BUCLE_SEM_SYMBOL_HPP
