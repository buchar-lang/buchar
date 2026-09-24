// =============================================
// File: include/bucle/cli/cmd/version_command.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_CLI_CMD_VERSION_COMMAND_HPP
#define BUCLE_CLI_CMD_VERSION_COMMAND_HPP

#include <bucle/cli/subcommand.hpp>

#include <memory>

namespace bucle::cli {

// The `version` subcommand states which build of the compiler is running
// (BUCLE/REPRO-1). It lives here for the reason `licence` does: it has no
// language dimension, so the fused `bucle` CLI and every cut CLI register this
// same factory and cannot come to answer differently.
//
// `product` is the name of the executable registering it - "bucle", "buchar",
// and so on. It is passed rather than derived from the running module path
// because it is a compile-time fact of the binary: a copy renamed by a user is
// still the same build, and should still say so.
//
// Each CLI also maps a leading `--version` to this command, so the flag and
// the subcommand are one implementation rather than two that can drift.
std::unique_ptr<Subcommand> make_version_command(const char* product);

} // namespace bucle::cli

#endif // BUCLE_CLI_CMD_VERSION_COMMAND_HPP
