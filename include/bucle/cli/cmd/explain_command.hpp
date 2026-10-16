// =============================================
// File: include/bucle/cli/cmd/explain_command.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_CLI_CMD_EXPLAIN_COMMAND_HPP
#define BUCLE_CLI_CMD_EXPLAIN_COMMAND_HPP

#include <bucle/cli/subcommand.hpp>

#include <memory>

namespace bucle::cli {

// The `explain` subcommand prints the page a diagnostic code names, as the
// installation carries it (DOCS/WEB-13, DG-WEB-13-A): a message says
// `error[B0023]:`, and `<binary> explain B0023` answers offline, as
// `rustc --explain` does.
//
// It reads `docs/markdown/languages/<language>/errors/<code>.md` beside the
// running executable - the canonical Markdown the image ships verbatim - so
// it prints exactly the page the documentation shows, with no second copy
// embedded in the binary. The language passes its key; the command knows no
// code, no prefix and no page (LA1). A cut CLI registers it when its
// manifest's `tools.explain` asks for it, which a language does once it has
// a diagnostic registry with pages.
std::unique_ptr<Subcommand> make_explain_command(const char* binaryName,
                                                 const char* language);

} // namespace bucle::cli

#endif // BUCLE_CLI_CMD_EXPLAIN_COMMAND_HPP
