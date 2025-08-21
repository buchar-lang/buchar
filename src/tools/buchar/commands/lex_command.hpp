// src/tools/buchar/commands/lex_command.hpp
#ifndef BUCHAR_COMMANDS_LEX_COMMAND_HPP
#define BUCHAR_COMMANDS_LEX_COMMAND_HPP

#include "buchar/cli/subcommand.hpp"
#include <memory>

namespace buchar::cli {
std::unique_ptr<Subcommand> make_lex_command(); // factory
} // namespace buchar::cli

#endif // BUCHAR_COMMANDS_LEX_COMMAND_HPP