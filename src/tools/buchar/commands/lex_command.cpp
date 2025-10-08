// =============================================
// File: src/tools/buchar/commands/lex_command.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include "lex_command.hpp"
#include "../cli/args.hpp"

#include <cxxopts.hpp>
#include <iostream>
#include <memory>
#include <string>
#include <vector>

// --- lexer surface ---
#include <buchar/lexer/lexer_engine.hpp>
#include <buchar/lexer/lexer_config.hpp>
#include <buchar/lexer/token_names.hpp>
#include <buchar/lexer/token_print.hpp>

// --- spec printers ---
#include <buchar/lexer/lexer_specs_print.hpp>

// --- syntax/-based spec (for --mode=syntax) ---
#include <buchar/syntax/syntax_specs.hpp> // buchar::syntax::makeSyntaxSpec()

// --- dynamic grammar → spec (for --mode=dynamic) ---
#include <buchar/syntax/syntax_parser.hpp>
#include <buchar/syntax/terminal_catalog.hpp>
#include <buchar/parser/code_parser.hpp>

// --- hardcoded (generated) frontends (reference: only 'buchar' for now) ---
#include <buchar/langs/buchar/interface/provider_hardcoded.hpp> // provider::make_lexer_spec()

namespace buchar::cli {

static int print_usage_and_exit(const cxxopts::Options& opts, int code = 0) {
  std::cout << opts.help() << "\n";
  return code;
}

class LexCmd final : public Subcommand {
public:
  const char* name() const override { return "lex"; }
  const char* help() const override {
    return "Lex input files with a chosen mode:\n"
           "  --mode syntax     Use built-in syntax-lexer spec (makeSyntaxSpec())\n"
           "  --mode dynamic    Load <.syn> via SyntaxParser, build spec dynamically\n"
           "  --mode hardcoded  Use generated specs for a given --language\n"
           "Options:\n"
           "  --print-specs     Print resolved lexer specs (summary, terminals, delimiters)";
  }

  int run(const std::vector<std::string>& args) override {
    cxxopts::Options opts("buchar lex", "Lex input files and print tokens or specs.");
    opts.add_options()
      ("mode",     "Lexer mode: syntax|dynamic|hardcoded",
                   cxxopts::value<std::string>()->default_value("syntax"))
      ("syntax",   "Syntax grammar file (required for --mode=dynamic).",
                   cxxopts::value<std::string>())
      ("language", "Language name for hardcoded mode (e.g., 'buchar').",
                   cxxopts::value<std::string>())
      ("I,include","Extra include directories (repeatable).",
                   cxxopts::value<std::vector<std::string>>()->default_value({}))
      ("verbosity","Verbosity for dynamic grammar processing (0..2).",
                   cxxopts::value<int>()->default_value("0"))
      ("print-specs","Print the resolved lexer specs and exit if no files are given.",
                   cxxopts::value<bool>()->default_value("false"))
      ("files",    "Files to tokenize (positional).",
                   cxxopts::value<std::vector<std::string>>())
      ("h,help",   "Show help");

    opts.parse_positional({"files"});
    opts.positional_help("<tokenized_file_names>...");
    opts.allow_unrecognised_options();

    auto ap = make_argv("buchar lex", args);

    cxxopts::ParseResult res;
    try {
      res = opts.parse(ap.argc, ap.argv.data());
    } catch (const std::exception& e) {
      std::cerr << "Error parsing options: " << e.what() << "\n";
      return print_usage_and_exit(opts, 2);
    }
    if (res.count("help")) return print_usage_and_exit(opts, 0);

    const std::string mode = res["mode"].as<std::string>();
    const int verbosity    = res["verbosity"].as<int>();
    const bool wantPrint   = res["print-specs"].as<bool>();

    std::vector<std::string> files;
    if (res.count("files")) files = res["files"].as<std::vector<std::string>>();
#if defined(CXXOPTS__VERSION_MAJOR) && CXXOPTS__VERSION_MAJOR >= 3
    if (res.unmatched().size()) {
      for (const auto& u : res.unmatched()) files.push_back(u);
    }
#endif

    const std::vector<std::string> includeDirs =
        res.count("include") ? res["include"].as<std::vector<std::string>>() : std::vector<std::string>{};

    // Build LexerSpec according to mode
    buchar::lex::LexerSpec spec;

    // keep dynamic-lifetime holders alive if needed
    std::unique_ptr<buchar::syntax::SyntaxParser> synParser;
    std::unique_ptr<buchar::parser::CodeParser>   codeParser;

    if (mode == "syntax") {
      spec = buchar::syntax::makeSyntaxSpec();

    } else if (mode == "dynamic") {
      if (!res.count("syntax")) {
        std::cerr << "Error: --syntax <file> is required in --mode=dynamic.\n";
        return print_usage_and_exit(opts, 2);
      }
      const std::string syntaxFile = res["syntax"].as<std::string>();

      buchar::syntax::TerminalCatalog termCatalog("TOK_");

      synParser = std::make_unique<buchar::syntax::SyntaxParser>();
      synParser->setTerminalCatalog(&termCatalog);
      synParser->setVerbosity(verbosity);
      for (const auto& d : includeDirs) synParser->addIncludePath(d);

      if (!synParser->parseSyntaxFile(syntaxFile) || synParser->getError() != 0) {
        std::cerr << "Failed to compile syntax grammar: " << syntaxFile << "\n";
        return 3;
      }

      codeParser = std::make_unique<buchar::parser::CodeParser>(synParser->getStartRule(), &termCatalog);
      codeParser->setVerbosity(verbosity);
      spec = codeParser->spec();

    } else if (mode == "hardcoded") {
      if (!res.count("language")) {
        std::cerr << "Error: --language <name> is required in --mode=hardcoded.\n";
        return print_usage_and_exit(opts, 2);
      }
      const std::string lang = res["language"].as<std::string>();
      if (lang != "buchar") {
        std::cerr << "Unknown language: '" << lang << "'. Supported: buchar\n";
        return 2;
      }
      // >>> This is the bit you want to inspect <<<
      spec = ::buchar::langs::buchar::provider::make_lexer_spec();

    } else {
      std::cerr << "Error: unknown --mode value: " << mode
                << " (expected 'syntax', 'dynamic', or 'hardcoded')\n";
      return 2;
    }

    // If requested, print specs (summary + tables)
    if (wantPrint) {
      buchar::lex::print::print_lexer_spec_all(spec, std::cout);
      // If no files to lex, finish here
      if (files.empty()) return 0;
    }

    // If there are no files and we weren't just printing specs, complain
    if (files.empty()) {
      std::cerr << "No input files. Provide at least one <tokenized_file_name>.\n";
      return print_usage_and_exit(opts, 1);
    }

    // Pretty names for token stream printing
    buchar::lex::TokenNameIndex names(spec);

    // Construct the engine and wire include paths
    buchar::lex::LexerEngine engine(spec);
    for (const auto& dir : includeDirs) engine.addIncludePath(dir);

    int rc = 0;
    for (const auto& path : files) {
      std::printf("\n-- lexing (%s): %s --\n", mode.c_str(), path.c_str());

      if (!engine.setFileName(path)) {
        std::cerr << "Cannot open file: " << path << "\n";
        rc = 1;
        continue;
      }

      // Tokenize until EOF
      while (true) {
        engine.nextSymbol();
        const auto& t = engine.current();
        buchar::lex::print_token(t, names);
        if (t.kind == buchar::lex::TokenKind::EndOfFile) break;
      }
    }

    return rc;
  }
};

std::unique_ptr<Subcommand> make_lex_command() {
  return std::make_unique<LexCmd>();
}

} // namespace buchar::cli
