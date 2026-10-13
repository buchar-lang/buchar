// =============================================
// File: src\sem\context.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/sem/context.hpp>

namespace bucle::sem {
// The initial semantic context is header-driven on purpose.

const DimNameEntry* Context::findDimension(
    const std::string& name, const std::map<std::string, Rational>& vec) const {
  for (const auto& systemNames : dimNamespaces) {
    const auto& names = systemNames.second.names;
    auto it = names.find(name);
    if (it == names.end()) continue;
    if (it->second.canonicalUnit.empty() || it->second.vec != vec) continue;
    return &it->second;
  }
  return nullptr;
}

} // namespace bucle::sem
