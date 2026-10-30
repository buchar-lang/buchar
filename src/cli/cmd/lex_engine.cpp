// =============================================
// File: src\cli\cmd\lex_engine.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/cli/cmd/lex_engine.hpp>

// lexer
#include <bucle/compiler/frontend/lexer/lexer_engine.hpp>
#include <bucle/compiler/frontend/lexer/lexer_config.hpp>
#include <bucle/compiler/frontend/lexer/token_names.hpp>
#include <bucle/compiler/frontend/lexer/token_print.hpp>
#include <bucle/compiler/frontend/lexer/lexer_specs_print.hpp>

// syntax (syntax + dynamic modes)
#include <bucle/compiler/frontend/syntax/syntax_specs.hpp>     // makeSyntaxSpec()
#include <bucle/compiler/frontend/syntax/syntax_parser.hpp>
#include <bucle/compiler/frontend/syntax/terminal_catalog.hpp>
#include <bucle/compiler/frontend/syntax/lexer_directives.hpp>

// provider registry (hardcoded)
#include <bucle/compiler/frontend/lang/provider_registry.hpp>

// manifest utils for dynamic presets
#include <bucle/util/manifest_utils.hpp>
#include <bucle/util/json_wrapper.hpp>

#include <cstdio>
#include <iostream>
#include <fstream>

namespace fs = std::filesystem;

namespace {

// json helpers (compatible with your current code)
using Json = nlohmann::json;
static const Json& J (const Json& M, const char* key){ static Json e; return M.contains(key) ? M.at(key) : e; }
static const Json& JG(const Json& o, const char* key){ static Json e; return o.contains(key) ? o.at(key) : e; }
static bool B(const Json& v, bool def=false){ return v.is_boolean() ? v.get<bool>() : def; }

static bool map_builtin_token(const std::string& s, ::bucle::lex::TokenId& out) {
  using namespace bucle::lex;
  if (s == "TK_STRING")    { out = TK_STRING;    return true; }
  if (s == "TK_BLOCKTEXT") { out = TK_BLOCKTEXT; return true; }
  // BUCHAR/1-38. A delimiter whose id is not named here is SKIPPED rather
  // than refused, so a language that spells a character literal simply had
  // none in dynamic mode - and parity failed at the first source line that
  // used one, in the lexer, where nothing points at this table.
  if (s == "TK_CHARLIT")   { out = TK_CHARLIT;   return true; }
  if (s == "TK_IDENTIFIER"){ out = TK_IDENTIFIER;return true; }
  if (s == "TK_NUMBER")    { out = TK_NUMBER;    return true; }
  if (s == "TK_EOF")       { out = TK_EOF;       return true; }
  if (s == "TK_INVALID")   { out = TK_INVALID;   return true; }
  return false;
}

} // namespace

namespace bucle::cli::cmd {

int run_lex(const LexOptions& opt) {
  if (opt.files.empty()) {
    std::cerr << "No input files.\n";
    return 1;
  }

  // Build the effective LexerSpec
  bucle::lex::LexerSpec spec;

  switch (opt.mode) {
    case LexMode::Syntax: {
      spec = bucle::syntax::makeSyntaxSpec();
      for (const auto& d : opt.include_dirs) spec.includePaths.push_back(d);
      break;
    }

    case LexMode::Hardcoded: {
      if (!opt.language) {
        std::cerr << "Missing --language for hardcoded mode.\n";
        return 1;
      }
      auto prov = bucle::lang::ProviderRegistry::instance().make(*opt.language);
      if (!prov) {
        std::cerr << "Unknown language '" << *opt.language << "' (no hardcoded provider).\n";
        return 2;
      }
      spec = prov->lexer_spec(); // copy; we may append include dirs
      for (const auto& d : opt.include_dirs) spec.includePaths.push_back(d);
      break;
    }

    case LexMode::Dynamic: {
      if (!opt.syntax_file) {
        std::cerr << "Error: --syntax <file> is required for dynamic mode.\n";
        return 2;
      }

      bucle::syntax::TerminalCatalog catalog("TOK_");
      bucle::syntax::SyntaxParser syn;
      syn.setTerminalCatalog(&catalog);
      syn.setVerbosity(opt.verbosity);
      for (const auto& d : opt.include_dirs) syn.addIncludePath(d);

      if (!syn.parseSyntaxFile(*opt.syntax_file) || syn.getError() != 0) {
        std::cerr << "Failed to compile syntax grammar: " << *opt.syntax_file << "\n";
        return 3;
      }

      catalog.exportTo(spec, /*clearExisting=*/true);
      spec.identifiersCaseSensitive = true;
      spec.skipCommentsToWhitespace = true;
      spec.handleDirectives         = true;

      // Manifest-driven presets (if language known). The grammar's own
      // `#lexer` lines win over the manifest, and stand alone without one
      // (CLI/BUCLE-LAB-1, DG-BUCLE-LAB-1-A).
      Json Jspec;
      if (opt.language) {
        std::string err;
        auto mj = bucle::cli::paths::load_manifest_resolved(*opt.language,
                  opt.languages_dir ? std::optional<fs::path>(*opt.languages_dir) : std::optional<fs::path>{},
                  err);
        if (!mj) {
          std::cerr << "Warning: " << err << " (continuing with default dynamic presets)\n";
        } else {
          Jspec = JG(JG(J(*mj, "generator"), "lexer"), "spec");
        }
      }
      {
        std::string derr;
        if (!bucle::syntax::apply_lexer_directives(Jspec, syn.lexerDirectives(), &derr)) {
          std::cerr << derr << "\n";
          return 3;
        }
      }

      if (!Jspec.is_null()) {
        if (Jspec.contains("identifiersCaseSensitive"))
          spec.identifiersCaseSensitive = B(JG(Jspec, "identifiersCaseSensitive"), spec.identifiersCaseSensitive);
        if (Jspec.contains("skipCommentsToWhitespace"))
          spec.skipCommentsToWhitespace = B(JG(Jspec, "skipCommentsToWhitespace"), spec.skipCommentsToWhitespace);
        if (Jspec.contains("handleDirectives"))
          spec.handleDirectives = B(JG(Jspec, "handleDirectives"), spec.handleDirectives);
        if (Jspec.contains("emitNewline"))
          spec.emitNewline = B(JG(Jspec, "emitNewline"), spec.emitNewline);

        if (Jspec.contains("includePaths")) {
          const auto& arr = JG(Jspec, "includePaths");
          if (arr.is_array()) for (const auto& e : arr) if (e.is_string())
            spec.includePaths.push_back(e.get<std::string>());
        }

        if (Jspec.contains("delimiters")) {
          const auto& arr = JG(Jspec, "delimiters");
          if (arr.is_array()) {
            for (const auto& d : arr) if (d.is_object()) {
              bucle::lex::DelimiterDef dd;
              if (d.contains("id")) {
                if (d["id"].is_number_integer())
                  dd.id = static_cast<bucle::lex::TokenId>(d["id"].get<int>());
                else if (d["id"].is_string()) {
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
              spec.delimiters.push_back(std::move(dd));
            }
          }
        }
      }

      // after manifest, add CLI include dirs too
      for (const auto& d : opt.include_dirs) spec.includePaths.push_back(d);
      break;
    }
  } // switch

  if (opt.print_specs) {
    bucle::lex::print::print_lexer_spec_all(spec, std::cout);
    std::cout << "\n";
  }

  bucle::lex::LexerEngine engine(spec);
  for (const auto& dir : spec.includePaths) engine.addIncludePath(dir);

  bucle::lex::TokenNameIndex names(spec);

  int rc = 0;
  const char* mode_str = (opt.mode == LexMode::Syntax) ? "syntax"
                        : (opt.mode == LexMode::Dynamic) ? "dynamic" : "hardcoded";

  for (const auto& path : opt.files) {
    if (opt.reference_output) {
      std::printf("\n-- lexing reference output: %s --\n", path.c_str());
    } else {
      std::printf("\n-- lexing (%s): %s --\n", mode_str, path.c_str());
    }
    if (!engine.setFileName(path)) {
      std::cerr << "Cannot open file: " << path << "\n";
      rc = 1;
      continue;
    }
    while (true) {
      engine.nextSymbol();
      const auto& t = engine.current();
      bucle::lex::print_token(t, names);
      if (t.kind == bucle::lex::TokenKind::EndOfFile) break;
    }
  }

  return rc;
}

} // namespace bucle::cli::cmd
