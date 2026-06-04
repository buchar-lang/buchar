// =============================================
// File: include\bucle\sem\type.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_SEM_TYPE_HPP
#define BUCLE_SEM_TYPE_HPP

#include <map>
#include <string>
#include <vector>

namespace bucle::sem {

enum class ParamMode {
  Value,
  Var,
  Const,
  Out
};

enum class TypeKind {
  Error,
  Void,
  Integer,
  Real,
  Boolean,
  String,
  Array,
  Record,
  Pointer,
  Enum,
  Char,
  Byte,
  Shortint,
  Word,
  Longword,
  Subrange,
  Set,
  Procedure,
  Function,
  UserDefined,
  PhysicalQuantity,
  SymbolicExpr,
  // Tuple: ordered product of heterogeneous types. Element types stored in params[].
  Tuple
};

struct Type {
  TypeKind kind = TypeKind::Error;
  std::string name;
  std::vector<const Type*> params;
  // One entry per parameter position (for Proc/Func types).
  // For Function, does NOT include the return-type position (params[0]).
  std::vector<ParamMode> paramModes;
  // Array-specific fields (valid iff kind == TypeKind::Array)
  long long lowBound = 0;
  long long highBound = 0;
  const Type* elementType = nullptr;
  // Record-specific fields (valid iff kind == TypeKind::Record)
  std::vector<std::string> fieldNames;
  std::vector<const Type*> fieldTypes;
  // Pointer-specific field (valid iff kind == TypeKind::Pointer)
  const Type* pointeeType = nullptr;
  // Enum-specific field (valid iff kind == TypeKind::Enum)
  std::vector<std::string> enumValues;
  // Subrange-specific fields (valid iff kind == TypeKind::Subrange)
  const Type* subrangeBase = nullptr;
  long long   subrangeLow  = 0;
  long long   subrangeHigh = 0;
  // Physical dimension exponent vector (valid iff kind == TypeKind::PhysicalQuantity).
  // Maps base-dimension-name → integer exponent; absent entries are zero.
  std::map<std::string, int> dimVec;
};

} // namespace bucle::sem

#endif // BUCLE_SEM_TYPE_HPP
