// =============================================
// File: src\tools\bulab\commands\parse_command.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include "parse_command.hpp"

#include "../cli/args.hpp"
#include "../lab/ast_schema.hpp"
#include "../lab/console.hpp"
#include "../lab/grammar_session.hpp"
#include "../lab/schema_check.hpp"
#include "../lab/source_text.hpp"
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

// The views of `--tree`. Every one but `text` takes one source, because each
// is a single document: one JSON value, one graph, one picture, one page.
const char* const kViews[] = {"text", "json", "dot", "mermaid", "svg", "html"};

bool is_view(const std::string& v) {
  for (const char* name : kViews)
    if (v == name) return true;
  return false;
}

std::string render(const std::string& view, const TreeNode* tree, const std::string& path,
                   const SourceText& text, const PictureTags& tags) {
  if (view == "json") return render_json(tree, path);
  if (view == "dot") return render_dot(tree, path);
  if (view == "mermaid") return render_mermaid(tree, path);
  if (view == "svg") return render_svg(tree, path, tags);
  return render_html(tree, path, text, tags);
}

// A tag is written inside an XML comment, which `--` or a line break would end.
bool tag_fits(const std::string& value) {
  return value.find("--") == std::string::npos && value.find_first_of("\r\n") == std::string::npos;
}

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
      ("tree",    "View of the tree: text | json | dot | mermaid | svg | html.", cxxopts::value<std::string>()->default_value("text"))
      ("flatten", "Show every item/next chain as one list.", cxxopts::value<bool>()->default_value("false"))
      ("o,output", "Write the view to this file instead of standard output.", cxxopts::value<std::string>())
      ("copyright", "svg and html: state this SPDX-FileCopyrightText in the picture.", cxxopts::value<std::string>())
      ("licence", "svg and html: state this SPDX-License-Identifier in the picture.", cxxopts::value<std::string>())
      ("ast",     "Check the tree against this AST schema; report each mismatch at the source and the snippet.", cxxopts::value<std::string>())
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
    if (!is_view(view)) {
      std::cerr << "bulab parse: unknown --tree view '" << view
                << "'; expected text, json, dot, mermaid, svg or html\n";
      return kUsage;
    }
    if (!res.count("grammar") || !res.count("sources")) {
      std::cerr << "bulab parse: a grammar and at least one source are needed\n"
                << opts.help() << "\n";
      return kUsage;
    }
    const auto sources = res["sources"].as<std::vector<std::string>>();
    if (view != "text" && sources.size() != 1) {
      std::cerr << "bulab parse: --tree " << view << " takes exactly one source\n";
      return kUsage;
    }
    const bool flatten = res["flatten"].as<bool>();
    PictureTags tags;
    if (res.count("copyright")) tags.copyright = res["copyright"].as<std::string>();
    if (res.count("licence")) tags.licence = res["licence"].as<std::string>();
    if ((res.count("copyright") || res.count("licence")) && view != "svg" && view != "html") {
      std::cerr << "bulab parse: --copyright and --licence are stated in a picture; "
                   "use them with --tree svg or html\n";
      return kUsage;
    }
    if (!tag_fits(tags.copyright) || !tag_fits(tags.licence)) {
      std::cerr << "bulab parse: --copyright and --licence cannot hold '--' or a line break\n";
      return kUsage;
    }

    GrammarSession g;
    if (!g.load(res["grammar"].as<std::string>())) return kGrammar;

    bucle::parser::CodeParser parser(g.startRule(), g.catalog());
    bucle::parser::CodeParser::SpecPresets presets;
    {
      std::string error;
      if (!bucle::parser::lexer_presets_from_spec(g.lexerSpec(), presets, &error)) {
        std::cerr << error << "\n";
        return kGrammar;
      }
    }
    parser.applyLexerPresets(presets);
    parser.setAstLanguageKey(kNodeKey);

    // A grammar whose snippets create nothing is a syntax check.
    const Vocabulary& v = g.vocabulary();
    const bool buildsTree = !v.types.empty();
    if (view != "text" && view != "json" && !buildsTree) {
      std::cerr << "bulab parse: --tree " << view << " draws a tree, and this grammar's "
                   "snippets create no node; it checks syntax only\n";
      return kUsage;
    }
    parser.setSyntaxCheck(!buildsTree);

    // The tree contract (CLI/BUCLE-LAB-4): the parser names each snippet as it
    // runs it, and the nodes say what it did, so a mismatch can name both.
    AstSchema schema;
    std::unique_ptr<Provenance> provenance;
    if (res.count("ast")) {
      if (!buildsTree) {
        std::cerr << "bulab parse: --ast checks the tree a grammar builds, and this grammar's "
                     "snippets create no node; it checks syntax only\n";
        return kUsage;
      }
      std::string error;
      if (!schema.load(res["ast"].as<std::string>(), &error)) {
        std::cerr << error << "\n";
        return kGrammar;
      }
      provenance = std::make_unique<Provenance>(v);
      parser.setSnippetObserver(provenance->observer());
    }

    std::unique_ptr<bucle::ast::GenericNodeSet> nodes;
    if (buildsTree) {
      nodes = std::make_unique<bucle::ast::GenericNodeSet>(
          bucle::ast::LangRegistrar(kNodeKey), v.types, v.fields,
          provenance ? provenance->events() : bucle::ast::GenericNodeEvents{});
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
          if (provenance) {
            std::size_t mismatches = 0;
            std::cerr << check_tree(*root, *nodes, schema, *provenance, path, &mismatches);
            if (mismatches != 0) rc = kSource;
          }
          const bucle::lex::TokenNameIndex names(parser.spec());
          tree = build_tree(*root, *nodes, names, flatten);
        } else {
          std::cerr << path << ": note: the grammar left no node at the root\n";
        }
      }

      if (view == "html") {
        // The page shows the source beside the tree; no other view reads it.
        SourceText text;
        std::string error;
        if (!load_source_text(path, parser.spec(), text, &error)) {
          std::cerr << "bulab parse: " << error << "\n";
          rc = kSource;
          continue;
        }
        out += render(view, tree.get(), path, text, tags);
        continue;
      }
      if (view != "text") {
        out += render(view, tree.get(), path, SourceText{}, tags);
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
