// =============================================
// File: languages\pascalli\tools\pascalli\commands\fmt_command.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef BUCLE_LANGS_PASCALLI_TOOLS_FMT_COMMAND_HPP
#define BUCLE_LANGS_PASCALLI_TOOLS_FMT_COMMAND_HPP

#include <bucle/cli/subcommand.hpp>
#include <memory>

namespace bucle::cli {

std::unique_ptr<Subcommand> make_fmt_command();

} // namespace bucle::cli
#endif // BUCLE_LANGS_PASCALLI_TOOLS_FMT_COMMAND_HPP
