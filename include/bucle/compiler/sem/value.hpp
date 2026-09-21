// =============================================
// File: include\bucle\sem\value.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_SEM_VALUE_HPP
#define BUCLE_SEM_VALUE_HPP

#include <string>

namespace bucle::sem {

enum class ValueCategory {
  Invalid,
  RValue,
  LValue
};

struct ConstValue {
  enum class Kind {
    None,
    Int,
    Real,
    Bool,
    String
  } kind = Kind::None;

  long long intValue = 0;
  double realValue = 0.0;
  bool boolValue = false;
  std::string stringValue;
};

} // namespace bucle::sem

#endif // BUCLE_SEM_VALUE_HPP
