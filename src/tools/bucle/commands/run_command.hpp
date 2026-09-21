// =============================================
// File: src\tools\bucle\commands\run_command.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_TOOLS_BUCLE_COMMANDS_RUN_COMMAND_HPP
#define BUCLE_TOOLS_BUCLE_COMMANDS_RUN_COMMAND_HPP

#include <memory>

namespace bucle::cli {
class Subcommand;
std::unique_ptr<Subcommand> make_run_command();
} // namespace bucle::cli

#endif // BUCLE_TOOLS_BUCLE_COMMANDS_RUN_COMMAND_HPP
