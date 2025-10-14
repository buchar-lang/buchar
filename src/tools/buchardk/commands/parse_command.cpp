// =============================================
// File: src/tools/buchar/commands/parse_command.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include "parse_command.hpp"
#include "../cli/args.hpp"
#include "../cli/manifest_utils.hpp"
#include <buchar/cli/subcommand.hpp>

#include <cxxopts.hpp>
#include <iostream>
#include <string>
#include <vector>
#include <filesystem>

// Lexer printing
#include <buchar/lexer/lexer_specs_print.hpp>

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

// Manifest utils
#include <buchar/util/buchar_json_wrapper.hpp>

namespace {
  namespace fs = std::filesystem;
  static std::optional<nlohmann::json> load_manifest(const std::string& lang, std::string& err) {
    fs::path manifest = fs::path("languages") / lang / "manifest.json";
    std::ifstream in(manifest, std::ios::binary);
    if (!in) { err = "Cannot open manifest: " + manifest.string(); return std::nullopt; }
    try {
      nlohmann::json j; in >> j; return j;
    } catch (const std::exception& e) {
      err = std::string("Invalid JSON in manifest: ") + e.what();
      return std::nullopt;
    }
  }

  // Helpers like in gen_command.cpp
  static const nlohmann::json& J(const nlohmann::json& M, const char* key) {
    static nlohmann::json empty;
   if (!M.contains(key)) return empty; return M.at(key);
  }
  static const nlohmann::json& JG(const nlohmann::json& obj, const char* key) {
    static nlohmann::json empty;
    if (!obj.contains(key)) return empty; return obj.at(key);
  }
  static std::string S(const nlohmann::json& v, const char* def=""){ return v.is_string() ? v.get<std::string>() : std::string(def); }
  static bool B(const nlohmann::json& v, bool def=false){ return v.is_boolean() ? v.get<bool>() : def; }
  static int  I(const nlohmann::json& v, int def=0){ return v.is_number_integer() ? v.get<int>() : def; }

  // Map string token ids to built-ins for dynamic mode (subset; extend if needed)
  static bool map_builtin_token(const std::string& s, ::buchar::lex::TokenId& out) {
    using namespace buchar::lex;
    if (s == "TK_STRING")    { out = TK_STRING;    return true; }
    if (s == "TK_BLOCKTEXT") { out = TK_BLOCKTEXT; return true; }
    if (s == "TK_IDENTIFIER"){ out = TK_IDENTIFIER;return true; }
    if (s == "TK_NUMBER")    { out = TK_NUMBER;    return true; }
    if (s == "TK_EOF")       { out = TK_EOF;       return true; }
    if (s == "TK_INVALID")   { out = TK_INVALID;   return true; }
    return false;
  }
}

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
    cxxopts::Options opts("buchardk parse", "Parse program files and print ASTs.");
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
      ("L,languages-dir", "Root directory containing language folders", cxxopts::value<std::string>())                   
      // output
      ("print-syntax", "Print compiled syntax rules (only in --mode=dynamic).",               
                    cxxopts::value<bool>()->default_value("false"))
      ("print-syntax-code", "Print inline assembler snippets (only in --mode=dynamic).",
                    cxxopts::value<bool>()->default_value("false"))
      ("print-ast","Print AST for each successfully parsed program.",
                    cxxopts::value<bool>()->default_value("true"))
      ("print-specs", "Print the effective LexerSpec (summary, terminals, delimiters).", 
                    cxxopts::value<bool>()->default_value("false"))
      ("verbosity","Verbosity (0..2).",
                    cxxopts::value<int>()->default_value("0"))
      // positional files
      ("files",    "Program files to parse (positional).",
                    cxxopts::value<std::vector<std::string>>())
      ("h,help",   "Show help");

    opts.parse_positional({"files"});
    opts.positional_help("<program_files>...");
    opts.allow_unrecognised_options();

    auto ap = make_argv("buchardk parse", args);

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
    const bool wantPrintSpecs = res["print-specs"].as<bool>();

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

      // Optional spec print
      if (wantPrintSpecs) {
        buchar::lex::print::print_lexer_spec_all(spec, std::cout); // your helper prints summary + terminals + delimiters
        std::cout << "\n";
      } 

      // Parse each file
      int rc = 0;
      for (const auto& path : files) {
        std::printf("\n-- parsing (hardcoded): %s --\n", path.c_str());
        std::unique_ptr<::buchar::ast::BaseASTNode> root;
        bool ok = false;
        try {
          //ok = ::buchar::langs::buchar::provider::parse_file(path, root);
          ok = ::buchar::langs::buchar::provider::parse_file(path, root, spec);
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

      const bool wantPrintRules = res["print-syntax"].as<bool>();
      const bool wantPrintCode  = res["print-syntax-code"].as<bool>();
      const std::string syntaxFile = res["syntax"].as<std::string>();
      const std::vector<std::string> includeDirs =
          res.count("include") ? res["include"].as<std::vector<std::string>>() : std::vector<std::string>{};

      // Prepare TerminalCatalog for grammar→code terminals wiring
      buchar::syntax::TerminalCatalog termCatalog("TOK_");

      // Parse grammar
      buchar::syntax::SyntaxParser syn;
      syn.setTerminalCatalog(&termCatalog);
      syn.setVerbosity(verbosity);
      syn.setPrintCode(wantPrintCode);
      for (const auto& d : includeDirs) syn.addIncludePath(d);

      if (!syn.parseSyntaxFile(syntaxFile) || syn.getError() != 0) {
        std::cerr << "Failed to compile syntax grammar: " << syntaxFile << "\n";
        return 3;
      }
      if (wantPrintRules) syn.printSyntax();

      // Initialize dynamic CodeParser
      buchar::parser::CodeParser codeParser(syn.getStartRule(), &termCatalog);
      codeParser.setVerbosity(verbosity);

      // -------- Apply manifest-driven lexer presets (match hardcoded behavior) ----
      // Load manifest for the language
      std::optional<std::filesystem::path> langRootOpt;
      if (res.count("languages-dir")) langRootOpt = res["languages-dir"].as<std::string>();

      std::string merr;
      auto mj = buchar::cli::paths::load_manifest_resolved(lang /* or languageArg */,
                                                          langRootOpt, merr);
      if (!mj) {
        std::cerr << "Warning: " << merr << " (continuing with default dynamic presets)\n";
      } else {
        const auto& M = *mj;
        const auto& Jgen   = J(M, "generator");
        const auto& Jlexer = JG(Jgen, "lexer");
        const auto& Jspec  = JG(Jlexer, "spec");
        if (!Jspec.is_null()) {
          buchar::parser::CodeParser::SpecPresets presets;
          // Allow ident.CS override here too; default was true previously
          if (Jspec.contains("identifiersCaseSensitive"))
            presets.identifiersCaseSensitive = B(JG(Jspec, "identifiersCaseSensitive"), true);
          presets.skipCommentsToWhitespace = B(JG(Jspec, "skipCommentsToWhitespace"), true);
          presets.handleDirectives         = B(JG(Jspec, "handleDirectives"), true);
          // includePaths
          if (Jspec.contains("includePaths")) {
            const auto& arr = JG(Jspec, "includePaths");
            if (arr.is_array()) for (const auto& e : arr) if (e.is_string()) presets.includePaths.push_back(e.get<std::string>());
          }
          // delimiters
          if (Jspec.contains("delimiters")) {
            const auto& arr = JG(Jspec, "delimiters");
            if (arr.is_array()) {
              for (const auto& d : arr) {
                if (!d.is_object()) continue;
                buchar::lex::DelimiterDef dd;
                // id: string (known built-in) or number
                if (d.contains("id")) {
                  if (d["id"].is_number_integer()) {
                    dd.id = static_cast<buchar::lex::TokenId>(d["id"].get<int>());
                  } else if (d["id"].is_string()) {
                    const std::string sym = d["id"].get<std::string>();
                    if (!map_builtin_token(sym, dd.id)) {
                      std::cerr << "Warning: unknown delimiter id '" << sym << "' in manifest for dynamic mode; skipping this delimiter.\n";
                      continue;
                    }
                  }
                }
                if (d.contains("name")  && d["name"].is_string())  dd.name  = d["name"].get<std::string>();
                if (d.contains("open")  && d["open"].is_string())  dd.open  = d["open"].get<std::string>();
                if (d.contains("close") && d["close"].is_string()) dd.close = d["close"].get<std::string>();
                if (d.contains("isComment"))     dd.isComment     = B(d["isComment"],     dd.isComment);
                if (d.contains("allowNesting"))  dd.allowNesting  = B(d["allowNesting"],  dd.allowNesting);
                if (d.contains("includeDelims")) dd.includeDelims = B(d["includeDelims"], dd.includeDelims);
                if (d.contains("allowEscapes"))  dd.allowEscapes  = B(d["allowEscapes"],  dd.allowEscapes);
                presets.delimiters.push_back(std::move(dd));
              }
            }
          }
          codeParser.applyLexerPresets(presets);
        }
      }

      // Optional spec print
      if (wantPrintSpecs) {
        buchar::lex::print::print_lexer_spec_all(codeParser.spec(), std::cout); // your helper prints summary + terminals + delimiters
        std::cout << "\n";
      }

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
