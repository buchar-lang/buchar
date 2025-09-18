// =============================================
// File: src\tools\buchar\commands\parse_command.cpp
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
#include <unordered_set>

// Buchar modules
#include <buchar/syntax/syntax_parser.hpp>
#include <buchar/syntax/terminal_catalog.hpp>
#include <buchar/lexer/token_names.hpp>
#include <buchar/parser/code_parser.hpp>          // dynamic CodeParser
#include <buchar/ast/ast_node_print.hpp>
#include <buchar/ast/ast_arithmetic.hpp>          // sample nodes used by your grammars
#include <buchar/ast/ast_node_factory.hpp>

namespace buchar::cli {

static int print_usage_and_exit(const cxxopts::Options& opts, int code = 0) {
  std::cout << opts.help() << "\n";
  return code;
}

class ParseCmd final : public Subcommand {
public:
  const char* name() const override { return "parse"; }
  const char* help() const override { return "Parse code using a dynamic (grammar-driven) or hard-coded parser."; }

  int run(const std::vector<std::string>& args) override {
    cxxopts::Options opts("buchar parse", "Parse code files with a syntax grammar (dynamic) or a future hard-coded parser.");
    opts.add_options()
      ("m,mode", "Parser mode: 'dynamic' (requires --syntax) or 'hardcoded' (not yet implemented).",
                 cxxopts::value<std::string>()->default_value("dynamic"))
      ("s,syntax", "Syntax grammar file (required for --mode=dynamic).",
                 cxxopts::value<std::string>())
      ("print-syntax", "Print compiled syntax rules (graph of rules).",
                 cxxopts::value<bool>()->default_value("false"))
      ("print-ast", "Print AST for each successfully parsed program (ignored in --syntax-only).",
                 cxxopts::value<bool>()->default_value("true"))
      ("syntax-only", "Compile/validate grammar only; do not parse programs / build ASTs.",
                 cxxopts::value<bool>()->default_value("false"))
      ("printcode", "Include inline code blocks in syntax printout.",
                 cxxopts::value<bool>()->default_value("false"))
      ("copy", "Echo program source lines while parsing code (for debugging).",
                 cxxopts::value<bool>()->default_value("false"))
      ("v,verbosity", "Verbosity level (0..2).",
                 cxxopts::value<int>()->default_value("0"))
      ("files", "Program files to parse (positional).",
                 cxxopts::value<std::vector<std::string>>())
      ("h,help", "Show help");

    // Positional args are program files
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

    // Read options
    const std::string mode         = res["mode"].as<std::string>();
    const bool        printSyntax  = res["print-syntax"].as<bool>();
    const bool        printAst     = res["print-ast"].as<bool>();
    const bool        syntaxOnly   = res["syntax-only"].as<bool>();
    const bool        printCode    = res["printcode"].as<bool>();
    const bool        copySources  = res["copy"].as<bool>();
    const int         verbosity    = res["verbosity"].as<int>();

    std::vector<std::string> files;
    if (res.count("files")) files = res["files"].as<std::vector<std::string>>();

    // Register AST nodes used by grammars (adjust for your project)
    buchar::ast::ASTNodeFactory::setCaseSensitive(false);
    buchar::ast::registerArithmeticNodes();

    // Mode switch
    if (mode == "hardcoded") {
      std::cerr << "Error: --mode=hardcoded is not implemented yet.\n";
      return 2;
    }

    if (mode != "dynamic") {
      std::cerr << "Error: unknown --mode value: " << mode << "\n";
      return print_usage_and_exit(opts, 2);
    }

    // --- Dynamic mode: requires --syntax
    if (!res.count("syntax")) {
      std::cerr << "Error: --syntax <file> is required in --mode=dynamic.\n";
      return print_usage_and_exit(opts, 2);
    }
    const std::string syntaxFile = res["syntax"].as<std::string>();

    // Prepare TerminalCatalog for grammar→code terminals wiring
    buchar::syntax::TerminalCatalog termCatalog("TK_");

    // Parse grammar
    buchar::syntax::SyntaxParser syn;
    syn.setTerminalCatalog(&termCatalog);
    syn.setVerbosity(verbosity);
    syn.setPrintCode(printCode);

    if (!syn.parseSyntaxFile(syntaxFile) || syn.getError() != 0) {
      std::cerr << "Failed to compile syntax grammar: " << syntaxFile << "\n";
      return 3;
    }

    if (printSyntax) {
      syn.printSyntax();
    }

    if (syntaxOnly) {
      // Grammar validated/printed; done.
      return 0;
    }

    // Initialize code parser (dynamic)
    buchar::parser::CodeParser codeParser(syn.getStartRule(), &termCatalog);
    codeParser.setVerbosity(verbosity);
    codeParser.setCopySources(copySources);

    // AST printer
    buchar::ast::ASTPrintOptions astOpt;
    astOpt.print = [](std::string_view line) {
      std::printf("%.*s\n", (int)line.size(), line.data());
    };

    // No files? Nothing further to do.
    if (files.empty()) {
      // Quiet success: grammar compiled, no programs to parse.
      return 0;
    }

    // Parse each program file
    int rc = 0;
    for (const auto& path : files) {
      std::printf("\n-- parsing: %s --\n", path.c_str());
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
        rc = 4; // keep going, but remember failure
        continue;
      }

      if (printAst) {
        if (const auto* r = codeParser.root()) {
          // Cached token-name lookup (TerminalDef.name / DelimiterDef.name)
          buchar::lex::TokenNameIndex names(codeParser.spec());
          astOpt.tokenNames = &names;

          printAST(*r, astOpt);
        } else {
          std::cerr << "Note: parse succeeded but no AST root was produced.\n";
        }
      }
    }

    return rc;
  }
};

std::unique_ptr<Subcommand> make_parse_command() {
  return std::make_unique<ParseCmd>();
}

} // namespace buchar::cli
