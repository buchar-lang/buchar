// =============================================
// File: src\tools\bulab\commands\check_command.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BULAB_COMMANDS_CHECK_COMMAND_HPP
#define BULAB_COMMANDS_CHECK_COMMAND_HPP

#include <memory>

#include <bucle/cli/subcommand.hpp>

namespace bulab {

// `bulab check <grammar>`: read a grammar and say what it builds and how its
// lexer reads a source.
std::unique_ptr<bucle::cli::Subcommand> make_check_command();

} // namespace bulab

#endif // BULAB_COMMANDS_CHECK_COMMAND_HPP
