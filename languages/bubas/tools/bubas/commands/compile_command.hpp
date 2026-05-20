// =============================================
// File: languages\bubas\tools\bubas\commands\compile_command.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUBAS’s Ultrasimple BUCLE Applied Syntax

#ifndef BUCLE_LANGS_BUBAS_TOOLS_COMPILE_COMMAND_HPP
#define BUCLE_LANGS_BUBAS_TOOLS_COMPILE_COMMAND_HPP

#include <bucle/cli/subcommand.hpp>
#include <memory>

namespace bucle::cli {

std::unique_ptr<Subcommand> make_compile_command();

} // namespace bucle::cli
#endif // BUCLE_LANGS_BUBAS_TOOLS_COMPILE_COMMAND_HPP
