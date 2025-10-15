// =============================================
// File: src/tools/buchar/commands/gen_command.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include "gen_command.hpp"
#include "../cli/args.hpp"
#include <buchar/cli/manifest_utils.hpp>

#include <cxxopts.hpp>
#include <iostream>
#include <fstream>
#include <string>
#include <vector>
#include <optional>
#include <filesystem>
#include <cctype>
#include <unordered_map>

#include <buchar/util/buchar_json_wrapper.hpp>   // nlohmann::json wrapper

#include <buchar/syntax/syntax_parser.hpp>
#include <buchar/syntax/terminal_catalog.hpp>
#include <buchar/syntax/catalog_to_lexerspec.hpp>
#include <buchar/syntax/lexerspec_export.hpp>
#include <buchar/cppgen/emit_lexer_spec.hpp>

#include <buchar/cppgen/emit_code_parser.hpp>
#include <buchar/cppgen/emit_parser_rules.hpp>
#include <buchar/cppgen/parser_ir.hpp>
#include <buchar/cppgen/parser_ir_dump.hpp>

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

// Reset a directory: remove it if present, then recreate it.
// Returns true on success, puts a message into *err on failure.
static bool reset_dir(const fs::path& dir, std::string* err = nullptr, bool quiet = false) {
  std::error_code ec;
  if (!quiet) std::cout << "Resetting directory: " << dir.string() << "\n";
  fs::remove_all(dir, ec); // ignore if missing
  if (ec) {
    if (err) *err = "Failed to remove '" + dir.string() + "': " + ec.message();
    return false;
  }
  ec.clear();
  fs::create_directories(dir, ec);
  if (ec) {
    if (err) *err = "Failed to create '" + dir.string() + "': " + ec.message();
    return false;
  }
  return true;
}

// Replace ${outRoot} occurrences
static std::string substitute_outroot(std::string s, const std::string& outRoot) {
  const std::string key = "${outRoot}";
  std::string out;
  out.reserve(s.size() + outRoot.size());
  std::size_t pos = 0, prev = 0;
  while ((pos = s.find(key, prev)) != std::string::npos) {
    out.append(s, prev, pos - prev);
    out.append(outRoot);
    prev = pos + key.size();
  }
  out.append(s, prev, std::string::npos);
  return out;
}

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

static bool to_bool_onoff(const std::string& s, bool& out) {
  std::string v; v.reserve(s.size());
  for (char c : s) v.push_back((char)std::tolower((unsigned char)c));
  if (v=="on" || v=="1" || v=="true" ) { out = true;  return true; }
  if (v=="off"|| v=="0" || v=="false") { out = false; return true; }
  return false;
}

class GenCmd final : public Subcommand {
public:
  const char* name() const override { return "gen"; }
  const char* help() const override { return "Generate lexer/parser code for a language (driven by manifest.json)"; }

  int run(const std::vector<std::string>& args) override {
    // Back-compat: optional subcommand ["lexer"|"parser"]
    std::string sub;
    std::vector<std::string> rest = args;
    if (!rest.empty() && (rest[0] == "lexer" || rest[0] == "parser")) {
      sub = rest[0];
      rest.erase(rest.begin());
    }

    cxxopts::Options opts("buchardk gen", "Generate artifacts from language manifest");
    opts.add_options()
      ("language", "Language name (under languages/<lang>)", cxxopts::value<std::string>())
      ("lexer",    "Override manifest: ON|OFF",              cxxopts::value<std::string>()->default_value(""))
      ("parser",   "Override manifest: ON|OFF",              cxxopts::value<std::string>()->default_value(""))
      ("L,languages-dir", "Root directory containing language folders", cxxopts::value<std::string>())
      // Optional diagnostics identical to old parser generator (manifest holds defaults)
      ("print",            "Print compiled syntax rules",               cxxopts::value<bool>()->default_value("false"))
      ("printcode",        "Print inline assembler snippets",           cxxopts::value<bool>()->default_value("false"))
      ("dump-ir",          "Dump IR to stdout (before codegen)",        cxxopts::value<bool>()->default_value("false"))
      ("dump-only",        "Dump IR and exit (skip code emission)",     cxxopts::value<bool>()->default_value("false"))
      ("verbosity",        "Verbosity (0-2)",                           cxxopts::value<int>()->default_value("0"))
      ("h,help", "Show help");

    auto ap = make_argv("buchardk gen", rest);

    cxxopts::ParseResult res;
    try {
      res = opts.parse(ap.argc, ap.argv.data());
    } catch (const std::exception& e) {
      std::cerr << "Error parsing options: " << e.what() << "\n";
      return print_usage_and_exit(opts, 2);
    }
    if (res.count("help")) return print_usage_and_exit(opts, 0);

    // Resolve language
    std::string lang;
    if (res.count("language")) lang = res["language"].as<std::string>();
#if defined(CXXOPTS__VERSION_MAJOR) && CXXOPTS__VERSION_MAJOR >= 3
    auto unmatched = res.unmatched();
    if (lang.empty() && !unmatched.empty()) lang = unmatched.front(); // allow positional
#endif
    if (lang.empty()) {
      std::cerr << "Missing required option: --language <name>\n";
      return print_usage_and_exit(opts, 1);
    }

    // Load manifest
    std::optional<std::filesystem::path> langRootOpt;
    if (res.count("languages-dir")) langRootOpt = res["languages-dir"].as<std::string>();

    std::string merr;
    auto j = buchar::cli::paths::load_manifest_resolved(lang /* or languageArg */,
                                                        langRootOpt, merr);
    if (!j) { std::cerr << merr << "\n"; return 2; }

    // Read manifest pieces (with defaults)
    const auto& M = *j;

    auto J = [&](const char* key) -> const nlohmann::json& {
      static nlohmann::json empty;
      if (!M.contains(key)) return empty; return M.at(key);
    };
    auto JG = [&](const nlohmann::json& obj, const char* key) -> const nlohmann::json& {
      static nlohmann::json empty;
      if (!obj.contains(key)) return empty; return obj.at(key);
    };
    auto S = [](const nlohmann::json& v, const char* def="")->std::string {
      return v.is_string() ? v.get<std::string>() : std::string(def);
    };
    auto B = [](const nlohmann::json& v, bool def=false)->bool {
      return v.is_boolean() ? v.get<bool>() : def;
    };
    auto I = [](const nlohmann::json& v, int def=0)->int {
      return v.is_number_integer() ? v.get<int>() : def;
    };
    auto STRVEC = [](const nlohmann::json& v)->std::vector<std::string> {
      std::vector<std::string> r;
      if (v.is_array()) for (auto& e : v) if (e.is_string()) r.push_back(e.get<std::string>());
      return r;
    };

    const auto& Jgrammar   = J("grammar");
    const auto& Jgen       = J("generator");
    const auto& Jenabled   = JG(Jgen, "enabled");
    const auto& Jlexer     = JG(Jgen, "lexer");
    const auto& Jparser    = JG(Jgen, "parser");
    const auto& Jdump      = JG(Jparser, "dump");
    const auto& Jscaffold  = JG(Jparser, "scaffold");
    const auto& Jrules     = JG(Jparser, "rules");

    const std::string grammarFile = S(JG(Jgrammar, "main"));
    if (grammarFile.empty()) {
      std::cerr << "manifest.json: grammar.main is required.\n";
      return 2;
    }
    const auto includePaths = STRVEC(JG(Jgrammar, "includePaths"));

    const std::string outRoot = S(JG(Jgen, "outRoot"), ("out/generated/languages/" + lang).c_str());

    // Enabled flags (manifest defaults)
    bool wantLexer  = B(JG(Jenabled, "lexer"), true);
    bool wantParser = B(JG(Jenabled, "parser"), true);

    // Subcommand defaults (if used)
    if (sub == "lexer")  { wantLexer = true;  wantParser = false; }
    if (sub == "parser") { wantLexer = false; wantParser = true;  }

    // CLI overrides (if present)
    const std::string ovLex = res["lexer"].as<std::string>();
    const std::string ovPar = res["parser"].as<std::string>();
    if (!ovLex.empty())  { bool v; if (!to_bool_onoff(ovLex, v)) { std::cerr << "--lexer expects ON|OFF\n"; return 2; }  wantLexer=v; }
    if (!ovPar.empty())  { bool v; if (!to_bool_onoff(ovPar, v)) { std::cerr << "--parser expects ON|OFF\n"; return 2; } wantParser=v; }

    const bool print_rules = res["print"].as<bool>();
    const bool print_code  = res["printcode"].as<bool>();
    const bool dumpIR_cli  = res["dump-ir"].as<bool>();
    const bool dumpOnly    = res["dump-only"].as<bool>();
    const int  verbosity   = res["verbosity"].as<int>();

    // ----------------- Parse grammar into TerminalCatalog -----------------
    buchar::syntax::TerminalCatalog catalog;
    // Use parser token prefix for tokens header; lexer has its own prefix for enum.
    catalog.setTokenNamePrefix( S(JG(Jparser, "token_prefix"), "TOK_") );

    buchar::syntax::SyntaxParser parser;
    parser.setTerminalCatalog(&catalog);
    for (const auto& dir : includePaths) parser.addIncludePath(dir);
    parser.setVerbosity(verbosity);
    parser.setPrintCode(print_code);

    if (!parser.parseSyntaxFile(grammarFile)) {
      std::cerr << "Failed to parse grammar '" << grammarFile << "': " << parser.getError() << "\n";
      return 1;
    }
    if (print_rules) parser.printSyntax();

    const auto& startRule = parser.getStartRule();
    if (!startRule) { std::cerr << "Internal: start rule is null.\n"; return 1; }

    // ----------------- Optional IR dump knobs -----------------
    const bool dumpIR = dumpIR_cli || B(JG(Jdump, "ir"), false);
    const bool dumpBySource = B(JG(Jdump, "by_source"), true);
    const bool dumpShowCode = B(JG(Jdump, "show_code"), false);
    const int  dumpMaxLen = I(JG(Jdump, "snippet_max"), 80);
    const bool dumpOnlyManifest = B(JG(Jdump, "only"), false);
    const bool dumpJustIR = dumpOnly || dumpOnlyManifest;

    auto irProg = buchar::cppgen::parserir::build_ir_program(startRule.get());
    if (dumpIR || dumpJustIR) {
      buchar::cppgen::parserir::DumpOptions dopt;
      dopt.groupBySource = dumpBySource;
      dopt.showCode      = dumpShowCode;
      dopt.codeSnippetMax= dumpMaxLen > 0 ? static_cast<std::size_t>(dumpMaxLen) : 80;
      buchar::cppgen::parserir::dump_program(irProg, std::cout, dopt);
      std::cout.flush();
      if (dumpJustIR) return 0;
    }

    // ----------------- LEXER GENERATION (if enabled) -----------------
    if (wantLexer) {
      // Optional cleanup of the whole lexer outRoot (opt-in)
      const bool cleanLexer = B(JG(Jlexer, "clean"), false) || B(JG(Jgen, "clean"), false);
      if (cleanLexer) {
        const fs::path lexRoot = fs::path(outRoot) / "lexer";
        std::string eclean;
        if (!reset_dir(lexRoot, &eclean)) { std::cerr << eclean << "\n"; return 3; }
      }else{
        std::cout << "Skipping lexer cleanup (disabled).\n";
      }

      buchar::cppgen::lexspec::GenOptions opt;
      opt.ns                       = S(JG(Jlexer, "ns"), "buchar::langs::X::lexer");
      opt.func_name                = S(JG(Jlexer, "func"), "makeCodeLexerSpec");
      opt.header_guard             = S(JG(Jlexer, "header_guard"), "BUCHAR_LANG_LEXER_HPP");
      opt.enum_prefix              = S(JG(Jlexer, "enum_prefix"), "TK_");
      opt.ids_base                 = I(JG(Jlexer, "ids_base"), 1000);
      opt.emit_banner              = B(JG(Jlexer, "emit_banner"), true);
      opt.identifiersCaseSensitive = B(JG(Jlexer, "identifiersCaseSensitive"), true);
      opt.fail_on_warnings         = false; // keep simple here; validation prints below

      // Re-validate catalog for lexer (use the lexer enum prefix)
      buchar::syntax::TerminalCatalog lexCatalog = catalog;
      lexCatalog.setTokenNamePrefix(opt.enum_prefix);

      const auto& Jout = JG(Jlexer, "out");
      std::string out_cpp = substitute_outroot(S(JG(Jout, "cpp"), "${outRoot}/lexer/src/lexspec.cpp"), outRoot);
      std::string out_hpp = substitute_outroot(S(JG(Jout, "hpp"), ("${outRoot}/lexer/include/buchar/langs/"+lang+"/lexer/tokens.hpp").c_str()), outRoot);
      std::string out_ini = substitute_outroot(S(JG(Jout, "ini"), ""), outRoot);

      // -------- Read lexer.spec overrides (flags, includePaths, delimiters) -----
      const auto& Jspec = JG(Jlexer, "spec");
      if (!Jspec.is_null()) {
        // (Allow overriding identifiersCaseSensitive here too, if present)
        if (Jspec.contains("identifiersCaseSensitive")) {
          opt.identifiersCaseSensitive = B(JG(Jspec, "identifiersCaseSensitive"), opt.identifiersCaseSensitive);
        }
        opt.spec_skipCommentsToWhitespace = B(JG(Jspec, "skipCommentsToWhitespace"), /*def*/ true);
        opt.spec_handleDirectives         = B(JG(Jspec, "handleDirectives"),         /*def*/ false);

        // includePaths: array of strings
        if (Jspec.contains("includePaths")) {
          for (const auto& e : JG(Jspec, "includePaths")) {
            if (e.is_string()) opt.spec_includePaths.push_back(e.get<std::string>());
          }
        }

        // delimiters: array of objects
        if (Jspec.contains("delimiters")) {
          for (const auto& d : JG(Jspec, "delimiters")) {
            if (!d.is_object()) continue;
            buchar::cppgen::lexspec::GenOptions::DelimiterEmit de;
            // id can be string (symbol) or number; store an expression string
            if (d.contains("id")) {
              if (d["id"].is_string()) {
                de.id_expr = d["id"].get<std::string>();    // e.g., "TK_STRING"
              } else if (d["id"].is_number_integer()) {
                de.id_expr = std::to_string(d["id"].get<int>());
              }
            }
            if (d.contains("name")  && d["name"].is_string())  de.name  = d["name"].get<std::string>();
            if (d.contains("open")  && d["open"].is_string())  de.open  = d["open"].get<std::string>();
            if (d.contains("close") && d["close"].is_string()) de.close = d["close"].get<std::string>();
            if (d.contains("isComment"))     de.isComment     = B(d["isComment"],     de.isComment);
            if (d.contains("allowNesting"))  de.allowNesting  = B(d["allowNesting"],  de.allowNesting);
            if (d.contains("includeDelims")) de.includeDelims = B(d["includeDelims"], de.includeDelims);
            if (d.contains("allowEscapes"))  de.allowEscapes  = B(d["allowEscapes"],  de.allowEscapes);
            opt.spec_delimiters.push_back(std::move(de));
          }
        }
      }

      std::string e1, e2, e3;
      if (!ensure_parent_dir(out_cpp, e1)) { std::cerr << e1 << "\n"; return 3; }
      if (!out_hpp.empty() && !ensure_parent_dir(out_hpp, e2)) { std::cerr << e2 << "\n"; return 3; }
      if (!out_ini.empty() && !ensure_parent_dir(out_ini, e3)) { std::cerr << e3 << "\n"; return 3; }

      std::string genErr;
      if (!buchar::cppgen::lexspec::emit_lexer_spec_cpp(lexCatalog, opt, out_cpp, out_hpp, &genErr)) {
        std::cerr << "lexer codegen error: " << genErr << "\n"; return 3;
      }
      if (!out_ini.empty()) {
        std::string perr;
        if (!buchar::syntax::exportLexerSpecIni(lexCatalog, out_ini, opt.ids_base, opt.identifiersCaseSensitive, &perr)) {
          std::cerr << "Failed to write INI '" << out_ini << "': " << perr << "\n";
          return 3;
        }
      }
      std::cout << "Generated lexer:\n  " << out_cpp << (out_hpp.empty() ? "" : ("\n  " + out_hpp)) << (out_ini.empty() ? "" : ("\n  " + out_ini)) << "\n";
    }

    // ----------------- PARSER GENERATION (if enabled) -----------------
    if (wantParser) {
      const std::string ns             = S(JG(Jparser, "ns"), "buchar::generated");
      const std::string cls            = S(JG(Jparser, "class"), "");
      const std::string tokenPrefix    = S(JG(Jparser, "token_prefix"), "TOK_");
      const bool deterministic         = B(JG(Jparser, "deterministic"), true);

      // Derive class name if empty from grammar stem
      const std::string stem = fs::path(grammarFile).stem().string();
      auto to_pascal = [](const std::string& s)->std::string {
        std::string out; out.reserve(s.size()+8); bool up=true;
        for (unsigned char c : s) { if (!std::isalnum(c)) { up=true; continue; } out.push_back(up ? (char)std::toupper(c) : (char)std::tolower(c)); up=false; }
        if (out.empty()) return "Grammar"; return out + "Parser";
      };
      const std::string className = cls.empty() ? to_pascal(stem) : cls;

      // Scaffold outputs
      std::string out_parser_hpp = substitute_outroot(
        S(JG(Jscaffold,"out_hpp"), "${outRoot}/parser/include/buchar/langs/<lang>/parser/GeneratedParser.hpp"), outRoot);
      std::string out_parser_cpp = substitute_outroot(
        S(JG(Jscaffold,"out_cpp"), "${outRoot}/parser/src/GeneratedParser.cpp"), outRoot);
      std::string out_tokens_hpp = substitute_outroot(
        S(JG(Jscaffold,"out_tokens_hpp"), "${outRoot}/lexer/include/buchar/langs/<lang>/lexer/tokens.hpp"), outRoot);

      // Replace <lang> placeholder with actual language name if present
      auto replace_lang = [&](std::string& s) {
        const std::string key = "<lang>";
        std::size_t pos = 0;
        while ((pos = s.find(key, pos)) != std::string::npos) {
          s.replace(pos, key.size(), lang);
          pos += lang.size();
        }
      };
      replace_lang(out_parser_hpp);
      replace_lang(out_parser_cpp);
      replace_lang(out_tokens_hpp);

      // Ensure scaffold dirs
      std::string e;
      if (!ensure_parent_dir(out_parser_hpp, e)) { std::cerr << e << "\n"; return 3; }
      if (!ensure_parent_dir(out_parser_cpp, e)) { std::cerr << e << "\n"; return 3; }
      if (!out_tokens_hpp.empty() && !ensure_parent_dir(out_tokens_hpp, e)) { std::cerr << e << "\n"; return 3; }

      try {
        buchar::cppgen::CodeParserGenOptions opt;
        opt.grammarName        = stem;
        opt.className          = className;
        opt.targetNamespace    = ns;
        opt.tokensHeaderPath   = out_tokens_hpp;
        opt.parserHeaderPath   = out_parser_hpp;
        opt.parserSourcePath   = out_parser_cpp;
        opt.tokenNamePrefix    = tokenPrefix;
        opt.deterministicOrder = deterministic;
        buchar::cppgen::emit_code_parser_scaffold(startRule, catalog, opt);
      } catch (const std::exception& ex) {
        std::cerr << "parser scaffold generation failed: " << ex.what() << "\n";
        return 3;
      }

      // Rule emission
      buchar::cppgen::parsergen::ParserRuleGenOptions popt;
      popt.out_dir            = substitute_outroot(S(JG(Jrules, "out_dir"), "${outRoot}/parser/src"), outRoot);
      popt.rules_subdir       = S(JG(Jrules, "rules_subdir"), "rules");
      popt.ns                 = ns;
      popt.cls                = className;
      // Ensure ${outRoot} is expanded so the emitter can compute a proper public include path
      popt.header_name        = substitute_outroot(S(JG(Jrules, "header"), "GeneratedParser.hpp"), outRoot);
      popt.common_header_name = S(JG(Jrules, "common_header"), "GeneratedParser_common.hpp");
      popt.split              = (S(JG(Jrules, "split"), "per-source") == "single")
                                ? buchar::cppgen::parsergen::ParserRuleGenOptions::SplitMode::SingleTU
                                : buchar::cppgen::parsergen::ParserRuleGenOptions::SplitMode::PerSource;
      popt.emit_banner        = B(JG(Jrules, "emit_banner"), true);

      // Optional cleanup of rules subdir (opt-in; safe: doesn’t touch header/cpp scaffold)
      const bool cleanParser = B(JG(Jparser, "clean"), false) || B(JG(Jrules, "clean"), false);
      if (cleanParser) {
        fs::path rulesDir = fs::path(popt.out_dir);
        if (!popt.rules_subdir.empty() && popt.rules_subdir != ".")
          rulesDir /= popt.rules_subdir;
        std::string eclean;
        if (!reset_dir(rulesDir, &eclean)) { std::cerr << eclean << "\n"; return 3; }
      }else{
       std::cout << "Skipping parser rules cleanup (disabled).\n"; 
      }

      // Ensure parent dir exists for the common header/TUs when not cleaned
      std::cout << "Generated parser:\n"
                << "  " << out_parser_hpp << "\n"
                << "  " << out_parser_cpp << "\n"
                << "  (rules under) " << popt.out_dir << '/' << popt.rules_subdir << "\n";

      if (!ensure_dir(popt.out_dir, e)) { std::cerr << e << "\n"; return 3; }
      if (!popt.rules_subdir.empty() && popt.rules_subdir != ".") {
        const std::string rulesDir = (fs::path(popt.out_dir) / popt.rules_subdir).string();
        if (!ensure_dir(rulesDir, e)) { std::cerr << e << "\n"; return 3; }
      }

      std::string genErr;
      if (!buchar::cppgen::parsergen::emit_parser_rules(irProg, popt, &genErr)) {
        std::cerr << "parser rule codegen error: " << genErr << "\n";
        return 3;
      }

      if (!out_tokens_hpp.empty()) std::cout << "  " << out_tokens_hpp << "\n";
    }

    if (!wantLexer && !wantParser) {
      std::cout << "Nothing to generate (both lexer and parser disabled).\n";
    }

    return 0;
  }
};

std::unique_ptr<Subcommand> make_gen_command() { return std::make_unique<GenCmd>(); }

} // namespace buchar::cli
