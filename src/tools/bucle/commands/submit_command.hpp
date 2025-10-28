// =============================================
// File: src\tools\bucle\commands\submit_command.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_CLI_SUBMIT_COMMAND_HPP
#define BUCLE_CLI_SUBMIT_COMMAND_HPP

#include <memory>

namespace bucle::cli {

class Subcommand; // forward-declared (provided by your CLI framework)

// Factory used by Registry:
//   reg.add("submit", &make_submit_command);
std::unique_ptr<Subcommand> make_submit_command();

} // namespace bucle::cli

#endif // BUCLE_CLI_SUBMIT_COMMAND_HPP
