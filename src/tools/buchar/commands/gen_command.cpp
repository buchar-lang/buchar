// =============================================
// File: src\tools\buchar\commands\gen_command.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include "gen_command.hpp"
#include "../cli/args.hpp"

#include <cxxopts.hpp>
#include <iostream>
#include <fstream>
#include <string>
#include <vector>
#include <optional>
#include <filesystem>
#include <cctype> // isalnum, toupper, tolower

#include <buchar/syntax/syntax_parser.hpp>         // SyntaxParser
#include <buchar/syntax/terminal_catalog.hpp>      // TerminalCatalog
#include <buchar/syntax/catalog_to_lexerspec.hpp>  // validate_catalog_basic(...)
#include <buchar/syntax/lexerspec_export.hpp>      // exportLexerSpecIni(...)
#include <buchar/cppgen/emit_lexer_spec.hpp>       // emit_lexer_spec_cpp(...)

// Parser generator wiring
#include <buchar/cppgen/emit_code_parser.hpp>      // emit_code_parser_scaffold(...)
#include <buchar/cppgen/emit_parser_rules.hpp>     // emit_parser_rules(...)
#include <buchar/cppgen/parser_ir.hpp>             // build_ir_program(...)
#include <buchar/cppgen/parser_ir_dump.hpp>        // dump_program(...)

namespace fs = std::filesystem;

namespace buchar::cli {

static int print_usage_and_exit(const cxxopts::Options& opts, int code = 0) {
  std::cout << opts.help() << "\n";
  return code;
}

static bool ensure_parent_dir(const std::string& path, std::string& err) {
  fs::path p(path);
  const auto dir = p.parent_path();
  if (dir.empty()) return true;
  std::error_code ec;
  if (fs::exists(dir)) return true;
  if (!fs::create_directories(dir, ec) && ec) {
    err = "Failed to create directory: " + dir.string() + " (" + ec.message() + ")";
    return false;
  }
  return true;
}

static bool ensure_dir(const std::string& dir, std::string& err) {
  if (dir.empty()) return true;
  std::error_code ec;
  if (fs::exists(dir)) return true;
  if (!fs::create_directories(dir, ec) && ec) {
    err = "Failed to create directory: " + dir + " (" + ec.message() + ")";
    return false;
  }
  return true;
}

class GenCmd final : public Subcommand {
public:
  const char* name() const override { return "gen"; }
  const char* help() const override { return "Generate artifacts (lexer and parser code) from grammar"; }

  int run(const std::vector<std::string>& args) override {
    if (args.empty()) {
      std::cerr << "Usage: buchar gen <subcommand> [options]\nSubcommands: lexer, parser\n";
      std::cerr << "Try: buchar gen lexer --help\n";
      std::cerr << "     buchar gen parser --help\n";
      return 0;
    }
    if (args.front() == "-h" || args.front() == "--help") {
      std::cerr << "Usage: buchar gen <subcommand> [options]\nSubcommands: lexer, parser\n";
      std::cerr << "Try: buchar gen lexer --help\n";
      std::cerr << "     buchar gen parser --help\n";
      return 0;
    }
    if (args.front() == "lexer") {
      return run_gen_lexer(std::vector<std::string>(args.begin() + 1, args.end()));
    }
    if (args.front() == "parser") {
      return run_gen_parser(std::vector<std::string>(args.begin() + 1, args.end()));
    }
    std::cerr << "Unknown subcommand for 'gen': " << args.front() << "\n";
    std::cerr << "Try: buchar gen lexer --help\n";
    std::cerr << "     buchar gen parser --help\n";
    return 2;
  }

private:
  // ----------------------------- LEXER GENERATOR -----------------------------
  int run_gen_lexer(const std::vector<std::string>& args) {
    cxxopts::Options opts("buchar gen lexer", "Generate C++ LexerSpec (+ enum) from grammar");
    opts.add_options()
      ("grammar",        "Path to .syn file (required)",                 cxxopts::value<std::string>())
      ("I,include",      "Include path (repeatable)",                    cxxopts::value<std::vector<std::string>>())
      ("out-cpp",        "Output .cpp path",                             cxxopts::value<std::string>()->default_value("out/generated/lexer/lexspec.cpp"))
      ("out-hpp",        "Also emit a header (.hpp) with include guards",cxxopts::value<std::string>()->default_value(""))
      ("export-ini",     "Also export an INI snapshot of the LexerSpec", cxxopts::value<std::string>()->default_value(""))
      ("ns",             "Target namespace",                             cxxopts::value<std::string>()->default_value("buchar::cppgen::lexspec"))
      ("func",           "Factory function name",                        cxxopts::value<std::string>()->default_value("makeCodeLexerSpec"))
      ("header-guard",   "Header include guard symbol",                  cxxopts::value<std::string>()->default_value("BUCHAR_CPPGEN_LEXSPEC_HPP"))
      ("enum-prefix",    "Enum constant prefix (e.g., TK_, TOK_)",       cxxopts::value<std::string>()->default_value("TK_"))
      ("ids-base",       "First auto-assigned TokenId",                  cxxopts::value<int>()->default_value("1000"))
      ("ident-case",     "identifiersCaseSensitive (0|1)",               cxxopts::value<int>()->default_value("1"))
      ("emit-banner",    "Include provenance banner in .cpp (0|1)",      cxxopts::value<int>()->default_value("1"))
      ("validate-only",  "Parse and validate only; do not write files",  cxxopts::value<bool>()->default_value("false"))
      ("fail-on-warnings","Treat validation warnings as errors",         cxxopts::value<bool>()->default_value("false"))
      ("stdout",         "Write the generated .cpp to stdout (skip header)", cxxopts::value<bool>()->default_value("false"))
      ("print",          "Print syntax rules",                           cxxopts::value<bool>()->default_value("false"))
      ("printcode",      "Print AST Assembler code in nodes",            cxxopts::value<bool>()->default_value("false"))
      ("verbosity",      "Set verbosity level (0-2)",                    cxxopts::value<int>()->default_value("0"))
      ("h,help",         "Show help");

    auto ap = make_argv("buchar gen lexer", args);

    cxxopts::ParseResult res;
    try {
      res = opts.parse(ap.argc, ap.argv.data());
    } catch (const std::exception& e) {
      std::cerr << "Error parsing options: " << e.what() << "\n";
      return print_usage_and_exit(opts, 2);
    }
    if (res.count("help")) return print_usage_and_exit(opts, 0);

    std::string grammar;
    if (res.count("grammar")) grammar = res["grammar"].as<std::string>();
#if defined(CXXOPTS__VERSION_MAJOR) && CXXOPTS__VERSION_MAJOR >= 3
    auto unmatched = res.unmatched();
    if (grammar.empty() && !unmatched.empty()) grammar = unmatched.front();
#endif
    if (grammar.empty()) {
      std::cerr << "No grammar file specified.\n";
      return print_usage_and_exit(opts, 1);
    }

    const auto includes     = res.count("include") ? res["include"].as<std::vector<std::string>>() : std::vector<std::string>{};
    const std::string out_cpp    = res["out-cpp"].as<std::string>();
    const std::string out_hpp    = res["out-hpp"].as<std::string>();
    const std::string export_ini = res["export-ini"].as<std::string>();
    const std::string ns         = res["ns"].as<std::string>();
    const std::string func       = res["func"].as<std::string>();
    const std::string guard      = res["header-guard"].as<std::string>();
    const std::string enum_prefix= res["enum-prefix"].as<std::string>();
    const int  ids_base          = res["ids-base"].as<int>();
    const bool ident_case        = (res["ident-case"].as<int>() != 0);
    const bool emit_banner       = (res["emit-banner"].as<int>() != 0);
    const bool validate_only     = res["validate-only"].as<bool>();
    const bool fail_on_warnings  = res["fail-on-warnings"].as<bool>();
    const bool to_stdout         = res["stdout"].as<bool>();
    const bool print_rules       = res["print"].as<bool>();
    const bool print_code        = res["printcode"].as<bool>();
    const int  verbosity         = res["verbosity"].as<int>();

    // Parse grammar → TerminalCatalog via SyntaxParser (sink)
    buchar::syntax::TerminalCatalog catalog;
    catalog.setTokenNamePrefix(enum_prefix);
    {
      buchar::syntax::SyntaxParser parser;
      parser.setTerminalCatalog(&catalog);
      if (res.count("include")) {
        for (const auto& dir : includes) parser.addIncludePath(dir);
      }
      parser.setVerbosity(verbosity);
      parser.setPrintCode(print_code);
      if (!parser.parseSyntaxFile(grammar)) {
        std::cerr << "Failed to parse grammar '" << grammar << "': " << parser.getError() << "\n";
        return 1; // grammar/file error
      }
      parser.setTerminalCatalog(nullptr); // avoid accidental reuse
      if (print_rules) {
        parser.printSyntax();
      }
    }

    // Basic validation (empty spelling, duplicate explicit IDs)
    std::vector<buchar::lex::ValidationIssue> issues;
    (void)buchar::lex::validate_catalog_basic(catalog, issues);

    bool hasErr = false, hasWarn = false;
    for (const auto& v : issues) {
      if (v.kind == buchar::lex::ValidationIssue::Kind::Error) hasErr = true; else hasWarn = true;
      std::cerr << (v.kind == buchar::lex::ValidationIssue::Kind::Error ? "error: " : "warning: ")
                << v.message << "\n";
    }
    if (hasErr) return 2;
    if (fail_on_warnings && hasWarn) return 2;

    if (validate_only) {
      std::cout << "Validation OK.\n";
      return 0;
    }

    // Codegen (enum + factory)
    buchar::cppgen::lexspec::GenOptions opt;
    opt.ns                       = ns;
    opt.func_name                = func;
    opt.header_guard             = guard;
    opt.enum_prefix              = enum_prefix;   // --enum-prefix
    opt.ids_base                 = ids_base;
    opt.emit_banner              = emit_banner;
    opt.identifiersCaseSensitive = ident_case;
    opt.fail_on_warnings         = fail_on_warnings;

    // Ensure dirs and emit
    std::string e1, e2;
    if (!to_stdout) {
      if (!ensure_parent_dir(out_cpp, e1)) { std::cerr << "Failed to prepare output dir for " << out_cpp << ": " << e1 << "\n"; return 3; }
      if (!out_hpp.empty() && !ensure_parent_dir(out_hpp, e2)) { std::cerr << "Failed to prepare output dir for " << out_hpp << ": " << e2 << "\n"; return 3; }
    }

    std::string genErr;
    if (to_stdout) {
      fs::path tmp = fs::temp_directory_path() / "buchar_gen_lexspec.cpp";
      if (!buchar::cppgen::lexspec::emit_lexer_spec_cpp(catalog, opt, tmp.string(), /*hpp*/"", &genErr)) {
        std::cerr << genErr << "\n"; return 3;
      }
      std::ifstream in(tmp, std::ios::binary);
      std::cout << in.rdbuf();
    } else {
      if (!buchar::cppgen::lexspec::emit_lexer_spec_cpp(catalog, opt, out_cpp, out_hpp, &genErr)) {
        std::cerr << genErr << "\n"; return 3;
      }
    }

    // Optional INI export
    if (!export_ini.empty()) {
      std::string perr;
      if (!ensure_parent_dir(export_ini, perr)) {
        std::cerr << "Failed to prepare output dir for " << export_ini << ": " << perr << "\n";
        return 3;
      }
      if (!buchar::syntax::exportLexerSpecIni(catalog, export_ini, ids_base, ident_case, &perr)) {
        std::cerr << "Failed to write INI '" << export_ini << "': " << perr << "\n";
        return 3;
      }
    }

    return 0;
  }

private:
  // ----------------------- NEW: generator for hard-coded CodeParser -----------------------
  static std::string to_pascal(const std::string& stem) {
    std::string out; out.reserve(stem.size()+8);
    bool up = true;
    for (unsigned char c : stem) {
      if (!std::isalnum(c)) { up = true; continue; }
      if (up) { out.push_back((char)std::toupper(c)); up = false; }
      else    { out.push_back((char)std::tolower(c)); }
    }
    if (out.empty()) return "Grammar";
    return out;
  }

  int run_gen_parser(const std::vector<std::string>& args) {
    cxxopts::Options opts("buchar gen parser", "Generate hard-coded C++ CodeParser (scaffold + rule code) from grammar");
    opts.add_options()
      // inputs & basic behavior
      ("grammar",          "Path to .syn file (required)",                cxxopts::value<std::string>())
      ("I,include",        "Include path (repeatable)",                   cxxopts::value<std::vector<std::string>>())
      ("ns",               "Target C++ namespace",                        cxxopts::value<std::string>()->default_value("buchar::generated"))
      ("class",            "Parser class name (default: <GrammarStem>Parser)", cxxopts::value<std::string>()->default_value(""))
      ("token-prefix",     "Token constant prefix in tokens header",      cxxopts::value<std::string>()->default_value("TOK_"))
      ("deterministic",    "Deterministic emission order (0|1)",          cxxopts::value<int>()->default_value("1"))
      // scaffold outputs
      ("out-parser-hpp",   "Output header path for parser class",         cxxopts::value<std::string>()->default_value(""))
      ("out-parser-cpp",   "Output source path for parser class",         cxxopts::value<std::string>()->default_value(""))
      ("out-tokens-hpp",   "Optional tokens header (empty to skip)",      cxxopts::value<std::string>()->default_value(""))
      // IR dump
      ("print",            "Print compiled syntax rules",                 cxxopts::value<bool>()->default_value("false"))
      ("printcode",        "Print inline assembler snippets",             cxxopts::value<bool>()->default_value("false"))
      ("dump-ir",          "Dump IR to stdout (before codegen)",          cxxopts::value<bool>()->default_value("false"))
      ("dump-ir-by-source","Group IR by source .syn file (default on)",   cxxopts::value<bool>()->default_value("true"))
      ("dump-ir-show-code","Include node code snippets in IR dump",       cxxopts::value<bool>()->default_value("false"))
      ("dump-ir-max-len",  "Max chars for code snippet",                  cxxopts::value<int>()->default_value("80"))
      ("dump-only",        "Dump IR and exit (skip code emission)",       cxxopts::value<bool>()->default_value("false"))
      // rule code emission
      ("out-dir",          "Output directory for rule code shards/TU",    cxxopts::value<std::string>()->default_value("out/generated/parser"))
      ("split",            "Split mode: single | per-source",             cxxopts::value<std::string>()->default_value("per-source"))
      ("rules-subdir",     "Subfolder for per-rule .inc files",           cxxopts::value<std::string>()->default_value("rules"))
      ("emit-banner",      "Include banner comments (0|1)",               cxxopts::value<int>()->default_value("1"))
      ("header",           "Public header name included by shards",       cxxopts::value<std::string>()->default_value("GeneratedParser.hpp"))
      ("common-header",    "Common helpers header name",                  cxxopts::value<std::string>()->default_value("GeneratedParser_common.hpp"))
      // misc
      ("verbosity",        "Verbosity (0-2)",                             cxxopts::value<int>()->default_value("0"))
      ("h,help",           "Show help");

    auto ap = make_argv("buchar gen parser", args);

    cxxopts::ParseResult res;
    try {
      res = opts.parse(ap.argc, ap.argv.data());
    } catch (const std::exception& e) {
      std::cerr << "Error parsing options: " << e.what() << "\n";
      return print_usage_and_exit(opts, 2);
    }
    if (res.count("help")) return print_usage_and_exit(opts, 0);

    // Resolve grammar file: --grammar wins; otherwise first unmatched positional
    std::string grammar;
    if (res.count("grammar")) grammar = res["grammar"].as<std::string>();
#if defined(CXXOPTS__VERSION_MAJOR) && CXXOPTS__VERSION_MAJOR >= 3
    auto unmatched = res.unmatched();
    if (grammar.empty() && !unmatched.empty()) grammar = unmatched.front();
#endif
    if (grammar.empty()) {
      std::cerr << "No grammar file specified.\n";
      return print_usage_and_exit(opts, 1);
    }

    // Grab options
    const auto includes   = res.count("include") ? res["include"].as<std::vector<std::string>>() : std::vector<std::string>{};
    const std::string ns  = res["ns"].as<std::string>();
    const std::string cls = res["class"].as<std::string>();
    const std::string tokenPref = res["token-prefix"].as<std::string>();
    const bool deterministic = (res["deterministic"].as<int>() != 0);
    const bool print_rules = res["print"].as<bool>();
    const bool print_code  = res["printcode"].as<bool>();
    const int  verbosity   = res["verbosity"].as<int>();

    // Derive sensible defaults
    const std::string stem = fs::path(grammar).stem().string();
    const std::string className = cls.empty() ? (to_pascal(stem) + "Parser") : cls;

    std::string out_parser_hpp = res["out-parser-hpp"].as<std::string>();
    std::string out_parser_cpp = res["out-parser-cpp"].as<std::string>();
    std::string out_tokens_hpp = res["out-tokens-hpp"].as<std::string>();

    if (out_parser_hpp.empty())
      out_parser_hpp = (fs::path("include") / "buchar" / "generated" / (className + ".hpp")).string();
    if (out_parser_cpp.empty())
      out_parser_cpp = (fs::path("src") / "generated" / (className + ".cpp")).string();

    // If user did not pass the flag at all or left it empty, auto-emit tokens header;
    // to skip, they must pass --out-tokens-hpp=""
    if (!res.count("out-tokens-hpp") || out_tokens_hpp.empty())
      out_tokens_hpp = (fs::path("include") / "buchar" / "generated" / (stem + "_tokens.hpp")).string();

    // Parse grammar
    buchar::syntax::TerminalCatalog catalog;
    catalog.setTokenNamePrefix(tokenPref);

    buchar::syntax::SyntaxParser parser;
    parser.setTerminalCatalog(&catalog);
    for (const auto& dir : includes) parser.addIncludePath(dir);
    parser.setVerbosity(verbosity);
    parser.setPrintCode(print_code);

    if (!parser.parseSyntaxFile(grammar)) {
      std::cerr << "Failed to parse grammar '" << grammar << "': " << parser.getError() << "\n";
      return 1;
    }
    if (print_rules) parser.printSyntax();

    const auto& startRule = parser.getStartRule();
    if (!startRule) {
      std::cerr << "Internal: start rule is null.\n";
      return 1;
    }

    // Build IR program (uses TNode origins to preserve per-source factoring)
    auto irProg = buchar::cppgen::parserir::build_ir_program(startRule.get());

    // Optional IR dump
    const bool dumpIR          = res["dump-ir"].as<bool>();
    const bool dumpBySource    = res["dump-ir-by-source"].as<bool>();
    const bool dumpShowCode    = res["dump-ir-show-code"].as<bool>();
    const int  dumpMaxLen      = res["dump-ir-max-len"].as<int>();
    const bool dumpOnly        = res["dump-only"].as<bool>();

    if (dumpIR || dumpOnly) {
      buchar::cppgen::parserir::DumpOptions dopt;
      dopt.groupBySource = dumpBySource;
      dopt.showCode      = dumpShowCode;
      dopt.codeSnippetMax= dumpMaxLen > 0 ? static_cast<std::size_t>(dumpMaxLen) : 80;
      buchar::cppgen::parserir::dump_program(irProg, std::cout, dopt);
      std::cout.flush();
      if (dumpOnly) return 0;
    }

    // Ensure scaffold output directories exist
    std::string e;
    if (!ensure_parent_dir(out_parser_hpp, e)) { std::cerr << e << "\n"; return 3; }
    if (!ensure_parent_dir(out_parser_cpp, e)) { std::cerr << e << "\n"; return 3; }
    if (!out_tokens_hpp.empty() && !ensure_parent_dir(out_tokens_hpp, e)) { std::cerr << e << "\n"; return 3; }

    // Emit scaffold
    try {
      buchar::cppgen::CodeParserGenOptions opt;
      opt.grammarName        = stem;
      opt.className          = className;
      opt.targetNamespace    = ns;
      opt.tokensHeaderPath   = out_tokens_hpp;              // empty => skip
      opt.parserHeaderPath   = out_parser_hpp;
      opt.parserSourcePath   = out_parser_cpp;
      opt.tokenNamePrefix    = tokenPref;
      opt.deterministicOrder = deterministic;

      buchar::cppgen::emit_code_parser_scaffold(startRule, catalog, opt);
    } catch (const std::exception& ex) {
      std::cerr << "Generation failed: " << ex.what() << "\n";
      return 3;
    }

    std::cout << "Generated scaffold:\n  " << out_parser_hpp << "\n  " << out_parser_cpp << "\n";
    if (!out_tokens_hpp.empty()) std::cout << "  " << out_tokens_hpp << "\n";

    // Emit rule bodies
    buchar::cppgen::parsergen::ParserRuleGenOptions popt;
    popt.out_dir            = res["out-dir"].as<std::string>();
    popt.rules_subdir       = res["rules-subdir"].as<std::string>();
    popt.ns                 = ns;
    popt.cls                = className; // <-- use resolved className, not raw res["class"]
    popt.header_name        = res["header"].as<std::string>();
    popt.common_header_name = res["common-header"].as<std::string>();
    const auto splitStr     = res["split"].as<std::string>();
    popt.split              = (splitStr == "single")
                              ? buchar::cppgen::parsergen::ParserRuleGenOptions::SplitMode::SingleTU
                              : buchar::cppgen::parsergen::ParserRuleGenOptions::SplitMode::PerSource;
    popt.emit_banner        = (res["emit-banner"].as<int>() != 0);

    // Ensure rule emission directories (top-level out-dir and nested rules-subdir) exist
    if (!ensure_dir(popt.out_dir, e)) { std::cerr << e << "\n"; return 3; }
    if (!popt.rules_subdir.empty() && popt.rules_subdir != "." ) {
      const std::string rulesDir = (fs::path(popt.out_dir) / popt.rules_subdir).string();
      if (!ensure_dir(rulesDir, e)) { std::cerr << e << "\n"; return 3; }
    }

    std::string genErr;
    if (!buchar::cppgen::parsergen::emit_parser_rules(irProg, popt, &genErr)) {
      std::cerr << "parser codegen error: " << genErr << "\n";
      return 3;
    }

    std::cout << "Generated rule code under: " << popt.out_dir << "\n";
    return 0;
  }
};

std::unique_ptr<Subcommand> make_gen_command() { return std::make_unique<GenCmd>(); }

} // namespace buchar::cli
