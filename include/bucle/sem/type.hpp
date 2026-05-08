// =============================================
// File: include\bucle\sem\type.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_SEM_TYPE_HPP
#define BUCLE_SEM_TYPE_HPP

#include <string>
#include <vector>

namespace bucle::sem {

enum class TypeKind {
  Error,
  Void,
  Integer,
  Real,
  Boolean,
  String,
  Array,
  Procedure,
  Function,
  UserDefined,
  PhysicalQuantity,
  SymbolicExpr
};

struct Type {
  TypeKind kind = TypeKind::Error;
  std::string name;
  std::vector<const Type*> params;
  // Array-specific fields (valid iff kind == TypeKind::Array)
  long long lowBound = 0;
  long long highBound = 0;
  const Type* elementType = nullptr;
};

} // namespace bucle::sem

#endif // BUCLE_SEM_TYPE_HPP
