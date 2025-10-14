// =============================================
// File: src/tools/buchar/commands/lex_command.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include "lex_command.hpp"
#include "../cli/args.hpp"
#include "../cli/manifest_utils.hpp"

#include <cxxopts.hpp>
#include <iostream>
#include <fstream>
#include <string>
#include <vector>
#include <optional>
#include <filesystem>

// Lexer
#include <buchar/lexer/lexer_config.hpp>
#include <buchar/lexer/lexer_engine.hpp>
#include <buchar/lexer/token_names.hpp>
#include <buchar/lexer/token_print.hpp>

// Spec printer (your helper added earlier)
#include <buchar/lexer/lexer_specs_print.hpp>

// Syntax (for --mode=syntax and dynamic catalog)
#include <buchar/syntax/syntax_specs.hpp>     // makeSyntaxSpec()
#include <buchar/syntax/syntax_parser.hpp>
#include <buchar/syntax/terminal_catalog.hpp>

// Manifest JSON
#include <buchar/util/buchar_json_wrapper.hpp>

// Hardcoded provider(s)
#include <buchar/langs/buchar/interface/provider_hardcoded.hpp> // make_lexer_spec()

namespace fs = std::filesystem;

namespace {

using namespace buchar;

// ----- small utils -----
static int print_usage_and_exit(const cxxopts::Options& opts, int code = 0) {
  std::cout << opts.help() << "\n";
  return code;
}

static std::optional<nlohmann::json> load_manifest(const std::string& lang, std::string& err) {
  std::cout << "Info: loading manifest for language '" << lang << "' from the path 'languages/" << fs::path("languages") << "/manifest.json'\n";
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

// Map string token ids (for delimiters) to built-in TokenIds
static bool map_builtin_token(const std::string& s, buchar::lex::TokenId& out) {
  using namespace buchar::lex;
  if (s == "TK_STRING")     { out = TK_STRING;     return true; }
  if (s == "TK_BLOCKTEXT")  { out = TK_BLOCKTEXT;  return true; }
  if (s == "TK_IDENTIFIER") { out = TK_IDENTIFIER; return true; }
  if (s == "TK_NUMBER")     { out = TK_NUMBER;     return true; }
  if (s == "TK_EOF")        { out = TK_EOF;        return true; }
  if (s == "TK_INVALID")    { out = TK_INVALID;    return true; }
  return false;
}

} // namespace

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
      ("language", "Language name (required for --mode=hardcoded; also used to load manifest presets).",
                   cxxopts::value<std::string>())
      ("syntax",   "Syntax grammar file (required for --mode=dynamic).",
                   cxxopts::value<std::string>())
      ("I,include","Extra include directories (repeatable).",
                   cxxopts::value<std::vector<std::string>>()->default_value({}))
      ("L,languages-dir", "Root directory containing language folders", cxxopts::value<std::string>())
      ("print-specs", "Print the effective LexerSpec (summary, terminals, delimiters).", cxxopts::value<bool>()->default_value("false"))
      ("verbosity","Verbosity for dynamic grammar compilation (0..2).", cxxopts::value<int>()->default_value("0"))
      ("files",    "Files to tokenize (positional).", cxxopts::value<std::vector<std::string>>())
      ("h,help",   "Show help");

    opts.parse_positional({"files"});
    opts.positional_help("<files>...");
    opts.allow_unrecognised_options();

    auto ap = make_argv("buchardk lex", args);
    cxxopts::ParseResult res;
    try {
      res = opts.parse(ap.argc, ap.argv.data());
    } catch (const std::exception& e) {
      std::cerr << "Error parsing options: " << e.what() << "\n";
      return print_usage_and_exit(opts, 2);
    }
    if (res.count("help")) return print_usage_and_exit(opts, 0);

    const std::string mode    = res["mode"].as<std::string>();
    const int verbosity       = res["verbosity"].as<int>();
    const bool wantPrintSpecs = res["print-specs"].as<bool>();

    // Files to lex
    std::vector<std::string> files;
    if (res.count("files")) files = res["files"].as<std::vector<std::string>>();
    if (files.empty()) {
      std::cerr << "No input files. Provide at least one file to lex.\n";
      return print_usage_and_exit(opts, 1);
    }

    // Common spec we'll fill per mode
    buchar::lex::LexerSpec spec;

    // ---------------------
    // Mode: SYNTAX
    // ---------------------
    if (mode == "syntax") {
      spec = buchar::syntax::makeSyntaxSpec();
      // add CLI include dirs
      if (res.count("include")) {
        for (const auto& d : res["include"].as<std::vector<std::string>>())
          spec.includePaths.push_back(d);
      }
    }
    // ---------------------
    // Mode: HARDCODED
    // ---------------------
    else if (mode == "hardcoded") {
      // Language required (to pick provider)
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
      if (lang != "buchar") {
        std::cerr << "Unknown language: '" << lang << "'. Supported: buchar\n";
        return 2;
      }

      // The generated provider already bakes in manifest presets (flags, includePaths, delimiters)
      spec = ::buchar::langs::buchar::provider::make_lexer_spec();

      // add CLI include dirs on top
      if (res.count("include")) {
        for (const auto& d : res["include"].as<std::vector<std::string>>())
          spec.includePaths.push_back(d);
      }
    }
    // ---------------------
    // Mode: DYNAMIC
    // ---------------------
    else if (mode == "dynamic") {
      // Require grammar path
      if (!res.count("syntax")) {
        std::cerr << "Error: --syntax <file> is required for --mode=dynamic.\n";
        return print_usage_and_exit(opts, 2);
      }
      const std::string syntaxFile = res["syntax"].as<std::string>();

      // Language (to find manifest presets); optional, but recommended
      std::string lang;
      if (res.count("language")) lang = res["language"].as<std::string>();
#if defined(CXXOPTS__VERSION_MAJOR) && CXXOPTS__VERSION_MAJOR >= 3
      auto unmatched2 = res.unmatched();
      if (lang.empty() && !unmatched2.empty()) lang = unmatched2.front();
#endif

      // Build the terminal catalog using the grammar
      buchar::syntax::TerminalCatalog catalog("TOK_"); // keep same naming policy as parser
      buchar::syntax::SyntaxParser syn;
      syn.setTerminalCatalog(&catalog);
      syn.setVerbosity(verbosity);
      if (res.count("include")) {
        for (const auto& d : res["include"].as<std::vector<std::string>>())
          syn.addIncludePath(d);
      }
      if (!syn.parseSyntaxFile(syntaxFile) || syn.getError() != 0) {
        std::cerr << "Failed to compile syntax grammar: " << syntaxFile << "\n";
        return 3;
      }

      // Export terminals into spec (longest-first order; keyword heuristic)
      catalog.exportTo(spec, /*clearExisting=*/true);

      // Default knobs (will be overridden by manifest if present)
      spec.identifiersCaseSensitive = true;
      spec.skipCommentsToWhitespace = true;
      spec.handleDirectives         = true;

      // Apply manifest presets if we can load them
      if (!lang.empty()) {
        std::optional<std::filesystem::path> langRootOpt;
        if (res.count("languages-dir")) langRootOpt = res["languages-dir"].as<std::string>();

        std::string merr;
        auto mj = buchar::cli::paths::load_manifest_resolved(lang /* or languageArg */,
                                                            langRootOpt, merr);
        if (!mj) {
          std::cerr << "Warning: " << merr << " (continuing with default dynamic presets)\n";
        } else {
          //std::cerr << "Info: (loading manifest lexer presets)\n";
          const auto& M = *mj;
          const auto& Jgen   = J(M, "generator");
          const auto& Jlexer = JG(Jgen, "lexer");
          const auto& Jspec  = JG(Jlexer, "spec");
          if (!Jspec.is_null()) {
            if (Jspec.contains("identifiersCaseSensitive"))
              spec.identifiersCaseSensitive = B(JG(Jspec, "identifiersCaseSensitive"), spec.identifiersCaseSensitive);
            if (Jspec.contains("skipCommentsToWhitespace"))
              spec.skipCommentsToWhitespace = B(JG(Jspec, "skipCommentsToWhitespace"), spec.skipCommentsToWhitespace);
            if (Jspec.contains("handleDirectives"))
              spec.handleDirectives = B(JG(Jspec, "handleDirectives"), spec.handleDirectives);

            // includePaths from manifest
            if (Jspec.contains("includePaths")) {
              const auto& arr = JG(Jspec, "includePaths");
              if (arr.is_array()) for (const auto& e : arr) if (e.is_string())
                spec.includePaths.push_back(e.get<std::string>());
            }

            // delimiters from manifest
            if (Jspec.contains("delimiters")) {
              const auto& arr = JG(Jspec, "delimiters");
              if (arr.is_array()) {
                for (const auto& d : arr) {
                  if (!d.is_object()) continue;
                  buchar::lex::DelimiterDef dd;
                  // id can be number or known built-in symbol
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

                  //std::cout << "Info: adding delimiter from manifest: " << dd.name << " (" << dd.open << " ... " << dd.close << ")\n";
                  spec.delimiters.push_back(std::move(dd));
                }
              }
            }
          }
        }
      }

      // also add CLI include dirs (after manifest)
      if (res.count("include")) {
        for (const auto& d : res["include"].as<std::vector<std::string>>())
          spec.includePaths.push_back(d);
      }
    }
    else {
      std::cerr << "Unknown --mode value: " << mode << " (expected 'syntax', 'dynamic', or 'hardcoded')\n";
      return print_usage_and_exit(opts, 2);
    }

    // Optional spec print
    if (wantPrintSpecs) {
      buchar::lex::print::print_lexer_spec_all(spec, std::cout); // your helper prints summary + terminals + delimiters
      std::cout << "\n";
    }

    // Construct engine and push include paths
    buchar::lex::LexerEngine engine(spec);
    for (const auto& dir : spec.includePaths) engine.addIncludePath(dir);
    // (CLI -I were already appended into spec.includePaths above)

    // Cached token-name lookup (TerminalDef.name / DelimiterDef.name)
    buchar::lex::TokenNameIndex names(spec);

    int rc = 0;
    for (const auto& path : files) {
      std::printf("\n-- lexing (%s): %s --\n", mode.c_str(), path.c_str());
      if (!engine.setFileName(path)) {
        std::cerr << "Cannot open file: " << path << "\n";
        rc = 1;
        continue;
      }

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

std::unique_ptr<Subcommand> make_lex_command() { return std::make_unique<LexCmd>(); }

} // namespace buchar::cli
