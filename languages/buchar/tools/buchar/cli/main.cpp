// =============================================
// File: languages\buchar\tools\buchar\cli\main.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include "registry.hpp"
#include <bucle/cli/subcommand.hpp>
#include "../commands/lex_command.hpp"
#include "../commands/parse_command.hpp"
#include "../commands/compile_command.hpp"
#include "../commands/fmt_command.hpp"
#include "../commands/run_command.hpp"

// Language-independent, so the cut CLIs and the fused `bucle` share one
// implementation rather than each generating its own (OTHER/LICENCE-5).
#include <bucle/cli/cmd/licence_command.hpp>
// The second such subcommand, registered on the same terms: one build cannot
// state a version its sibling binaries would disagree with (BUCLE/REPRO-1).
#include <bucle/cli/cmd/version_command.hpp>
// The page a diagnostic code names, as the installation carries it
// (DOCS/WEB-13).
#include <bucle/cli/cmd/explain_command.hpp>
// The installed examples, copied somewhere writable (BUCHAR/INSTALL-6).
#include <bucle/cli/cmd/examples_command.hpp>

#include <iostream>
#include <vector>
#include <string>

using namespace bucle::cli;

static const char* const kTitle = "Buchar - BUCHAR's Universal Computational Hammer for Analysis and Research";

static void register_all(Registry& reg) {
  reg.add("lex",     &make_lex_command);
  reg.add("parse",   &make_parse_command);
  reg.add("compile", &make_compile_command);
  reg.add("fmt",     &make_fmt_command);
  reg.add("run",     &make_run_command);
  reg.add("licence", &make_licence_command);
  reg.add("version", [] { return make_version_command("buchar", kTitle); });
  reg.add("explain", [] { return make_explain_command("buchar", "buchar"); });
  reg.add("examples", [] { return make_examples_command("buchar", "buchar"); });
}

static void print_usage(const Registry& reg, std::ostream& os) {
  os << "Usage: buchar <command> [options]\nCommands:";
  for (auto& n : reg.names()) os << " " << n;
  os << "\nTry: buchar <command> --help\n";
}

int main(int argc, char** argv) {
  Registry reg; register_all(reg);
  // The banner belongs to `version` and to this screen only, so every other
  // command's standard output is what was asked for (CLI/BANNER-1).
  if (argc < 2) { write_banner(std::cerr, kTitle); print_usage(reg, std::cerr); return 0; }

  std::string cmd = argv[1];
  // Asked-for help is the answer, so it goes to standard output with exit 0,
  // as `bglab` answers it (CLI/HELP-FIX-1).
  if (cmd == "--help" || cmd == "-h") { print_usage(reg, std::cout); return 0; }
  // One implementation behind two spellings: `--version` is the flag a
  // caller expects, `version` is what the usage list can show (BUCLE/REPRO-1).
  if (cmd == "--version" || cmd == "-V") cmd = "version";
  auto sub = reg.make(cmd);
  if (!sub) { std::cerr << "Unknown command: " << cmd << "\n"; print_usage(reg, std::cerr); return 2; }

  std::vector<std::string> subargs; subargs.reserve(argc - 2);
  for (int i = 2; i < argc; ++i) subargs.emplace_back(argv[i]);
  try {
    return sub->run(subargs);
  } catch (const std::exception& e) {
    std::cerr << "Exception while running command '" << cmd << "': " << e.what() << "\n";
    return 3;
  }
}
