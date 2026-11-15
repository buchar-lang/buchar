// =============================================
// File: src\compiler\frontend\parser\lexer_presets.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/frontend/parser/lexer_presets.hpp>

#include <bucle/compiler/frontend/lexer/token_names.hpp>

#include <string>
#include <utility>

namespace bucle::parser {
namespace {

using Json = bucle::util::json::Json;

const Json& JG(const Json& o, const char* key) {
  static const Json e;
  return o.is_object() && o.contains(key) ? o.at(key) : e;
}

bool B(const Json& v, bool def) { return v.is_boolean() ? v.get<bool>() : def; }

} // namespace

bool lexer_presets_from_spec(const Json& spec, CodeParser::SpecPresets& out,
                             std::string* error) {
  // An absent key means what the engine means by it, so there is no second
  // table of defaults here for a reader to drift from.
  const bucle::lex::LexerSpec engine;
  CodeParser::SpecPresets presets;
  presets.identifiersCaseSensitive =
      B(JG(spec, "identifiersCaseSensitive"), engine.identifiersCaseSensitive);
  presets.skipCommentsToWhitespace =
      B(JG(spec, "skipCommentsToWhitespace"), engine.skipCommentsToWhitespace);
  presets.handleDirectives = B(JG(spec, "handleDirectives"), engine.handleDirectives);
  presets.emitNewline      = B(JG(spec, "emitNewline"), engine.emitNewline);

  if (spec.contains("includePaths")) {
    const auto& arr = JG(spec, "includePaths");
    if (arr.is_array()) for (const auto& e : arr) if (e.is_string())
      presets.includePaths.push_back(e.get<std::string>());
  }
  if (spec.contains("delimiters")) {
    const auto& arr = JG(spec, "delimiters");
    if (arr.is_array()) for (const auto& d : arr) if (d.is_object()) {
      bucle::lex::DelimiterDef dd;
      if (d.contains("id")) {
        if (d["id"].is_number_integer()) {
          dd.id = static_cast<bucle::lex::TokenId>(d["id"].get<int>());
        } else if (d["id"].is_string()) {
          const std::string sym = d["id"].get<std::string>();
          if (!bucle::lex::builtin_token_id_from_name(sym, dd.id)) {
            if (error)
              *error = "lexer specification: no lexer token is named '" + sym +
                       "'; a delimiter's id is a token such as TK_STRING, "
                       "TK_CHARLIT or TK_BLOCKTEXT";
            return false;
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
      if (d.contains("singleLine"))    dd.singleLine    = B(d["singleLine"],    dd.singleLine);
      presets.delimiters.push_back(std::move(dd));
    }
  }
  out = std::move(presets);
  return true;
}

} // namespace bucle::parser
