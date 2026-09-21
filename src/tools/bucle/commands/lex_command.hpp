// =============================================
// File: src\tools\bucle\commands\lex_command.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_CLI_LEX_COMMAND_HPP
#define BUCLE_CLI_LEX_COMMAND_HPP

#include <bucle/cli/subcommand.hpp>
#include <memory>

namespace bucle::cli {
std::unique_ptr<Subcommand> make_lex_command(); // factory
} // namespace bucle::cli

#endif // BUCLE_CLI_LEX_COMMAND_HPP