// =============================================
// File: include\bucle\sem\names.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_SEM_NAMES_HPP
#define BUCLE_SEM_NAMES_HPP

#include <string>
#include <string_view>

namespace bucle::sem {

std::string canonicalize_name(std::string_view text, bool case_sensitive);
bool names_equal(std::string_view lhs, std::string_view rhs, bool case_sensitive);

} // namespace bucle::sem

#endif // BUCLE_SEM_NAMES_HPP
