// =============================================
// File: src/tools/buchar/commands/parse_command.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include "parse_command.hpp"
#include "../cli/args.hpp"
#include <buchar/cli/subcommand.hpp>

#include <cxxopts.hpp>
#include <iostream>
#include <string>
#include <vector>

// AST printing
#include <buchar/ast/ast_node_print.hpp>
#include <buchar/ast/ast_node_factory.hpp>

// Token names pretty printer
#include <buchar/lexer/token_names.hpp>

// --- dynamic parser bits ---
#include <buchar/syntax/syntax_parser.hpp>
#include <buchar/syntax/terminal_catalog.hpp>
#include <buchar/parser/code_parser.hpp>

// --- hardcoded Buchar frontend (generated) ---
#include <buchar/langs/buchar/interface/provider_hardcoded.hpp>  // make_lexer_spec(), parse_file()
#include <buchar/langs/buchar/ast/registry.hpp>               // register_buchar_nodes()

namespace buchar::cli {

static int print_usage_and_exit(const cxxopts::Options& opts, int code = 0) {
  std::cout << opts.help() << "\n";
  return code;
}

class ParseCmd final : public Subcommand {
public:
  const char* name() const override { return "parse"; }
  const char* help() const override { return "Parse code with either a dynamic grammar or a hard-coded (generated) frontend and print ASTs."; }

  int run(const std::vector<std::string>& args) override {
    cxxopts::Options opts("buchar parse", "Parse program files and print ASTs.");
    opts.add_options()
      // language selection
      ("language", "Language name (under languages/<lang>)", cxxopts::value<std::string>())
      // mode selection
      ("mode",     "Parser mode: 'dynamic' or 'hardcoded'",
                   cxxopts::value<std::string>()->default_value("hardcoded"))
      // dynamic-mode only
      ("syntax",   "Syntax grammar file (required for --mode=dynamic).",
                   cxxopts::value<std::string>())
      ("I,include","Extra include directories for the grammar (repeatable).",
                   cxxopts::value<std::vector<std::string>>()->default_value({}))
      // output
      ("print-ast","Print AST for each successfully parsed program.",
                   cxxopts::value<bool>()->default_value("true"))
      ("verbosity","Verbosity (0..2).",
                   cxxopts::value<int>()->default_value("0"))
      // positional files
      ("files",    "Program files to parse (positional).",
                   cxxopts::value<std::vector<std::string>>())
      ("h,help",   "Show help");

    opts.parse_positional({"files"});
    opts.positional_help("<program_files>...");
    opts.allow_unrecognised_options();

    auto ap = make_argv("buchar parse", args);

    cxxopts::ParseResult res;
    try {
      res = opts.parse(ap.argc, ap.argv.data());
    } catch (const std::exception& e) {
      std::cerr << "Error parsing options: " << e.what() << "\n";
      return print_usage_and_exit(opts, 2);
    }
    if (res.count("help")) return print_usage_and_exit(opts, 0);

    // language
    std::string lang;
    if (res.count("language")) lang = res["language"].as<std::string>();
#if defined(CXXOPTS__VERSION_MAJOR) && CXXOPTS__VERSION_MAJOR >= 3
    auto unmatched = res.unmatched();
    if (lang.empty() && !unmatched.empty()) lang = unmatched.front(); // allow positional language
#endif
    if (lang.empty()) {
      std::cerr << "Missing required option: --language <name>\n";
      return print_usage_and_exit(opts, 1);
    }

    // mode
    const std::string mode = res["mode"].as<std::string>();
    const bool printAst    = res["print-ast"].as<bool>();
    const int  verbosity   = res["verbosity"].as<int>();

    std::vector<std::string> files;
    if (res.count("files")) files = res["files"].as<std::vector<std::string>>();
    if (files.empty()) {
      std::cerr << "No input files. Provide at least one file to parse.\n";
      return print_usage_and_exit(opts, 1);
    }

    // Common AST setup (case-insensitive type registration by default)
    buchar::ast::ASTNodeFactory::setCaseSensitive(false);

    // Only 'buchar' supported so far
    if (lang != "buchar") {
      std::cerr << "Unknown language: '" << lang << "'. Supported: buchar\n";
      return 2;
    }

    // Ensure this language's AST node types are available in both modes
    ::buchar::langs::buchar::ast::register_buchar_nodes();

    // AST printer options (token names filled per-mode below)
    buchar::ast::ASTPrintOptions astOpt;
    astOpt.print = [](std::string_view line) {
      std::printf("%.*s\n", (int)line.size(), line.data());
    };

    // ------------------------------
    // Mode: HARDCODED (generated C++)
    // ------------------------------
    if (mode == "hardcoded") {
      // Build a TokenNameIndex from the generated lexer spec so AST prints nicely.
      auto spec = ::buchar::langs::buchar::provider::make_lexer_spec();
      buchar::lex::TokenNameIndex tokenNames(spec);
      astOpt.tokenNames = &tokenNames;

      int rc = 0;
      for (const auto& path : files) {
        std::printf("\n-- parsing (hardcoded): %s --\n", path.c_str());
        std::unique_ptr<::buchar::ast::BaseASTNode> root;
        bool ok = false;
        try {
          ok = ::buchar::langs::buchar::provider::parse_file(path, root);
        } catch (const std::exception& e) {
          std::cerr << "Exception while parsing '" << path << "': " << e.what() << "\n";
          rc = 4;
          continue;
        }

        if (!ok) {
          std::cerr << "Failed to parse: " << path << "\n";
          rc = 4;
          continue;
        }

        if (printAst && root) {
          printAST(*root, astOpt);
        }
      }
      return rc;
    }

    // ---------------------------
    // Mode: DYNAMIC (grammar-led)
    // ---------------------------
    if (mode == "dynamic") {
      if (!res.count("syntax")) {
        std::cerr << "Error: --syntax <file> is required in --mode=dynamic.\n";
        return print_usage_and_exit(opts, 2);
      }
      const std::string syntaxFile = res["syntax"].as<std::string>();
      const std::vector<std::string> includeDirs =
          res.count("include") ? res["include"].as<std::vector<std::string>>() : std::vector<std::string>{};

      // Prepare TerminalCatalog for grammar→code terminals wiring
      buchar::syntax::TerminalCatalog termCatalog("TOK_");

      // Parse grammar
      buchar::syntax::SyntaxParser syn;
      syn.setTerminalCatalog(&termCatalog);
      syn.setVerbosity(verbosity);
      for (const auto& d : includeDirs) syn.addIncludePath(d);

      if (!syn.parseSyntaxFile(syntaxFile) || syn.getError() != 0) {
        std::cerr << "Failed to compile syntax grammar: " << syntaxFile << "\n";
        return 3;
      }

      // Initialize dynamic CodeParser
      buchar::parser::CodeParser codeParser(syn.getStartRule(), &termCatalog);
      codeParser.setVerbosity(verbosity);

      // Prepare pretty token names from the dynamic parser's spec
      buchar::lex::TokenNameIndex tokenNames(codeParser.spec());
      astOpt.tokenNames = &tokenNames;

      int rc = 0;
      for (const auto& path : files) {
        std::printf("\n-- parsing (dynamic): %s --\n", path.c_str());
        bool ok = false;
        try {
          ok = codeParser.parseCode(path);
        } catch (const std::exception& e) {
          std::cerr << "Exception while parsing '" << path << "': " << e.what() << "\n";
          rc = 4;
          continue;
        }

        if (!ok) {
          std::cerr << "Failed to parse: " << path << "\n";
          rc = 4;
          continue;
        }

        if (printAst) {
          if (const auto* r = codeParser.root()) {
            printAST(*r, astOpt);
          } else {
            std::cerr << "Note: parse succeeded but no AST root was produced.\n";
          }
        }
      }
      return rc;
    }

    std::cerr << "Error: unknown --mode value: " << mode << " (expected 'dynamic' or 'hardcoded')\n";
    return 2;
  }
};

std::unique_ptr<Subcommand> make_parse_command() {
  return std::make_unique<ParseCmd>();
}

} // namespace buchar::cli
