// =============================================
// File: languages\pascalli\tools\pascalli\commands\lex_command.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef PASCALLI_CLI_LEX_COMMAND_HPP
#define PASCALLI_CLI_LEX_COMMAND_HPP

#include <bucle/cli/subcommand.hpp>
#include <memory>

namespace bucle::cli {
std::unique_ptr<Subcommand> make_lex_command(); // factory
} // namespace bucle::cli

#endif // PASCALLI_CLI_LEX_COMMAND_HPP