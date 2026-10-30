// =============================================
// File: src\tools\bulab\cli\main.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

// bulab - the BUCLE grammar lab (CLI/BUCLE-LAB-1). The dynamic half of
// `bucle parse` and nothing else: a .bgsyn grammar and a source give a syntax
// check or, when the grammar builds nodes, a tree. No language provider, no
// semantics, no LLVM.

#include "../commands/check_command.hpp"
#include "../commands/licence_command.hpp"
#include "../commands/parse_command.hpp"

#include <bucle/cli/cmd/version_command.hpp>
#include <bucle/cli/subcommand.hpp>

#include <exception>
#include <iostream>
#include <memory>
#include <string>
#include <vector>

namespace {

const char* const kTitle = "Bulab - the BUCLE grammar lab";

std::unique_ptr<bucle::cli::Subcommand> make(const std::string& name) {
  if (name == "check") return bulab::make_check_command();
  if (name == "parse") return bulab::make_parse_command();
  if (name == "licence") return bulab::make_licence_command();
  if (name == "version")
    return bucle::cli::make_version_command("bulab", kTitle, bucle::cli::VersionScope::Tool);
  return nullptr;
}

void print_usage(std::ostream& os) {
  os << "Usage: bulab <command> [options]\n"
        "Commands:\n"
        "  check <grammar>              read a grammar; say what it builds and how it lexes\n"
        "  parse <grammar> <source>...  check sources; show the tree the grammar builds\n"
        "  version                      state the version and commit of this build\n"
        "  licence                      state what this tool contains and which notices ship\n"
        "Try: bulab <command> --help\n";
}

} // namespace

int main(int argc, char** argv) {
  // The banner belongs to `version` and to this screen only (CLI/BANNER-1).
  if (argc < 2) {
    bucle::cli::write_banner(std::cerr, kTitle);
    print_usage(std::cerr);
    return 0;
  }

  std::string cmd = argv[1];
  if (cmd == "--help" || cmd == "-h") { print_usage(std::cout); return 0; }
  if (cmd == "--version" || cmd == "-V") cmd = "version";
  auto sub = make(cmd);
  if (!sub) {
    std::cerr << "Unknown command: " << cmd << "\n";
    print_usage(std::cerr);
    return 2;
  }

  std::vector<std::string> subargs;
  subargs.reserve(static_cast<std::size_t>(argc - 2));
  for (int i = 2; i < argc; ++i) subargs.emplace_back(argv[i]);
  try {
    return sub->run(subargs);
  } catch (const std::exception& e) {
    std::cerr << "Exception while running command '" << cmd << "': " << e.what() << "\n";
    return 3;
  }
}
