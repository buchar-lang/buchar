// =============================================
// File: src\tools\bucle\commands\bootstrap_command.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_CLI_BOOTSTRAP_COMMAND_HPP
#define BUCLE_CLI_BOOTSTRAP_COMMAND_HPP

#include <memory>

namespace bucle::cli {

class Subcommand;

std::unique_ptr<Subcommand> make_bootstrap_command();

} // namespace bucle::cli

#endif // BUCLE_CLI_BOOTSTRAP_COMMAND_HPP
