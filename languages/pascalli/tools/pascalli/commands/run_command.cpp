// =============================================
// File: languages\pascalli\tools\pascalli\commands\run_command.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include "run_command.hpp"
#include "../cli/args.hpp"

#include <bucle/cli/cmd/run_engine.hpp>
#include <bucle/cli/subcommand.hpp>

#include <cxxopts.hpp>

#include <iostream>
#include <string>
#include <vector>

namespace bucle::cli {

class RunCmd final : public Subcommand {
public:
  const char* name() const override { return "run"; }
  const char* help() const override {
    return "Compile one PASCALLI program and execute it in memory.";
  }

  int run(const std::vector<std::string>& args) override {
    cxxopts::Options opts("pascalli run", "Compile and execute one PASCALLI program in memory.");
    opts.add_options()
      ("I,module-path", "Module search root (repeatable, in order; a path-separator list also works)", cxxopts::value<std::vector<std::string>>()->default_value({}))
      ("O", "Code generation optimization level: 0|1|2|3", cxxopts::value<int>()->default_value("2"))
      ("ast-pass", "AST pass (repeatable, in order)", cxxopts::value<std::vector<std::string>>()->default_value({}))
      ("bir-pass", "BIR pass (repeatable, in order)", cxxopts::value<std::vector<std::string>>()->default_value({}))
      ("verify-bir", "Verify BIR", cxxopts::value<bool>()->default_value("true"))
      ("verify-llvm", "Verify LLVM IR", cxxopts::value<bool>()->default_value("true"))
      ("lto", "Optimize the whole program as one module: --lto (thin) | --lto=full", cxxopts::value<std::string>()->implicit_value("thin"))
      ("verbosity", "Verbosity 0..2", cxxopts::value<int>()->default_value("0"))
      ("files", "Input PASCALLI program", cxxopts::value<std::vector<std::string>>())
      ("h,help", "Show help");
    opts.parse_positional({"files"});
    opts.positional_help("<file> [-- <program arguments>...]");

    // BUCLE/CMDLN-ARGS-1: everything after the first `--` is the program's own
    // command line, handed over untouched rather than read as options.
    std::vector<std::string> ownArgs;
    std::vector<std::string> programArgs;
    bool forProgram = false;
    for (const std::string& arg : args) {
      if (forProgram) programArgs.push_back(arg);
      else if (arg == "--") forProgram = true;
      else ownArgs.push_back(arg);
    }

    auto argv = make_argv("pascalli run", ownArgs);
    cxxopts::ParseResult parsed;
    try {
      parsed = opts.parse(argv.argc, argv.argv.data());
    } catch (const std::exception& error) {
      std::cerr << "Option parse error: " << error.what() << "\n"
                << opts.help() << "\n";
      return 2;
    }
    if (parsed.count("help")) {
      std::cout << opts.help() << "\n";
      return 0;
    }

    const auto files = parsed.count("files")
        ? parsed["files"].as<std::vector<std::string>>()
        : std::vector<std::string>{};
    if (files.size() != 1) {
      std::cerr << "Run requires exactly one input file.\n";
      return files.empty() ? 1 : 2;
    }

    cmd::RunOptions runOptions;
    runOptions.mode = cmd::CompileMode::Hardcoded;
    runOptions.language = "pascalli";
    runOptions.file = files.front();
    runOptions.program_args = std::move(programArgs);
    runOptions.module_paths = parsed["module-path"].as<std::vector<std::string>>();
    const int optLevel = parsed["O"].as<int>();
    switch (optLevel) {
      case 0: runOptions.opt = cmd::OptLevel::O0; break;
      case 1: runOptions.opt = cmd::OptLevel::O1; break;
      case 2: runOptions.opt = cmd::OptLevel::O2; break;
      case 3: runOptions.opt = cmd::OptLevel::O3; break;
      default:
        std::cerr << "Unknown -O\n";
        return 2;
    }
    runOptions.ast_passes = parsed["ast-pass"].as<std::vector<std::string>>();
    runOptions.bir_passes = parsed["bir-pass"].as<std::vector<std::string>>();
    runOptions.verify_bir = parsed["verify-bir"].as<bool>();
    runOptions.verify_llvm = parsed["verify-llvm"].as<bool>();
    if (parsed.count("lto")) {
      const std::string lto = parsed["lto"].as<std::string>();
      if (lto == "thin") runOptions.lto = cmd::LtoMode::Thin;
      else if (lto == "full") runOptions.lto = cmd::LtoMode::Full;
      else {
        std::cerr << "Unknown --lto (expected thin or full)\n";
        return 2;
      }
    }
    runOptions.verbosity = parsed["verbosity"].as<int>();
    return cmd::run_program(runOptions);
  }
};

std::unique_ptr<Subcommand> make_run_command() {
  return std::make_unique<RunCmd>();
}

} // namespace bucle::cli
