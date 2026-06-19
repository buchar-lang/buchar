// =============================================
// File: include\bucle\bir\types.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_BIR_TYPES_HPP
#define BUCLE_BIR_TYPES_HPP

#include <cstdint>
#include <limits>
#include <string>
#include <vector>
#include <memory>

namespace bucle::bir {

enum class TypeKind { Void, I, F, Ptr, Array, Struct, Function };

// Copy behavior of a scalar/leaf BIR type. Aggregate behavior is derived
// recursively from its fields/elements.
enum class CopyKind { Trivial, Managed };

struct Type {
  TypeKind kind;
  unsigned bits = 0; // for I/F
  std::vector<Type*> params; // for Fn or element for Ptr/Array
  std::string name; // optional for Struct
  CopyKind copyKind = CopyKind::Trivial;
  // For simplicity; consider uniqueing in a Context later
};

inline constexpr std::uint32_t kMaxFixedStringCapacity =
    std::numeric_limits<std::uint32_t>::max() - 1U;

bool isAggregate(const Type* type);
bool isAddressOnly(const Type* type);
bool isTriviallyCopyable(const Type* type);
bool needsDrop(const Type* type);

} // namespace bir

#endif // BUCLE_BIR_TYPES_HPP
