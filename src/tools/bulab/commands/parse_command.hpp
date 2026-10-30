// =============================================
// File: src\tools\bulab\commands\parse_command.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BULAB_COMMANDS_PARSE_COMMAND_HPP
#define BULAB_COMMANDS_PARSE_COMMAND_HPP

#include <memory>

#include <bucle/cli/subcommand.hpp>

namespace bulab {

// `bulab parse <grammar> <source>...`: check each source against the grammar
// and, when the grammar builds nodes, show the tree.
std::unique_ptr<bucle::cli::Subcommand> make_parse_command();

} // namespace bulab

#endif // BULAB_COMMANDS_PARSE_COMMAND_HPP
