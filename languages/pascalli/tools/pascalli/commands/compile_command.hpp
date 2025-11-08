// =============================================
// File: src\tools\bucle\commands\compile_command.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef PASCALLI_CLI_COMPILE_COMMAND_HPP
#define PASCALLI_CLI_COMPILE_COMMAND_HPP

#include <memory>
#include <bucle/cli/subcommand.hpp>

namespace bucle::cli {

std::unique_ptr<Subcommand> make_compile_command();

} // namespace bucle::cli

#endif // PASCALLI_CLI_COMPILE_COMMAND_HPP
