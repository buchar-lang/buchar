// =============================================
// File: src\tools\bulab\commands\parse_command.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include "parse_command.hpp"

#include "../cli/args.hpp"
#include "../lab/console.hpp"
#include "../lab/grammar_session.hpp"
#include "../lab/tree_model.hpp"
#include "../lab/tree_render.hpp"

#include <bucle/compiler/frontend/ast/ast_generic_node.hpp>
#include <bucle/compiler/frontend/ast/lang_scoped.hpp>
#include <bucle/compiler/frontend/lexer/token_names.hpp>
#include <bucle/compiler/frontend/parser/code_parser.hpp>
#include <bucle/compiler/frontend/parser/lexer_presets.hpp>

#include <cxxopts.hpp>

#include <iostream>
#include <memory>
#include <string>
#include <vector>

namespace bulab {
namespace {

// The language key bulab's generic nodes are registered under. It names no
// language: it only keeps them apart from any other registered nodes.
const char* const kNodeKey = "bulab";

// Exit codes, as `bucle parse` uses them.
constexpr int kOutput = 1;
constexpr int kUsage = 2;
constexpr int kGrammar = 3;
constexpr int kSource = 4;

class ParseCmd final : public bucle::cli::Subcommand {
public:
  const char* name() const override { return "parse"; }
  const char* help() const override {
    return "check sources against a grammar and show the tree it builds";
  }

  int run(const std::vector<std::string>& args) override {
    cxxopts::Options opts("bulab parse",
                          "Check each source against a .bgsyn grammar. When the grammar's snippets\n"
                          "create nodes, show the syntax tree.");
    opts.add_options()
      ("tree",    "View of the tree: text | json.", cxxopts::value<std::string>()->default_value("text"))
      ("flatten", "Show every item/next chain as one list.", cxxopts::value<bool>()->default_value("false"))
      ("o,output", "Write the view to this file instead of standard output.", cxxopts::value<std::string>())
      ("grammar", "The grammar (.bgsyn).", cxxopts::value<std::string>())
      ("sources", "Source files to parse.", cxxopts::value<std::vector<std::string>>())
      ("h,help",  "Show help");
    opts.parse_positional({"grammar", "sources"});
    opts.positional_help("<grammar> <source>...");

    auto ap = make_argv("bulab parse", args);
    cxxopts::ParseResult res;
    try { res = opts.parse(ap.argc, ap.argv.data()); }
    catch (const std::exception& e) {
      std::cerr << "bulab parse: " << e.what() << "\n" << opts.help() << "\n";
      return kUsage;
    }
    if (res.count("help")) { std::cout << opts.help() << "\n"; return 0; }

    const std::string view = res["tree"].as<std::string>();
    if (view != "text" && view != "json") {
      std::cerr << "bulab parse: unknown --tree view '" << view << "'; expected text or json\n";
      return kUsage;
    }
    if (!res.count("grammar") || !res.count("sources")) {
      std::cerr << "bulab parse: a grammar and at least one source are needed\n"
                << opts.help() << "\n";
      return kUsage;
    }
    const auto sources = res["sources"].as<std::vector<std::string>>();
    if (view == "json" && sources.size() != 1) {
      std::cerr << "bulab parse: --tree json takes exactly one source\n";
      return kUsage;
    }
    const bool flatten = res["flatten"].as<bool>();

    GrammarSession g;
    if (!g.load(res["grammar"].as<std::string>())) return kGrammar;

    bucle::parser::CodeParser parser(g.startRule(), g.catalog());
    parser.applyLexerPresets(bucle::parser::lexer_presets_from_spec(g.lexerSpec()));
    parser.setAstLanguageKey(kNodeKey);

    // A grammar whose snippets create nothing is a syntax check.
    const Vocabulary& v = g.vocabulary();
    const bool buildsTree = !v.types.empty();
    parser.setSyntaxCheck(!buildsTree);
    std::unique_ptr<bucle::ast::GenericNodeSet> nodes;
    if (buildsTree) {
      nodes = std::make_unique<bucle::ast::GenericNodeSet>(
          bucle::ast::LangRegistrar(kNodeKey), v.types, v.fields);
    }

    std::string out;
    int rc = 0;
    for (const std::string& path : sources) {
      bool ok = false;
      try {
        ok = parser.parseCode(path);
      } catch (const std::exception& e) {
        std::cerr << path << ": error: " << e.what() << "\n";
      }
      if (!ok) { rc = kSource; continue; }

      std::unique_ptr<TreeNode> tree;
      if (buildsTree) {
        if (const bucle::ast::BaseASTNode* root = parser.root()) {
          const bucle::lex::TokenNameIndex names(parser.spec());
          tree = build_tree(*root, *nodes, names, flatten);
        } else {
          std::cerr << path << ": note: the grammar left no node at the root\n";
        }
      }

      if (view == "json") {
        out += render_json(tree.get(), path);
        continue;
      }
      if (sources.size() > 1) out += "-- " + path + " --\n";
      out += tree ? render_text(*tree) : path + ": syntax OK\n";
    }

    if (res.count("output")) {
      std::string error;
      if (!write_file(res["output"].as<std::string>(), out, &error)) {
        std::cerr << "bulab parse: " << error << "\n";
        return kOutput;
      }
    } else {
      write_stdout(out);
    }
    return rc;
  }
};

} // namespace

std::unique_ptr<bucle::cli::Subcommand> make_parse_command() {
  return std::make_unique<ParseCmd>();
}

} // namespace bulab
