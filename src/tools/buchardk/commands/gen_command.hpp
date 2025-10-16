// =============================================
// File: src\tools\buchardk\commands\gen_command.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_CLI_GEN_COMMAND_HPP
#define BUCHAR_CLI_GEN_COMMAND_HPP

#include "buchar/cli/subcommand.hpp"
#include <memory>

namespace buchar::cli {

class Command; // forward-declared; provided by your CLI framework

// Factory used by Registry:
//   reg.add("gen", &make_gen_command);
std::unique_ptr<Subcommand> make_gen_command();

} // namespace buchar::cli

#endif // BUCHAR_CLI_GEN_COMMAND_HPP
