// =============================================
// File: src\tools\buchar\commands\lex_command.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include "lex_command.hpp"
#include "../cli/args.hpp"

#include <cxxopts.hpp>
#include <iostream>
#include <string>
#include <vector>

#include <buchar/lexer/lexer_config.hpp>
#include <buchar/lexer/lexer_engine.hpp>
#include <buchar/lexer/token_names.hpp>
#include <buchar/lexer/token_print.hpp>

#include <buchar/syntax/syntax_specs.hpp>          // makeSyntaxSpec()
// #include <buchar/generated/lexer_specs.hpp>         // makeGeneratedLexerSpec()
#include <buchar/lexer/lexer_specs_ini.hpp>        // read/write DTO, adapters

namespace buchar::cli {

static int print_usage_and_exit(const cxxopts::Options& opts, int code = 0) {
  std::cout << opts.help() << "\n";
  return code;
}

class LexCmd final : public Subcommand {
public:
  const char* name() const override { return "lex"; }
  const char* help() const override { return "Lex input with a chosen lexer spec (syntax|generated|ini:<file>)"; }

  int run(const std::vector<std::string>& args) override {
    cxxopts::Options opts("buchar lex", "Lex input using built-in syntax, generated, or INI-defined lexer specs");
    opts.add_options()
      ("l,lexer",      "Lexer: syntax|generated|ini:<file>", cxxopts::value<std::string>()->default_value("syntax"))
      ("i,in",         "Input file",                          cxxopts::value<std::string>())
      ("I,include",    "Include path (repeatable)",           cxxopts::value<std::vector<std::string>>())
      ("export-ini",   "Export effective lexer spec to INI",  cxxopts::value<std::string>())
      ("h,help",       "Show help");

    // Adapt vector<string> -> argc/argv for cxxopts v2
    auto ap = make_argv("buchar lex", args);

    cxxopts::ParseResult res;
    try {
      res = opts.parse(ap.argc, ap.argv.data());
    } catch (const std::exception& e) {
      std::cerr << "Error parsing options: " << e.what() << "\n";
      return print_usage_and_exit(opts, 2);
    }
    if (res.count("help")) return print_usage_and_exit(opts, 0);

    // Resolve input file: --in wins; otherwise first unmatched positional
    std::string file;
    if (res.count("in")) file = res["in"].as<std::string>();
#if defined(CXXOPTS__VERSION_MAJOR) && CXXOPTS__VERSION_MAJOR >= 3
    auto unmatched = res.unmatched();
    if (file.empty() && !unmatched.empty()) file = unmatched.front();
#endif
    if (file.empty()) {
      std::cerr << "No input file specified.\n";
      return print_usage_and_exit(opts, 1);
    }

    // Build the requested lexer spec
    buchar::lex::LexerSpec spec;
    const auto which = res["lexer"].as<std::string>();
    if (which == "syntax") {
      spec = buchar::syntax::makeSyntaxSpec();
    } else if (which == "generated") {
      //--- it has been removed manually as it dies not make much sense to keep it ---v
      // spec = buchar::generated::makeGeneratedLexerSpec();
      //--- it has been removed manually as it dies not make much sense to keep it ---^      
    } else if (which.rfind("ini:", 0) == 0) {
      const std::string iniPath = which.substr(4);
      buchar::lex::LexerSpecsDTO dto;
      std::string err;
      if (!buchar::lex::readLexerSpecsIni(iniPath, dto, &err)) {
        std::cerr << "Failed to read INI lexer spec '" << iniPath << "': " << err << "\n";
        return 2;
      }
      if (!buchar::lex::dtoToLexerSpec(dto, spec)) {
        std::cerr << "Failed to convert INI lexer spec into internal form.\n";
        return 2;
      }
    } else {
      std::cerr << "Unknown --lexer value: " << which << "\n";
      return print_usage_and_exit(opts, 2);
    }

    // Optional export of the effective spec to INI (normalized)
    if (res.count("export-ini")) {
      const std::string outPath = res["export-ini"].as<std::string>();
      buchar::lex::LexerSpecsDTO dtoOut;
      if (!buchar::lex::dtoFromLexerSpec(spec, dtoOut)) {
        std::cerr << "Internal error while preparing spec for export.\n";
        return 2;
      }
      std::string err;
      if (!buchar::lex::writeLexerSpecsIni(outPath, dtoOut, &err)) {
        std::cerr << "Failed to write INI file '" << outPath << "': " << err << "\n";
        return 2;
      }
    }

    // Construct engine & include paths
    buchar::lex::LexerEngine engine(spec);
    if (res.count("include")) {
      for (const auto& dir : res["include"].as<std::vector<std::string>>())
        engine.addIncludePath(dir);
    }

    if (!engine.setFileName(file)) {
      std::cerr << "Cannot open file: " << file << "\n";
      return 1;
    }

    // Cached names for pretty-printing
    buchar::lex::TokenNameIndex names(spec);

    // Tokenize until EOF
    while (true) {
      engine.nextSymbol();
      const auto& t = engine.current();
      buchar::lex::print_token(t, names); // defaults to std::cout
      if (t.kind == buchar::lex::TokenKind::EndOfFile) break;
    }

    return 0;
  }
};

std::unique_ptr<Subcommand> make_lex_command() { return std::make_unique<LexCmd>(); }

} // namespace buchar::cli
