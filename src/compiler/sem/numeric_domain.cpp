// =============================================
// File: src\sem\numeric_domain.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/sem/numeric_domain.hpp>

namespace bucle::sem {

NumericDomain domainOf(const Type* type) {
  if (!type) return NumericDomain::None;
  switch (type->kind) {
    // The integer family plus the ordinal kinds that lower as integers. Char
    // and Enum are not arithmetic domains in any language here, but they take
    // the integer arm of every operation that accepts them, so classifying them
    // as Integer is what preserves existing behaviour exactly.
    case TypeKind::Integer:
    case TypeKind::Longword:
    case TypeKind::Byte:
    case TypeKind::Shortint:
    case TypeKind::Word:
    case TypeKind::Char:
    case TypeKind::Enum:
      return NumericDomain::Integer;
    case TypeKind::Real:
    // A physical quantity is a dimensioned real: the dimension is checked in
    // semantics and erased before the backend, where the value is a plain f64.
    case TypeKind::PhysicalQuantity:
      return NumericDomain::Real;
    case TypeKind::Complex:
      return NumericDomain::Complex;
    case TypeKind::Subrange:
      return domainOf(type->subrangeBase);
    default:
      return NumericDomain::None;
  }
}

int domainRank(NumericDomain domain) {
  switch (domain) {
    case NumericDomain::None:    return 0;
    case NumericDomain::Integer: return 1;
    case NumericDomain::Real:    return 2;
    case NumericDomain::Complex: return 3;
  }
  return 0;
}

NumericDomain joinDomains(NumericDomain lhs, NumericDomain rhs) {
  if (lhs == NumericDomain::None || rhs == NumericDomain::None)
    return NumericDomain::None;
  return domainRank(lhs) >= domainRank(rhs) ? lhs : rhs;
}

bool domainWidensTo(NumericDomain from, NumericDomain to) {
  if (from == NumericDomain::None || to == NumericDomain::None) return false;
  return domainRank(from) <= domainRank(to);
}

bool isGenericArithmeticDomain(NumericDomain domain) {
  switch (domain) {
    case NumericDomain::Integer:
    case NumericDomain::Real:
      return true;
    case NumericDomain::Complex:
    case NumericDomain::None:
      return false;
  }
  return false;
}

const char* domainCategoryName(NumericDomain domain) {
  switch (domain) {
    case NumericDomain::None:    return "";
    case NumericDomain::Integer: return "integer";
    case NumericDomain::Real:    return "real";
    case NumericDomain::Complex: return "complex";
  }
  return "";
}

} // namespace bucle::sem
