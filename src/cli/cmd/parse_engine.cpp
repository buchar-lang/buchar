// =============================================
// File: src\cli\cmd\parse_engine.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/cli/cmd/parse_engine.hpp>

#include <bucle/compiler/frontend/ast/ast_node_print.hpp>
#include <bucle/compiler/frontend/ast/ast_computer.hpp>

#include <bucle/compiler/frontend/lexer/token_names.hpp> 
#include <bucle/compiler/frontend/lexer/lexer_specs_print.hpp>

// dynamic parser bits
#include <bucle/compiler/frontend/syntax/syntax_parser.hpp>
#include <bucle/compiler/frontend/syntax/terminal_catalog.hpp>
#include <bucle/compiler/frontend/parser/code_parser.hpp>
#include <bucle/compiler/frontend/parser/lexer_presets.hpp>
#include <bucle/compiler/frontend/syntax/lexer_directives.hpp>

// provider registry (hardcoded)
#include <bucle/compiler/frontend/lang/provider_registry.hpp>

// manifest utils
#include <bucle/util/manifest_utils.hpp>
#include <bucle/util/json_wrapper.hpp>

#include <fstream>
#include <iostream>

namespace fs = std::filesystem;

namespace {
using Json = nlohmann::json;
static const Json& J (const Json& M, const char* key){ static Json e; return M.contains(key) ? M.at(key) : e; }
static const Json& JG(const Json& o, const char* key){ static Json e; return o.contains(key) ? o.at(key) : e; }

// The snippet trace (CLI/BUCLE-LAB-4): both modes write the same lines, so the
// frontend parity harness compares them.
bucle::syntax::SnippetObserver trace_observer(std::ofstream& out) {
  return [&out](const bucle::syntax::SnippetSite& s) {
    out << s.rule << ' ' << s.file << ':' << s.line << ':' << s.column << '\n';
  };
}
} // namespace

namespace bucle::cli::cmd {

// -------- global trace knob (minimal-intrusive) --------
static std::ostream* g_ast_trace_os  = nullptr;
static ASTTraceLevel g_ast_trace_lvl = ASTTraceLevel::Error;

void set_ast_engine_trace(std::ostream* os, ASTTraceLevel lvl) {
    g_ast_trace_os  = os;
    g_ast_trace_lvl = (os ? lvl : ASTTraceLevel::Error);
}

static inline bucle::ast::ASTComputer::LogLevel to_ast_log_level(int t) {
    using L = bucle::ast::ASTComputer::LogLevel;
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

  std::ofstream trace;
  if (opt.trace_snippets) {
    trace.open(*opt.trace_snippets, std::ios::binary | std::ios::trunc);
    if (!trace) {
      std::cerr << "Cannot write the snippet trace: " << opt.trace_snippets->string() << "\n";
      return 1;
    }
  }

  // For both modes, if we know the language and have a provider, register its nodes.
  std::unique_ptr<bucle::lang::Provider> provider;
  if (opt.language) {
    if (opt.language != "none") {
      provider = bucle::lang::ProviderRegistry::instance().make(*opt.language);
      if (!provider) {
        std::cerr << "Unknown language '" << *opt.language << "' (no provider).\n";
        return 2;
      }
      bucle::ast::LangRegistrar reg(provider->language_key());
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
  bucle::lex::TokenNameIndex tokenNames(spec);

  if (opt.print_specs) {
    bucle::lex::print::print_lexer_spec_all(spec, std::cout);
    std::cout << "\n";
  }

  bucle::ast::ASTPrintOptions astOpt;
  astOpt.print = [](std::string_view line){
    std::printf("%.*s\n", (int)line.size(), line.data());
  };
  astOpt.tokenNames = &tokenNames;
  astOpt.flattenSequenceChains = opt.print_flattened;
  // If your field names differ, override them (case-insensitive):
  // opt.seqItemField = "ITEM";
  // opt.seqNextField = "NEXT";

  int rc = 0;
  for (const auto& path : opt.files) {
    if (opt.reference_output) {
      std::printf("\n-- parsing: %s --\n", path.c_str());
    } else {
      std::printf("\n-- parsing (hardcoded): %s --\n", path.c_str());
    }
    std::unique_ptr<bucle::ast::BaseASTNode> root;

    // First try with the provided spec
    bool ok = false;
    if (trace.is_open()) {
      trace << "-- " << path << " --\n";
      ok = provider->parse_file_observed(path, root, spec, trace_observer(trace));
    } else {
      ok = provider->parse_file_with_spec(path, root, spec);
    }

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
      if (astOpt.flattenSequenceChains){
        std::cout << "-- Flattened AST --\n";
      } else {
        std::cout << "-- Full AST --\n";
      }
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

  bucle::syntax::TerminalCatalog termCatalog("TOK_");

  bucle::syntax::SyntaxParser syn;
  syn.setTerminalCatalog(&termCatalog);
  syn.setVerbosity(opt.verbosity);
  syn.setPrintCode(opt.print_syntax_code);

  if (!syn.parseSyntaxFile(*opt.syntax_file) || syn.getError() != 0) {
    std::cerr << "Failed to compile syntax grammar: " << *opt.syntax_file << "\n";
    return 3;
  }
  if (opt.print_syntax_rules) syn.printSyntax();

  bucle::parser::CodeParser codeParser(syn.getStartRule(), &termCatalog);
  codeParser.setVerbosity(opt.verbosity);
  codeParser.setLogLexer(opt.log_lexer_engine);

  // Manifest-driven lexer presets to match hardcoded behavior. The grammar's
  // own `#lexer` lines win over the manifest, and stand alone without one
  // (CLI/BUCLE-LAB-1, DG-BUCLE-LAB-1-A).
  Json lexSpec;
  if (opt.language) {
    std::string merr;
    auto mj = bucle::cli::paths::load_manifest_resolved(*opt.language,
              opt.languages_dir ? std::optional<fs::path>(*opt.languages_dir) : std::optional<fs::path>{},
              merr);
    if (!mj) {
      std::cerr << "Warning: " << merr << " (continuing with default dynamic presets)\n";
    } else {
      lexSpec = JG(JG(J(*mj, "generator"), "lexer"), "spec");
    }
  }
  {
    std::string derr;
    if (!bucle::syntax::apply_lexer_directives(lexSpec, syn.lexerDirectives(), &derr)) {
      std::cerr << derr << "\n";
      return 3;
    }
  }
  if (!lexSpec.is_null()) {
    bucle::parser::CodeParser::SpecPresets presets;
    std::string perr;
    if (!bucle::parser::lexer_presets_from_spec(lexSpec, presets, &perr)) {
      std::cerr << perr << "\n";
      return 3;
    }
    codeParser.applyLexerPresets(presets);
  }

  if (opt.print_specs) {
    bucle::lex::print::print_lexer_spec_all(codeParser.spec(), std::cout);
    std::cout << "\n";
  }

  bucle::lex::TokenNameIndex tokenNames(codeParser.spec());
  bucle::ast::ASTPrintOptions astOpt;
  astOpt.print      = [](std::string_view line){ std::printf("%.*s\n", (int)line.size(), line.data()); };
  astOpt.tokenNames = &tokenNames;
  astOpt.flattenSequenceChains = opt.print_flattened;

  if (opt.language == "none") {
    // enforce syntax-check mode
    codeParser.setSyntaxCheck(true);
  } else {
    // Register AST nodes for that language using the provider:
    auto prov = bucle::lang::ProviderRegistry::instance().make(opt.language.value());
    if (!prov) {
        std::cerr << "Unknown language '" << opt.language.value() << "' (no provider loaded).\n";
        return 2;
    }  
    bucle::ast::LangRegistrar reg(opt.language.value());
    prov->register_ast_nodes(reg);
  }

  // Tell the CodeParser’s ASTComputer which language to use:
  codeParser.setSyntaxCheck(opt.syntax_check);
  codeParser.setAstLanguageKey(opt.language.value());
  if (opt.log_ast_engine) {
    codeParser.setAstEngineLogger(&std::cout, to_ast_log_level(opt.verbosity));
  }
  if (trace.is_open()) codeParser.setSnippetObserver(trace_observer(trace));

  int rc = 0;
  for (const auto& path : opt.files) {
    if (opt.reference_output) {
      std::printf("\n-- parsing: %s --\n", path.c_str());
    } else {
      std::printf("\n-- parsing (dynamic): %s --\n", path.c_str());
    }
    if (trace.is_open()) trace << "-- " << path << " --\n";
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
      if (const auto* r = codeParser.root()) {
        if (astOpt.flattenSequenceChains){
          std::cout << "-- Flattened AST --\n";
        } else {
          std::cout << "-- Full AST --\n";
        }
        printAST(*r, astOpt);
      }
      else std::cerr << "Note: parse succeeded but no AST root was produced.\n";
    }
  }
  return rc;
}

} // namespace bucle::cli::cmd
