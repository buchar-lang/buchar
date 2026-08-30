// =============================================
// File: src\compiler\bir\types.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/bir/types.hpp>

#include <algorithm>

namespace bucle::bir {

bool isAggregate(const Type* type) {
  return type && (type->kind == TypeKind::Array || type->kind == TypeKind::Struct);
}

bool isAddressOnly(const Type* type) {
  if (!type) return false;
  if (type->kind == TypeKind::Array) return true;
  if (type->kind != TypeKind::Struct) return false;
  if (type->copyKind == CopyKind::Managed) return true;

  return std::any_of(type->params.begin(), type->params.end(),
                     [](const Type* field) { return isAddressOnly(field); });
}

bool isTriviallyCopyable(const Type* type) {
  if (!type || type->copyKind == CopyKind::Managed) return false;

  if (type->kind == TypeKind::Array) {
    return type->params.size() == 1 && isTriviallyCopyable(type->params.front());
  }

  if (type->kind == TypeKind::Struct) {
    return std::all_of(type->params.begin(), type->params.end(),
                       [](const Type* field) { return isTriviallyCopyable(field); });
  }

  return type->kind != TypeKind::Void && type->kind != TypeKind::Function;
}

bool needsDrop(const Type* type) {
  if (!type) return false;
  if (type->copyKind == CopyKind::Managed) return true;

  if (type->kind == TypeKind::Array) {
    return type->params.size() == 1 && needsDrop(type->params.front());
  }

  if (type->kind == TypeKind::Struct) {
    return std::any_of(type->params.begin(), type->params.end(),
                       [](const Type* field) { return needsDrop(field); });
  }

  return false;
}

} // namespace bucle::bir
