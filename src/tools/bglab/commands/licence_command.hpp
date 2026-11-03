// =============================================
// File: src\tools\bglab\commands\licence_command.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BGLAB_COMMANDS_LICENCE_COMMAND_HPP
#define BGLAB_COMMANDS_LICENCE_COMMAND_HPP

#include <memory>

#include <bucle/cli/subcommand.hpp>

namespace bglab {

// `bglab licence`: what a redistributed bglab contains and which notice files
// ship beside it (DG-BUCLE-LAB-1-D). It is not the compilers' `licence`: bglab
// links no LLVM or LLD and builds no program, so both of that command's
// statements about them would be untrue here.
std::unique_ptr<bucle::cli::Subcommand> make_licence_command();

} // namespace bglab

#endif // BGLAB_COMMANDS_LICENCE_COMMAND_HPP
