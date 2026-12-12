// =============================================
// File: include/bucle/cli/cmd/examples_command.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_CLI_CMD_EXAMPLES_COMMAND_HPP
#define BUCLE_CLI_CMD_EXAMPLES_COMMAND_HPP

#include <bucle/cli/subcommand.hpp>

#include <memory>

namespace bucle::cli {

// The `examples` subcommand copies the example bundles an installation
// carries into a writable folder (BUCHAR/INSTALL-6, DG-INSTALL-6-A).
//
// It reads `examples/<language>/<area>/<bundle>/` beside the running
// executable, so it serves the installer, the zip archive and a custom
// install directory alike, and the reader never needs to know where any of
// them put the files. The language passes its key, and the command knows no
// bundle, no file and no language (LA1). A cut CLI registers it when its
// manifest's `tools.examples` asks for it and passes its own key. The fused
// `bucle` CLI registers it with a null language and takes `--language`.
std::unique_ptr<Subcommand> make_examples_command(const char* binaryName,
                                                  const char* language);

} // namespace bucle::cli

#endif // BUCLE_CLI_CMD_EXAMPLES_COMMAND_HPP
