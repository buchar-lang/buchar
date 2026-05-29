// =============================================
// File: include/bucle/fmt/fmt_validator.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_FMT_VALIDATOR_HPP
#define BUCLE_FMT_VALIDATOR_HPP

#include <string>
#include <bucle/fmt/fmt_package.hpp>

namespace bucle::fmt {

// Validate a FmtPackage for structural correctness.
// Checks: non-empty language/namespace/outRoot; at least one hook; all opcodes recognised;
// required args present for each opcode.
// Returns false and fills *err on the first violation found.
bool validateFmtPackage(const FmtPackage& pkg, std::string* err = nullptr);

} // namespace bucle::fmt

#endif // BUCLE_FMT_VALIDATOR_HPP
