// =============================================
// File: languages\buchar\tools\buchar\commands\run_command.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef BUCLE_LANGS_BUCHAR_TOOLS_RUN_COMMAND_HPP
#define BUCLE_LANGS_BUCHAR_TOOLS_RUN_COMMAND_HPP

#include <memory>

namespace bucle::cli {
class Subcommand;
std::unique_ptr<Subcommand> make_run_command();
} // namespace bucle::cli
#endif // BUCLE_LANGS_BUCHAR_TOOLS_RUN_COMMAND_HPP
