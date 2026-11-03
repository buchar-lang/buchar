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

#include <iosfwd>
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
// `title` is the product line of the banner - "Bucle - BUCLE's Unified
// Chassis for Language Engineering" - which the CLI supplies so that core
// names no language. The command states it below the version block, so the
// first line stays product and version alone.
//
// Each CLI also maps a leading `--version` to this command, so the flag and
// the subcommand are one implementation rather than two that can drift.
//
// `scope` says what the block may claim. A compiler states the LLVM it was
// built against and points at a `licence` command about a compiler and the
// programs it builds. A tool that links no LLVM and builds no program -
// `bglab` (DG-BUCLE-LAB-1-D) - states no LLVM line, and its pointer names a
// `licence` command about the tool alone.
enum class VersionScope { Compiler, Tool };

std::unique_ptr<Subcommand> make_version_command(const char* product,
                                                 const char* title,
                                                 VersionScope scope = VersionScope::Compiler);

// Writes the two-line banner: `title`, then the project's copyright line.
// It is printed by `version` and above the usage screen of a bare invocation,
// and nowhere else, so every other command's standard output is only what
// was asked for (CLI/BANNER-1). One implementation, for the reason `version`
// has one: the CLIs of one build cannot state it differently.
void write_banner(std::ostream& os, const char* title);

} // namespace bucle::cli

#endif // BUCLE_CLI_CMD_VERSION_COMMAND_HPP
