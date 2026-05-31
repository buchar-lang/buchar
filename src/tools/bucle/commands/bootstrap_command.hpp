// =============================================
// File: src\tools\bucle\commands\bootstrap_command.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_CLI_BOOTSTRAP_COMMAND_HPP
#define BUCLE_CLI_BOOTSTRAP_COMMAND_HPP

#include <memory>

namespace bucle::cli {

class Subcommand;

std::unique_ptr<Subcommand> make_bootstrap_command();

} // namespace bucle::cli

#endif // BUCLE_CLI_BOOTSTRAP_COMMAND_HPP
