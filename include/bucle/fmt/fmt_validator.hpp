// =============================================
// File: include/bucle/fmt/fmt_validator.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_FMT_VALIDATOR_HPP
#define BUCLE_FMT_VALIDATOR_HPP

#include <string>
#include <vector>
#include <bucle/fmt/fmt_package.hpp>

namespace bucle::fmt {

// Validate a FmtPackage for structural correctness.
// Checks: non-empty language/namespace/outRoot; at least one hook; all opcodes recognised;
// required args present for each opcode.
// Returns false and fills *err on the first violation found.
bool validateFmtPackage(const FmtPackage& pkg, std::string* err = nullptr);

// Check that every AST node type the language declares has a print hook.
// A node without one prints nothing, so formatting would silently delete it.
// Returns false and lists every uncovered node type in *err.
bool validateFmtCoverage(const FmtPackage& pkg,
                         const std::vector<std::string>& astNodeTypes,
                         std::string* err = nullptr);

} // namespace bucle::fmt

#endif // BUCLE_FMT_VALIDATOR_HPP
