// =============================================
// File: languages\pascalli\tools\pascalli\cli\args.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef PASCALLI_CLI_ARGS_HPP
#define PASCALLI_CLI_ARGS_HPP

#include <string>
#include <string_view>
#include <vector>

namespace bucle::cli {

// Holds stable storage for argv-style parsing
struct ArgvPack {
  int argc = 0;
  std::vector<char*> argv;           // argv.data() is valid for parse()
  std::vector<std::string> storage;  // owns the strings (lifetime keeper)
};

// Build `argc/argv` from subcommand args, with a synthetic program name.
inline ArgvPack make_argv(std::string_view progname,
                          const std::vector<std::string>& args) {
  ArgvPack p;
  p.storage.reserve(1 + args.size());
  p.storage.emplace_back(progname);               // argv[0]
  for (const auto& s : args) p.storage.push_back(s);

  p.argv.reserve(p.storage.size() + 1);
  for (auto& s : p.storage) p.argv.push_back(const_cast<char*>(s.c_str()));
  p.argv.push_back(nullptr);                      // sentinel (not required, but harmless)
  p.argc = static_cast<int>(p.storage.size());
  return p;
}

} // namespace bucle::cli

#endif // PASCALLI_CLI_ARGS_HPP