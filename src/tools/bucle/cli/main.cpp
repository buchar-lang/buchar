// =============================================
// File: src\tools\bucle\cli\main.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// Bucle's Unified Chassis for Language Engineering

#include "registry.hpp"
#include <bucle/cli/subcommand.hpp>

// per-command factories
#include "../commands/lex_command.hpp"
#include "../commands/gen_command.hpp"
#include "../commands/parse_command.hpp"
#include "../commands/submit_command.hpp"
#include "../commands/bootstrap_command.hpp"
#include "../commands/compile_command.hpp"
#include "../commands/run_command.hpp"
#include "../commands/fmt_command.hpp"

// Language-independent and shared with every cut CLI (OTHER/LICENCE-5).
#include <bucle/cli/cmd/licence_command.hpp>
// The second such subcommand, registered on the same terms: one build cannot
// state a version its sibling binaries would disagree with (BUCLE/REPRO-1).
#include <bucle/cli/cmd/version_command.hpp>

#include <iostream>
#include <cstdio>
#include <vector>
#include <string>

using namespace bucle::cli;

static void register_all(Registry& reg) {
  reg.add("lex",     &make_lex_command);
  reg.add("gen",     &make_gen_command);
  reg.add("parse",   &make_parse_command);
  reg.add("submit",    &make_submit_command);
  reg.add("bootstrap", &make_bootstrap_command);
  reg.add("compile", &make_compile_command);
  reg.add("run",     &make_run_command);
  reg.add("fmt",     &make_fmt_command);
  reg.add("licence", &make_licence_command);
  reg.add("version", [] { return make_version_command("bucle"); });
}

static void print_usage(const Registry& reg) {
  std::cerr << "Usage: bucle <command> [options]\nCommands:";
  for (auto& n : reg.names()) std::cerr << " " << n;
  std::cerr << "\nTry: bucle <command> --help\n";
}

int main(int argc, char** argv) {
  printf("Bucle - BUCLE's Unified Chassis for Language Engineering\n");
  //printf("Buchar - BUCHAR's Universal Computational Hammer for Analysis and Research\n");
  //printf("Pascalli - PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation\n");
  printf("Created as part of the Buchar and Bucle project (c) 2025-2026 Pavel Mokry\n");
  std::fflush(stdout);
  Registry reg; register_all(reg);
  if (argc < 2) { print_usage(reg); return 0; }

  std::string cmd = argv[1];
  // One implementation behind two spellings: `--version` is the flag a
  // caller expects, `version` is what the usage list can show (BUCLE/REPRO-1).
  if (cmd == "--version" || cmd == "-V") cmd = "version";
  auto sub = reg.make(cmd);
  if (!sub) { std::cerr << "Unknown command: " << cmd << "\n"; print_usage(reg); return 2; }

  std::vector<std::string> subargs; subargs.reserve(argc-2);
  for (int i = 2; i < argc; ++i) subargs.emplace_back(argv[i]);
  try {
    return sub->run(subargs);
  } catch (const std::exception& e) {
    std::cerr << "Exception while running command '" << cmd << "': " << e.what() << "\n";
    return 3;
  }  
}
