// =============================================
// File: include\bucle\cli\subcommand.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_CLI_SUBCOMMAND_HPP
#define BUCLE_CLI_SUBCOMMAND_HPP

#include <string>
#include <vector>

namespace bucle::cli {

struct Subcommand {
  virtual ~Subcommand() = default;
  // return 0 on success; args = argv after the subcommand name
  virtual int run(const std::vector<std::string>& args) = 0;
  virtual const char* name() const = 0;        // e.g. "lex"
  virtual const char* help() const = 0;        // short blurb
};

} // namespace bucle::cli

#endif // BUCLE_CLI_SUBCOMMAND_HPP