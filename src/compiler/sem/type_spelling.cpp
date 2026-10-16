// =============================================
// File: src\sem\type_spelling.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/sem/type_spelling.hpp>

#include <map>

namespace bucle::sem {
namespace {

// language -> speller.
std::map<std::string, TypeSpellerFn>& speller_registry() {
  static std::map<std::string, TypeSpellerFn> reg;
  return reg;
}

} // namespace

void registerTypeSpeller(const std::string& language, TypeSpellerFn fn) {
  speller_registry()[language] = fn;
}

std::string spellType(const Context& sem, const Type* type) {
  if (!type) return "?";
  const auto& reg = speller_registry();
  const auto it = reg.find(sem.languageKey);
  if (it == reg.end() || !it->second) return type->name;
  return it->second(type);
}

} // namespace bucle::sem
