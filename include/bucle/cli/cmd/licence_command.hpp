// =============================================
// File: include/bucle/cli/cmd/licence_command.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_CLI_CMD_LICENCE_COMMAND_HPP
#define BUCLE_CLI_CMD_LICENCE_COMMAND_HPP

#include <bucle/cli/subcommand.hpp>

#include <memory>

namespace bucle::cli {

// The `licence` subcommand states what this executable contains, what a
// program it compiles contains, and which notice files discharge which
// obligation (OTHER/LICENCE-5, DG-LICENCE-F).
//
// It lives here rather than under src/tools/bucle/commands/ because it is the
// one command with no language dimension and no per-CLI variation: the fused
// `bucle` CLI and every generated cut CLI register this same factory, so the
// statement cannot come to differ between the binaries that make it. Every
// one of those targets already links bucle_cli_cmd_engines.
std::unique_ptr<Subcommand> make_licence_command();

} // namespace bucle::cli

#endif // BUCLE_CLI_CMD_LICENCE_COMMAND_HPP
