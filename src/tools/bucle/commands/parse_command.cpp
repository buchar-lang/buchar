// =============================================
// File: src\tools\bucle\commands\parse_command.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// Bucle's Unified Chassis for Language Engineering

#include "parse_command.hpp"
#include "../cli/args.hpp"
#include <bucle/cli/subcommand.hpp>

#include <bucle/cli/cmd/parse_engine.hpp>   // NEW

#include <cxxopts.hpp>
#include <iostream>

namespace bucle::cli {

class ParseCmd final : public Subcommand {
public:
  const char* name() const override { return "parse"; }
  const char* help() const override { return "Parse code with a dynamic grammar or a hard-coded (generated) frontend and print ASTs."; }

  int run(const std::vector<std::string>& args) override {
    cxxopts::Options opts("bucle parse", "Parse program files and print ASTs.");
    opts.add_options()
      ("language", "Language name (required for building AST nodes)", cxxopts::value<std::string>()->default_value("none"))
      ("mode",     "Parser mode: dynamic | hardcoded", cxxopts::value<std::string>()->default_value("hardcoded"))
      ("syntax",   "Syntax grammar file (required for dynamic).", cxxopts::value<std::string>())
      ("I,include","(kept for parity; dynamic grammar includes are handled by the syntax parser).", cxxopts::value<std::vector<std::string>>()->default_value({}))
      ("L,languages-dir", "Root directory containing language folders", cxxopts::value<std::string>())
      ("syntax-check","Check syntax only (no parsing).", cxxopts::value<bool>()->default_value("false"))
      ("print-syntax",     "Print compiled syntax rules (dynamic).", cxxopts::value<bool>()->default_value("false"))
      ("print-syntax-code","Print inline assembler snippets (dynamic).", cxxopts::value<bool>()->default_value("false"))
      ("print-ast",  "Print AST on success.", cxxopts::value<bool>()->default_value("true"))
      ("print-specs","Print the effective LexerSpec.", cxxopts::value<bool>()->default_value("false"))
      ("print-flattened","Print flattened AST.", cxxopts::value<bool>()->default_value("false"))
      ("log-lexer-engine",  "Log lexer engine operations.", cxxopts::value<bool>()->default_value("false"))
      ("log-ast-engine",  "Log AST engine operations.", cxxopts::value<bool>()->default_value("false"))
      ("reference-output",  "Print output referenced for testing.", cxxopts::value<bool>()->default_value("false"))
      ("trace-snippets", "Write each grammar snippet's rule and site to this file, before it runs.", cxxopts::value<std::string>())
      ("verbosity",  "Verbosity (0..2).", cxxopts::value<int>()->default_value("0"))
      ("files",      "Program files to parse (positional).", cxxopts::value<std::vector<std::string>>())
      ("h,help",     "Show help");

    opts.parse_positional({"files"});
    opts.positional_help("<program_files>...");
    auto ap = make_argv("bucle parse", args);

    cxxopts::ParseResult res;
    try { res = opts.parse(ap.argc, ap.argv.data()); }
    catch (const std::exception& e) { std::cerr << "Error parsing options: " << e.what() << "\n"; std::cout << opts.help() << "\n"; return 2; }
    if (res.count("help")) { std::cout << opts.help() << "\n"; return 0; }

    bucle::cli::cmd::ParseOptions o;
    const auto mode = res["mode"].as<std::string>();
    if      (mode == "dynamic")   o.mode = bucle::cli::cmd::ParseMode::Dynamic;
    else if (mode == "hardcoded") o.mode = bucle::cli::cmd::ParseMode::Hardcoded;
    else { std::cerr << "Unknown --mode: " << mode << "\n"; return 2; }

    o.language          = res["language"].as<std::string>();          // "none" by default
    if (res.count("languages-dir"))o.languages_dir = res["languages-dir"].as<std::string>();
    if (res.count("syntax"))       o.syntax_file = res["syntax"].as<std::string>();
    if (res.count("files"))        o.files = res["files"].as<std::vector<std::string>>();
    if (res.count("trace-snippets")) o.trace_snippets = res["trace-snippets"].as<std::string>();
    o.syntax_check      = res["syntax-check"].as<bool>();
    o.print_ast         = res["print-ast"].as<bool>();
    o.log_lexer_engine  = res["log-lexer-engine"].as<bool>();
    o.log_ast_engine    = res["log-ast-engine"].as<bool>();
    o.print_specs       = res["print-specs"].as<bool>();
    o.print_syntax_rules= res["print-syntax"].as<bool>();
    o.print_syntax_code = res["print-syntax-code"].as<bool>();
    o.print_flattened   = res["print-flattened"].as<bool>();
    o.reference_output  = res["reference-output"].as<bool>();
    o.verbosity         = res["verbosity"].as<int>();

    // Optional: make --syntax-check self-consistent with your “language none” intent:
    if (o.syntax_check) {
      o.language  = "none";         // force “no AST nodes”
      o.print_ast = false;          // nothing to print
    }    
    if (o.language == "none") {
      o.syntax_check = true;        // force syntax check only
      o.print_ast = false;          // nothing to print
    }

    return bucle::cli::cmd::run_parse(o);
  }
};

std::unique_ptr<Subcommand> make_parse_command() { return std::make_unique<ParseCmd>(); }

} // namespace bucle::cli
