// =============================================
// File: src/cli/cmd/version_command.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/cli/cmd/version_command.hpp>

#include <bucle/build_info.hpp>

#include <iostream>
#include <memory>
#include <string>
#include <vector>

namespace bucle::cli {
namespace {

class VersionCommand final : public Subcommand {
public:
  VersionCommand(const char* product, const char* title, VersionScope scope)
      : product_(product), title_(title), scope_(scope) {}

  const char* name() const override { return "version"; }
  const char* help() const override {
    return scope_ == VersionScope::Compiler
               ? "state the version, commit and LLVM this build was made from"
               : "state the version and commit this build was made from";
  }

  int run(const std::vector<std::string>& args) override {
    for (const std::string& arg : args) {
      if (arg == "--help" || arg == "-h") {
        std::cout << "Usage: version\n\n" << help() << "\n\n"
                  << "Takes no options. `" << product_
                  << " --version` prints the same block.\n\n"
                     "The first line is the one to quote: product and version, "
                     "space separated.\nThe commit is the one the source tree "
                     "sat on when this build was\nconfigured, and carries "
                     "`-dirty` when tracked files had uncommitted\nchanges. It "
                     "reads `unknown` when the tree was not a Git worktree.\n"
                     "\nThe build number counts the commits reachable from "
                     "that one, so two\nreleases can be ordered without "
                     "reading a commit hash. It is taken from\nthe branch "
                     "that was built, and reads `unknown` outside a Git "
                     "worktree.\n"
                     "\nThe release number counts the distinct days that "
                     "carry one of those\ncommits, so it rises on the first "
                     "commit of a new day. It is taken\nand reads `unknown` "
                     "on the same terms as the build number.\n";
        return 0;
      }
      std::cerr << "version: unexpected argument '" << arg
                << "' (the command takes none; try --help)\n";
      return 2;
    }

    // The first line is product and version alone, so a script can read it
    // without parsing the block below it.
    std::cout << product_ << " " << buildVersion() << "\n"
              << "    release " << buildRelease() << "\n"
              << "    build   " << buildNumber() << "\n"
              << "    commit  " << buildCommit() << "\n";
    if (scope_ == VersionScope::Compiler)
      std::cout << "    LLVM    " << buildLlvmVersion() << "\n";
    std::cout << "\n";
    write_banner(std::cout, title_);
    if (scope_ == VersionScope::Compiler)
      std::cout << "\nRun `" << product_
                << " licence` for what this compiler and the programs it builds\n"
                   "contain.\n";
    else
      std::cout << "\nRun `" << product_ << " licence` for what this tool contains.\n";
    return 0;
  }

private:
  const char* product_;
  const char* title_;
  VersionScope scope_;
};

} // namespace

std::unique_ptr<Subcommand> make_version_command(const char* product,
                                                 const char* title,
                                                 VersionScope scope) {
  return std::make_unique<VersionCommand>(product, title, scope);
}

void write_banner(std::ostream& os, const char* title) {
  os << title << "\n"
     << "Created as part of the Buchar and Bucle project (c) 2025-2026 "
        "Pavel Mokry\n";
}

} // namespace bucle::cli
