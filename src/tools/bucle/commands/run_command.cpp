// =============================================
// File: src\tools\bucle\commands\run_command.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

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
    return "Compile one program and execute it in memory with LLVM ORC/LLJIT.";
  }

  int run(const std::vector<std::string>& args) override {
    cxxopts::Options opts("bucle run", "Compile and execute one source program in memory.");
    opts.add_options()
      ("language", "Language name", cxxopts::value<std::string>())
      ("mode", "Mode: dynamic | hardcoded", cxxopts::value<std::string>()->default_value("hardcoded"))
      ("syntax", "Syntax grammar file (dynamic)", cxxopts::value<std::string>())
      ("L,languages-dir", "Root of language folders", cxxopts::value<std::string>())
      ("O", "Code generation optimization level: 0|1|2|3", cxxopts::value<int>()->default_value("2"))
      ("ast-pass", "AST pass (repeatable, in order)", cxxopts::value<std::vector<std::string>>()->default_value({}))
      ("bir-pass", "BIR pass (repeatable, in order)", cxxopts::value<std::vector<std::string>>()->default_value({}))
      ("verify-bir", "Verify BIR", cxxopts::value<bool>()->default_value("true"))
      ("verify-llvm", "Verify LLVM IR", cxxopts::value<bool>()->default_value("true"))
      ("verbosity", "Verbosity 0..2", cxxopts::value<int>()->default_value("0"))
      ("files", "Input program file", cxxopts::value<std::vector<std::string>>())
      ("h,help", "Show help");

    opts.parse_positional({"files"});
    opts.positional_help("<file>");

    auto argv = make_argv("bucle run", args);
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
    if (!parsed.count("language")) {
      std::cerr << "--language is required.\n";
      return 2;
    }

    cmd::RunOptions runOptions;
    runOptions.file = files.front();
    runOptions.language = parsed["language"].as<std::string>();
    if (parsed.count("languages-dir"))
      runOptions.languages_dir = parsed["languages-dir"].as<std::string>();
    if (parsed.count("syntax"))
      runOptions.syntax_file = parsed["syntax"].as<std::string>();

    const std::string mode = parsed["mode"].as<std::string>();
    if (mode == "dynamic") runOptions.mode = cmd::CompileMode::Dynamic;
    else if (mode == "hardcoded") runOptions.mode = cmd::CompileMode::Hardcoded;
    else {
      std::cerr << "Unknown --mode\n";
      return 2;
    }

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
    runOptions.verbosity = parsed["verbosity"].as<int>();
    return cmd::run_program(runOptions);
  }
};

std::unique_ptr<Subcommand> make_run_command() {
  return std::make_unique<RunCmd>();
}

} // namespace bucle::cli
