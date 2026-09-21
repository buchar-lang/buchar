// =============================================
// File: languages\pascalli\tools\pascalli\cli\args.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef BUCLE_LANGS_PASCALLI_TOOLS_ARGS_HPP
#define BUCLE_LANGS_PASCALLI_TOOLS_ARGS_HPP

#include <string>
#include <string_view>
#include <vector>

namespace bucle::cli {

// Holds stable storage for argv-style parsing by cxxopts subcommands.
struct ArgvPack {
  int argc = 0;
  std::vector<char*> argv;          // argv.data() is valid for parse()
  std::vector<std::string> storage; // owns the strings (lifetime keeper)
};

// Build argc/argv from subcommand args, with a synthetic program name.
inline ArgvPack make_argv(std::string_view progname,
                          const std::vector<std::string>& args) {
  ArgvPack p;
  p.storage.reserve(1 + args.size());
  p.storage.emplace_back(progname);
  for (const auto& s : args) p.storage.push_back(s);

  p.argv.reserve(p.storage.size() + 1);
  for (auto& s : p.storage) p.argv.push_back(const_cast<char*>(s.c_str()));
  p.argv.push_back(nullptr);
  p.argc = static_cast<int>(p.storage.size());
  return p;
}

} // namespace bucle::cli
#endif // BUCLE_LANGS_PASCALLI_TOOLS_ARGS_HPP
