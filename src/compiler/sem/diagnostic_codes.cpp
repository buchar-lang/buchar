// =============================================
// File: src\sem\diagnostic_codes.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/sem/diagnostic_codes.hpp>

#include <map>
#include <utility>

namespace bucle::sem {
namespace {

// (language, key) -> code.
std::map<std::pair<std::string, std::string>, std::string>& key_code_registry() {
  static std::map<std::pair<std::string, std::string>, std::string> reg;
  return reg;
}

} // namespace

void registerDiagnosticKeyCode(const std::string& language,
                               const std::string& key,
                               const std::string& code) {
  key_code_registry()[{language, key}] = code;
}

std::string diagnosticCode(const std::string& language, const SemDiagnostic& d) {
  if (!d.code.empty() || d.key.empty()) return d.code;
  const auto& reg = key_code_registry();
  const auto it = reg.find({language, d.key});
  return it == reg.end() ? std::string() : it->second;
}

} // namespace bucle::sem
