// =============================================
// File: include\bucle\bir\value.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_BIR_VALUE_HPP
#define BUCLE_BIR_VALUE_HPP

#include <cstdint>

namespace bucle::bir {

using ValueId = uint32_t;

constexpr ValueId kNoValue = 0;

}

#endif // BUCLE_BIR_VALUE_HPP
