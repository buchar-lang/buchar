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
#include <bucle/compiler/frontend/parser/lexer_presets.hpp>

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

      // The one reading of the specification (BUCLE/LEXER-1): an absent key
      // keeps the engine's default, an unknown delimiter token is refused.
      bucle::parser::CodeParser::SpecPresets presets;
      {
        std::string perr;
        if (!bucle::parser::lexer_presets_from_spec(Jspec, presets, &perr)) {
          std::cerr << perr << "\n";
          return 3;
        }
      }
      spec.identifiersCaseSensitive = presets.identifiersCaseSensitive;
      spec.skipCommentsToWhitespace = presets.skipCommentsToWhitespace;
      spec.handleDirectives         = presets.handleDirectives;
      spec.emitNewline              = presets.emitNewline;
      for (const auto& path : presets.includePaths) spec.includePaths.push_back(path);
      for (const auto& d : presets.delimiters) spec.delimiters.push_back(d);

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
