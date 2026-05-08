// =============================================
// File: include\bucle\bir\types.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_BIR_TYPES_HPP
#define BUCLE_BIR_TYPES_HPP

#include <cstdint>
#include <string>
#include <vector>
#include <memory>

namespace bucle::bir {

enum class TypeKind { Void, I, F, Ptr, Array, Struct, Function };

struct Type {
  TypeKind kind;
  unsigned bits = 0; // for I/F
  std::vector<Type*> params; // for Fn or element for Ptr/Array
  std::string name; // optional for Struct
  // For simplicity; consider uniqueing in a Context later
};

} // namespace bir

#endif // BUCLE_BIR_TYPES_HPP
