// =============================================
// File: src\cli\cmd\parse_engine.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include <buchar/cli/cmd/parse_engine.hpp>

#include <buchar/ast/ast_node_print.hpp>
#include <buchar/ast/ast_computer.hpp>

#include <buchar/lexer/token_names.hpp> 
#include <buchar/lexer/lexer_specs_print.hpp>

// dynamic parser bits
#include <buchar/syntax/syntax_parser.hpp>
#include <buchar/syntax/terminal_catalog.hpp>
#include <buchar/parser/code_parser.hpp>

// provider registry (hardcoded)
#include <buchar/lang/provider_registry.hpp>

// manifest utils
#include <buchar/cli/manifest_utils.hpp>
#include <buchar/util/buchar_json_wrapper.hpp>

#include <iostream>

namespace fs = std::filesystem;

namespace {
using Json = nlohmann::json;
static const Json& J (const Json& M, const char* key){ static Json e; return M.contains(key) ? M.at(key) : e; }
static const Json& JG(const Json& o, const char* key){ static Json e; return o.contains(key) ? o.at(key) : e; }
static bool B(const Json& v, bool def=false){ return v.is_boolean() ? v.get<bool>() : def; }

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
} // namespace

namespace buchar::cli::cmd {

// -------- global trace knob (minimal-intrusive) --------
static std::ostream* g_ast_trace_os  = nullptr;
static ASTTraceLevel g_ast_trace_lvl = ASTTraceLevel::Error;

void set_ast_engine_trace(std::ostream* os, ASTTraceLevel lvl) {
    g_ast_trace_os  = os;
    g_ast_trace_lvl = (os ? lvl : ASTTraceLevel::Error);
}

static inline buchar::ast::ASTComputer::LogLevel to_ast_log_level(int t) {
    using L = buchar::ast::ASTComputer::LogLevel;
    switch (t) {
        case 1:     return L::Ops;
        case 2:     return L::Verbose;
        default:    return L::Error;
    }
}

int run_parse(const ParseOptions& opt) {
  if (opt.files.empty()) {
    std::cerr << "No input files.\n";
    return 1;
  }

  // For both modes, if we know the language and have a provider, register its nodes.
  std::unique_ptr<buchar::lang::Provider> provider;
  if (opt.language) {
    if (opt.language != "none") {
      provider = buchar::lang::ProviderRegistry::instance().make(*opt.language);
      if (!provider) {
        std::cerr << "Unknown language '" << *opt.language << "' (no provider).\n";
        return 2;
      }
      buchar::ast::LangRegistrar reg(provider->language_key());
      provider->register_ast_nodes(reg);
    } else {
      // "none" means no AST nodes; enforce syntax-check mode
      provider = nullptr;
    }
  }

  // ---------------------------
  // Hardcoded (generated C++)
  // ---------------------------
  if (opt.mode == ParseMode::Hardcoded) {
  if (!provider) {
    std::cerr << "Hardcoded mode requires --language of a compiled-in provider.\n";
    return 2;
  }

  const auto& spec = provider->lexer_spec();
  buchar::lex::TokenNameIndex tokenNames(spec);

  if (opt.print_specs) {
    buchar::lex::print::print_lexer_spec_all(spec, std::cout);
    std::cout << "\n";
  }

  buchar::ast::ASTPrintOptions astOpt;
  astOpt.print = [](std::string_view line){
    std::printf("%.*s\n", (int)line.size(), line.data());
  };
  astOpt.tokenNames = &tokenNames;

  int rc = 0;
  for (const auto& path : opt.files) {
    std::printf("\n-- parsing (hardcoded): %s --\n", path.c_str());
    std::unique_ptr<buchar::ast::BaseASTNode> root;

    // First try with the provided spec
    bool ok = provider->parse_file_with_spec(path, root, spec);

    // Only fall back to provider->parse_file(...) if the spec we passed is NOT the provider’s own spec.
    // In your current flow it *is* the same object, so this fallback will be skipped.
    if (!ok && &spec != &provider->lexer_spec()) {
      ok = provider->parse_file(path, root);
    }

    if (!ok) {
      std::cerr << "Failed to parse: " << path << "\n";
      rc = 4;
      continue;
    }
    if (opt.print_ast && root) {
      printAST(*root, astOpt);
    }
  }
  return rc;
}

  // ---------------------------
  // Dynamic (grammar-led)
  // ---------------------------
  if (!opt.syntax_file) {
    std::cerr << "Error: --syntax <file> is required for dynamic mode.\n";
    return 2;
  }

  buchar::syntax::TerminalCatalog termCatalog("TOK_");

  buchar::syntax::SyntaxParser syn;
  syn.setTerminalCatalog(&termCatalog);
  syn.setVerbosity(opt.verbosity);
  syn.setPrintCode(opt.print_syntax_code);

  if (!syn.parseSyntaxFile(*opt.syntax_file) || syn.getError() != 0) {
    std::cerr << "Failed to compile syntax grammar: " << *opt.syntax_file << "\n";
    return 3;
  }
  if (opt.print_syntax_rules) syn.printSyntax();

  buchar::parser::CodeParser codeParser(syn.getStartRule(), &termCatalog);
  codeParser.setVerbosity(opt.verbosity);
  codeParser.setLogLexer(opt.log_lexer_engine);

  // Manifest-driven lexer presets to match hardcoded behavior
  if (opt.language) {
    std::string merr;
    auto mj = buchar::cli::paths::load_manifest_resolved(*opt.language,
              opt.languages_dir ? std::optional<fs::path>(*opt.languages_dir) : std::optional<fs::path>{},
              merr);
    if (!mj) {
      std::cerr << "Warning: " << merr << " (continuing with default dynamic presets)\n";
    } else {
      const auto& M     = *mj;
      const auto& Jgen  = J(M, "generator");
      const auto& Jlex  = JG(Jgen, "lexer");
      const auto& Jspec = JG(Jlex, "spec");

      if (!Jspec.is_null()) {
        buchar::parser::CodeParser::SpecPresets presets;
        if (Jspec.contains("identifiersCaseSensitive"))
          presets.identifiersCaseSensitive = B(JG(Jspec, "identifiersCaseSensitive"), true);
        presets.skipCommentsToWhitespace = B(JG(Jspec, "skipCommentsToWhitespace"), true);
        presets.handleDirectives         = B(JG(Jspec, "handleDirectives"), true);

        if (Jspec.contains("includePaths")) {
          const auto& arr = JG(Jspec, "includePaths");
          if (arr.is_array()) for (const auto& e : arr) if (e.is_string())
            presets.includePaths.push_back(e.get<std::string>());
        }
        if (Jspec.contains("delimiters")) {
          const auto& arr = JG(Jspec, "delimiters");
          if (arr.is_array()) for (const auto& d : arr) if (d.is_object()) {
            buchar::lex::DelimiterDef dd;
            if (d.contains("id")) {
              if (d["id"].is_number_integer()) {
                dd.id = static_cast<buchar::lex::TokenId>(d["id"].get<int>());
              } else if (d["id"].is_string()) {
                const std::string sym = d["id"].get<std::string>();
                if (!map_builtin_token(sym, dd.id)) continue;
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
        codeParser.applyLexerPresets(presets);
      }
    }
  }

  if (opt.print_specs) {
    buchar::lex::print::print_lexer_spec_all(codeParser.spec(), std::cout);
    std::cout << "\n";
  }

  buchar::lex::TokenNameIndex tokenNames(codeParser.spec());
  buchar::ast::ASTPrintOptions astOpt;
  astOpt.print      = [](std::string_view line){ std::printf("%.*s\n", (int)line.size(), line.data()); };
  astOpt.tokenNames = &tokenNames;

  if (opt.language == "none") {
    // enforce syntax-check mode
    codeParser.setSyntaxCheck(true);
  } else {
    // Register AST nodes for that language using the provider:
    auto prov = buchar::lang::ProviderRegistry::instance().make(opt.language.value());
    if (!prov) {
        std::cerr << "Unknown language '" << opt.language.value() << "' (no provider loaded).\n";
        return 2;
    }  
    buchar::ast::LangRegistrar reg(opt.language.value());
    prov->register_ast_nodes(reg);
  }

  // Tell the CodeParser’s ASTComputer which language to use:
  codeParser.setSyntaxCheck(opt.syntax_check);
  codeParser.setAstLanguageKey(opt.language.value());
  if (opt.log_ast_engine) {
    codeParser.setAstEngineLogger(&std::cout, to_ast_log_level(opt.verbosity));
  }

  int rc = 0;
  for (const auto& path : opt.files) {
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
      std::cerr << "Failed to parse: " << path << "\n\n";
      rc = 4;
      continue;
    }
    if (opt.print_ast) {
      if (const auto* r = codeParser.root()) printAST(*r, astOpt);
      else std::cerr << "Note: parse succeeded but no AST root was produced.\n";
    }
  }
  return rc;
}

} // namespace buchar::cli::cmd
