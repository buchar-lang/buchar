// =============================================
// File: languages\pascalli\tools\pascalli\commands\lex_command.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include "lex_command.hpp"
#include "../cli/args.hpp"
#include <bucle/cli/subcommand.hpp>
#include <bucle/cli/cmd/lex_engine.hpp>

#include <cxxopts.hpp>
#include <iostream>

namespace bucle::cli {

class LexCmd final : public Subcommand {
public:
  const char* name() const override { return "lex"; }
  const char* help() const override { return "Lex input using the hardcoded Pascalli lexer."; }

  int run(const std::vector<std::string>& args) override {
    cxxopts::Options opts("pascalli lex", "Lex input using the built-in Pascalli lexer.");
    opts.add_options()
      ("I,include",    "Extra include directories (repeatable).", cxxopts::value<std::vector<std::string>>()->default_value({}))
      ("print-specs",  "Print the effective LexerSpec.",          cxxopts::value<bool>()->default_value("false"))
      ("files",        "Files to tokenize (positional).",         cxxopts::value<std::vector<std::string>>())
      ("h,help",       "Show help");
    opts.parse_positional({"files"});
    auto ap = make_argv("pascalli lex", args);

    cxxopts::ParseResult res;
    try { res = opts.parse(ap.argc, ap.argv.data()); }
    catch (const std::exception& e) { std::cerr << e.what() << "\n"; std::cout << opts.help() << "\n"; return 2; }
    if (res.count("help")) { std::cout << opts.help() << "\n"; return 0; }

    bucle::cli::cmd::LexOptions o;
    o.mode       = bucle::cli::cmd::LexMode::Hardcoded;
    o.language   = "pascalli";
    if (res.count("include")) o.include_dirs = res["include"].as<std::vector<std::string>>();
    if (res.count("files"))   o.files        = res["files"].as<std::vector<std::string>>();
    o.print_specs = res["print-specs"].as<bool>();

    return bucle::cli::cmd::run_lex(o);
  }
};

std::unique_ptr<Subcommand> make_lex_command() { return std::make_unique<LexCmd>(); }

} // namespace bucle::cli
