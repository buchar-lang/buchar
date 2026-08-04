// =============================================
// File: languages\buchar\tools\buchar\commands\run_command.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef BUCLE_LANGS_BUCHAR_TOOLS_RUN_COMMAND_HPP
#define BUCLE_LANGS_BUCHAR_TOOLS_RUN_COMMAND_HPP

#include <memory>

namespace bucle::cli {
class Subcommand;
std::unique_ptr<Subcommand> make_run_command();
} // namespace bucle::cli
#endif // BUCLE_LANGS_BUCHAR_TOOLS_RUN_COMMAND_HPP
