// =============================================
// File: languages\bubas\tools\bubas\commands\run_command.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUBAS’s Ultrasimple BUCLE Applied Syntax

#ifndef BUCLE_LANGS_BUBAS_TOOLS_RUN_COMMAND_HPP
#define BUCLE_LANGS_BUBAS_TOOLS_RUN_COMMAND_HPP

#include <memory>

namespace bucle::cli {
class Subcommand;
std::unique_ptr<Subcommand> make_run_command();
} // namespace bucle::cli
#endif // BUCLE_LANGS_BUBAS_TOOLS_RUN_COMMAND_HPP
