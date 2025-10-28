// =============================================
// File: src\tools\bucle\commands\parse_command.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_CLI_PARSE_COMMAND_HPP
#define BUCLE_CLI_PARSE_COMMAND_HPP

#include <bucle/cli/subcommand.hpp>
#include <memory>

namespace bucle::cli {

class Subcommand; // forward-declared (provided by your CLI framework)

// Factory used by Registry:
//   reg.add("parse", &make_parse_command);
std::unique_ptr<Subcommand> make_parse_command();

} // namespace bucle::cli

#endif // BUCLE_CLI_PARSE_COMMAND_HPP