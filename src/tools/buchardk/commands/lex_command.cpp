// =============================================
// File: src\tools\buchardk\commands\lex_command.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include "lex_command.hpp"
#include "../cli/args.hpp"
#include <buchar/cli/subcommand.hpp>

#include <buchar/cli/cmd/lex_engine.hpp>     // NEW

#include <cxxopts.hpp>
#include <iostream>
#include <vector>
#include <string>

namespace buchar::cli {

class LexCmd final : public Subcommand {
public:
  const char* name() const override { return "lex"; }
  const char* help() const override {
    return "Lex input with a chosen lexer engine.\n"
           "Usage: buchardk lex --mode {syntax|dynamic|hardcoded} [--language <lang>] [--syntax <file.syn>] [-I dir]* [--print-specs] <files>...";
  }

  int run(const std::vector<std::string>& args) override {
    cxxopts::Options opts("buchardk lex", "Lex input using syntax, dynamic (grammar-led), or hardcoded lexer.");
    opts.add_options()
      ("mode",     "Lexer mode: syntax | dynamic | hardcoded", cxxopts::value<std::string>()->default_value("syntax"))
      ("language", "Language name (required for hardcoded; also used to load manifest presets).", cxxopts::value<std::string>())
      ("syntax",   "Syntax grammar file (required for dynamic).", cxxopts::value<std::string>())
      ("I,include","Extra include directories (repeatable).", cxxopts::value<std::vector<std::string>>()->default_value({}))
      ("L,languages-dir", "Root directory containing language folders", cxxopts::value<std::string>())
      ("print-specs", "Print the effective LexerSpec.", cxxopts::value<bool>()->default_value("false"))
      ("verbosity","Verbosity (0..2).", cxxopts::value<int>()->default_value("0"))
      ("files",    "Files to tokenize (positional).", cxxopts::value<std::vector<std::string>>())
      ("h,help",   "Show help");

    opts.parse_positional({"files"});
    opts.positional_help("<files>...");
    auto ap = make_argv("buchardk lex", args);

    cxxopts::ParseResult res;
    try { res = opts.parse(ap.argc, ap.argv.data()); }
    catch (const std::exception& e) { std::cerr << "Error parsing options: " << e.what() << "\n"; std::cout << opts.help() << "\n"; return 2; }
    if (res.count("help")) { std::cout << opts.help() << "\n"; return 0; }

    buchar::cli::cmd::LexOptions o;
    const auto mode = res["mode"].as<std::string>();
    if      (mode == "syntax")    o.mode = buchar::cli::cmd::LexMode::Syntax;
    else if (mode == "dynamic")   o.mode = buchar::cli::cmd::LexMode::Dynamic;
    else if (mode == "hardcoded") o.mode = buchar::cli::cmd::LexMode::Hardcoded;
    else { std::cerr << "Unknown --mode: " << mode << "\n"; return 2; }

    if (res.count("language")) o.language = res["language"].as<std::string>();
    if (res.count("syntax"))   o.syntax_file = res["syntax"].as<std::string>();
    if (res.count("include"))  o.include_dirs = res["include"].as<std::vector<std::string>>();
    if (res.count("languages-dir")) o.languages_dir = res["languages-dir"].as<std::string>();
    if (res.count("files"))     o.files = res["files"].as<std::vector<std::string>>();
    o.print_specs = res["print-specs"].as<bool>();
    o.verbosity   = res["verbosity"].as<int>();

    return buchar::cli::cmd::run_lex(o);
  }
};

std::unique_ptr<Subcommand> make_lex_command() { return std::make_unique<LexCmd>(); }

} // namespace buchar::cli
