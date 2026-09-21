// =============================================
// File: languages\pascalli\tools\pascalli\commands\parse_command.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include "parse_command.hpp"
#include "../cli/args.hpp"
#include <bucle/cli/subcommand.hpp>
#include <bucle/cli/cmd/parse_engine.hpp>

#include <cxxopts.hpp>
#include <iostream>

namespace bucle::cli {

class ParseCmd final : public Subcommand {
public:
  const char* name() const override { return "parse"; }
  const char* help() const override { return "Parse program files with the hardcoded Pascalli frontend and print ASTs."; }

  int run(const std::vector<std::string>& args) override {
    cxxopts::Options opts("pascalli parse", "Parse program files and print ASTs.");
    opts.add_options()
      ("print-ast",       "Print AST for each program.", cxxopts::value<bool>()->default_value("true"))
      ("print-specs",     "Print the effective LexerSpec.", cxxopts::value<bool>()->default_value("false"))
      ("print-flattened", "Print flattened AST.",         cxxopts::value<bool>()->default_value("false"))
      ("files",           "Program files (positional).",  cxxopts::value<std::vector<std::string>>())
      ("h,help",          "Show help");
    opts.parse_positional({"files"});
    auto ap = make_argv("pascalli parse", args);

    cxxopts::ParseResult res;
    try { res = opts.parse(ap.argc, ap.argv.data()); }
    catch (const std::exception& e) { std::cerr << e.what() << "\n"; std::cout << opts.help() << "\n"; return 2; }
    if (res.count("help")) { std::cout << opts.help() << "\n"; return 0; }

    bucle::cli::cmd::ParseOptions o;
    o.mode             = bucle::cli::cmd::ParseMode::Hardcoded;
    o.language         = "pascalli";
    o.print_ast        = res["print-ast"].as<bool>();
    o.print_specs      = res["print-specs"].as<bool>();
    o.print_flattened  = res["print-flattened"].as<bool>();
    if (res.count("files")) o.files = res["files"].as<std::vector<std::string>>();

    return bucle::cli::cmd::run_parse(o);
  }
};

std::unique_ptr<Subcommand> make_parse_command() { return std::make_unique<ParseCmd>(); }

} // namespace bucle::cli
