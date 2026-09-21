// =============================================
// File: include\bucle\gen\generated_output.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_GEN_GENERATED_OUTPUT_HPP
#define BUCLE_GEN_GENERATED_OUTPUT_HPP

#include <optional>
#include <string>

namespace bucle::gen {

struct GeneratedOutputRecord {
  std::string artifact;
  std::string source;
  std::string destination;
  std::optional<std::string> sha256;
};

} // namespace bucle::gen

#endif // BUCLE_GEN_GENERATED_OUTPUT_HPP
