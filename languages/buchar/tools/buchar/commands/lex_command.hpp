// =============================================
// File: languages\buchar\tools\buchar\commands\lex_command.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_CLI_LEX_COMMAND_HPP
#define BUCHAR_CLI_LEX_COMMAND_HPP

#include <bucle/cli/subcommand.hpp>
#include <memory>

namespace bucle::cli {
std::unique_ptr<Subcommand> make_lex_command(); // factory
} // namespace bucle::cli

#endif // BUCHAR_CLI_LEX_COMMAND_HPP