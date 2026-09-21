// =============================================
// File: src\sem\names.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/sem/names.hpp>

#include <cctype>

namespace bucle::sem {

std::string canonicalize_name(std::string_view text, bool case_sensitive) {
  std::string out(text);
  if (case_sensitive) return out;

  for (char& ch : out) {
    unsigned char uch = static_cast<unsigned char>(ch);
    ch = static_cast<char>(std::tolower(uch));
  }
  return out;
}

bool names_equal(std::string_view lhs, std::string_view rhs, bool case_sensitive) {
  return canonicalize_name(lhs, case_sensitive) == canonicalize_name(rhs, case_sensitive);
}

} // namespace bucle::sem
