// =============================================
// File: src\tools\bglab\commands\check_command.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include "check_command.hpp"

#include "../cli/args.hpp"
#include "../lab/ast_schema.hpp"
#include "../lab/console.hpp"
#include "../lab/grammar_session.hpp"
#include "../lab/grammar_sets.hpp"
#include "../lab/schema_check.hpp"

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>

#include <cxxopts.hpp>

#include <algorithm>
#include <iostream>
#include <string>
#include <vector>

namespace bglab {
namespace {

using Json = bucle::util::json::Json;

std::string row(const std::string& key, const std::string& value) {
  std::string out = key;
  out.resize(13, ' ');
  return out + value + "\n";
}

std::string joined(const std::vector<std::string>& names) {
  std::string out;
  for (const auto& n : names) out += (out.empty() ? "" : ", ") + n;
  return out;
}

bool flag(const Json& spec, const char* key, bool def) {
  return spec.contains(key) && spec.at(key).is_boolean() ? spec.at(key).get<bool>() : def;
}

std::string str(const Json& d, const char* key) {
  return d.contains(key) && d.at(key).is_string() ? d.at(key).get<std::string>() : std::string{};
}

// One delimiter as a student reads it: what it opens, how it ends, and what
// it allows.
std::string delimiter_row(const Json& d) {
  const std::string id = str(d, "id");
  std::string kind = "delimited";
  if (flag(d, "isComment", false)) kind = "comment";
  else if (id == "TK_STRING")      kind = "string";
  else if (id == "TK_CHARLIT")     kind = "char";

  const std::string close = str(d, "close");
  std::string text = str(d, "open") + "...";
  text += close == "\n" || close == "\\n" ? " end of line" : close;
  if (flag(d, "allowEscapes", false))  text += "  escapes";
  if (flag(d, "singleLine", false))    text += "  single-line";
  if (flag(d, "allowNesting", false))  text += "  nested";
  if (flag(d, "includeDelims", false)) text += "  keeps its delimiters";
  return row(kind, text);
}

class CheckCmd final : public bucle::cli::Subcommand {
public:
  const char* name() const override { return "check"; }
  const char* help() const override {
    return "read a grammar and say what it builds and how it reads a source";
  }

  int run(const std::vector<std::string>& args) override {
    cxxopts::Options opts("bglab check",
                          "Read a .bg grammar and report its rules, the tree it builds and its lexer.");
    opts.add_options()
      ("ast",     "Check the node types and fields the grammar uses against this AST schema.", cxxopts::value<std::string>())
      ("sets",    "Report FIRST and FOLLOW sets, empty rules and every LL(1) conflict.", cxxopts::value<bool>()->default_value("false"))
      ("grammar", "The grammar (.bg).", cxxopts::value<std::string>())
      ("h,help",  "Show help");
    opts.parse_positional({"grammar"});
    opts.positional_help("<grammar>");

    auto ap = make_argv("bglab check", args);
    cxxopts::ParseResult res;
    try { res = opts.parse(ap.argc, ap.argv.data()); }
    catch (const std::exception& e) {
      std::cerr << "bglab check: " << e.what() << "\n" << opts.help() << "\n";
      return 2;
    }
    if (res.count("help")) { std::cout << opts.help() << "\n"; return 0; }
    if (!res.count("grammar")) {
      std::cerr << "bglab check: no grammar given\n" << opts.help() << "\n";
      return 2;
    }

    const std::string path = res["grammar"].as<std::string>();
    GrammarSession g;
    if (!g.load(path)) return 3;

    AstSchema schema;
    std::string schemaRow, mismatches;
    std::size_t mismatchCount = 0;
    if (res.count("ast")) {
      const std::string schemaPath = res["ast"].as<std::string>();
      std::string error;
      if (!schema.load(schemaPath, &error)) {
        std::cerr << error << "\n";
        return 3;
      }
      mismatches = check_grammar(g.vocabulary(), schema, &mismatchCount);
      schemaRow = schemaPath + (mismatchCount == 0
          ? " - every node type and field the grammar uses is declared"
          : " - " + std::to_string(mismatchCount) + " not declared");
    }

    const Vocabulary& v = g.vocabulary();
    const Json& spec = g.lexerSpec();
    std::string out;
    out += row("grammar", path);
    out += row("rules", std::to_string(v.rules));
    out += row("node types", v.types.empty() ? "none - the grammar checks syntax only"
                                             : joined(v.types));
    // The kernel keys a field in lowercase, and the tree shows it so.
    std::vector<std::string> fields;
    for (const auto& f : v.fields) {
      const std::string key = bucle::ast::ast_lower_copy(f);
      if (std::find(fields.begin(), fields.end(), key) == fields.end()) fields.push_back(key);
    }
    out += row("fields", fields.empty() ? "none" : joined(fields));
    if (!schemaRow.empty()) out += row("schema", schemaRow);
    out += row("identifiers", flag(spec, "identifiersCaseSensitive", true)
                                  ? "case-sensitive" : "case-insensitive");
    out += row("newlines", flag(spec, "emitNewline", false) ? "tokens" : "skipped");
    out += row("directives", flag(spec, "handleDirectives", true) ? "on" : "off");
    if (spec.contains("delimiters") && spec.at("delimiters").is_array())
      for (const auto& d : spec.at("delimiters")) out += delimiter_row(d);
    // A conflict is a lesson, not a failure: the parsers backtrack past it.
    if (res["sets"].as<bool>()) out += render_sets(g, nullptr);
    write_stdout(out);
    if (mismatchCount == 0) return 0;
    std::cerr << mismatches;
    return 3;
  }
};

} // namespace

std::unique_ptr<bucle::cli::Subcommand> make_check_command() {
  return std::make_unique<CheckCmd>();
}

} // namespace bglab
