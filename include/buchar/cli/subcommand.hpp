// include/buchar/cli/subcommand.hpp
#ifndef BUCHAR_CLI_SUBCOMMAND_HPP
#define BUCHAR_CLI_SUBCOMMAND_HPP

#include <string>
#include <vector>

namespace buchar::cli {

struct Subcommand {
  virtual ~Subcommand() = default;
  // return 0 on success; args = argv after the subcommand name
  virtual int run(const std::vector<std::string>& args) = 0;
  virtual const char* name() const = 0;        // e.g. "lex"
  virtual const char* help() const = 0;        // short blurb
};

} // namespace buchar::cli

#endif // BUCHAR_CLI_SUBCOMMAND_HPP