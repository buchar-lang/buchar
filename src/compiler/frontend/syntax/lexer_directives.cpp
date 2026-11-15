// =============================================
// File: src\compiler\frontend\syntax\lexer_directives.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/frontend/syntax/lexer_directives.hpp>

#include <bucle/compiler/frontend/lexer/token_names.hpp>

#include <map>
#include <string_view>
#include <utility>

namespace bucle::syntax {
namespace {

using Json = bucle::util::json::Json;
using Line = bucle::lex::LexerEngine::CapturedDirective;

const char* const kBoolKeys[] = {
  "identifiersCaseSensitive",
  "skipCommentsToWhitespace",
  "handleDirectives",
  "emitNewline",
};

const char* const kDelimiterMembers[] = {
  "id", "name", "open", "close",
  "isComment", "allowNesting", "includeDelims", "allowEscapes", "singleLine",
};

const char* const kKeyList =
  "identifiersCaseSensitive, skipCommentsToWhitespace, handleDirectives, "
  "emitNewline, includePaths, delimiters, delimiter";

bool is_space(char c) { return c == ' ' || c == '\t' || c == '\r'; }

std::string_view trim(std::string_view s) {
  while (!s.empty() && is_space(s.front())) s.remove_prefix(1);
  while (!s.empty() && is_space(s.back()))  s.remove_suffix(1);
  return s;
}

std::string where(const Line& l) {
  return l.fileName + ":" + std::to_string(l.loc.line) + ":" +
         std::to_string(l.loc.column);
}

bool fail(const Line& l, const std::string& message, std::string* error) {
  if (error) *error = where(l) + ": error: #lexer: " + message;
  return false;
}

bool is_bool_key(const std::string& key) {
  for (const char* k : kBoolKeys) if (key == k) return true;
  return false;
}

bool is_delimiter_member(const std::string& key) {
  for (const char* k : kDelimiterMembers) if (key == k) return true;
  return false;
}

// One delimiter object, checked member by member, so a misspelt member is a
// refusal rather than a silently defaulted flag.
bool check_delimiter(const Json& d, const Line& l, std::string* error) {
  if (!d.is_object())
    return fail(l, "a delimiter is a JSON object", error);
  for (auto it = d.begin(); it != d.end(); ++it) {
    if (!is_delimiter_member(it.key()))
      return fail(l, "a delimiter has no member '" + it.key() +
                     "'; it takes id, name, open, close, isComment, "
                     "allowNesting, includeDelims, allowEscapes, singleLine", error);
  }
  for (const char* k : {"open", "close"}) {
    if (!d.contains(k) || !d.at(k).is_string() || d.at(k).get<std::string>().empty())
      return fail(l, std::string("a delimiter needs a non-empty string '") + k + "'", error);
  }
  if (!d.contains("id"))
    return fail(l, "a delimiter needs an 'id', such as \"TK_STRING\"", error);
  const Json& id = d.at("id");
  if (id.is_string()) {
    bucle::lex::TokenId ignored{};
    if (!bucle::lex::builtin_token_id_from_name(id.get<std::string>(), ignored))
      return fail(l, "no lexer token is named '" + id.get<std::string>() +
                     "'; a delimiter's id is a token such as TK_STRING, "
                     "TK_CHARLIT or TK_BLOCKTEXT", error);
  } else if (!id.is_number_integer()) {
    return fail(l, "a delimiter's 'id' is a token name or an integer", error);
  }
  if (d.contains("name") && !d.at("name").is_string())
    return fail(l, "a delimiter's 'name' is a string", error);
  for (const char* k : {"isComment", "allowNesting", "includeDelims", "allowEscapes",
                        "singleLine"}) {
    if (d.contains(k) && !d.at(k).is_boolean())
      return fail(l, std::string("a delimiter's '") + k + "' is true or false", error);
  }
  return true;
}

} // namespace

bool apply_lexer_directives(Json& spec,
                            const std::vector<Line>& lines,
                            std::string* error) {
  std::map<std::string, const Line*> stated;   // key -> first line stating it
  Json scalars = Json::object();
  Json delimiters = Json::array();
  bool any = false;

  for (const Line& l : lines) {
    if (l.name != "lexer") continue;
    any = true;

    const std::string_view text = trim(l.payload);
    std::size_t split = 0;
    while (split < text.size() && !is_space(text[split])) ++split;
    const std::string key(text.substr(0, split));
    const std::string value(trim(text.substr(split)));
    if (key.empty() || value.empty())
      return fail(l, "a line is '#lexer <key> <JSON value>'", error);

    const Json parsed = Json::parse(value, nullptr, /*allow_exceptions=*/false);
    if (parsed.is_discarded())
      return fail(l, "the value of '" + key + "' is not JSON: " + value, error);

    if (key == "delimiter") {
      if (!check_delimiter(parsed, l, error)) return false;
      delimiters.push_back(parsed);
      continue;
    }

    if (key != "delimiters" && key != "includePaths" && !is_bool_key(key))
      return fail(l, "unknown key '" + key + "'; a line takes one of: " + kKeyList, error);

    if (auto it = stated.find(key); it != stated.end())
      return fail(l, "'" + key + "' is stated twice; first at " + where(*it->second), error);
    stated.emplace(key, &l);

    if (is_bool_key(key)) {
      if (!parsed.is_boolean())
        return fail(l, "'" + key + "' is true or false", error);
      scalars[key] = parsed;
    } else if (key == "includePaths") {
      if (!parsed.is_array())
        return fail(l, "'includePaths' is a JSON array of strings", error);
      for (const auto& e : parsed)
        if (!e.is_string())
          return fail(l, "'includePaths' is a JSON array of strings", error);
      scalars[key] = parsed;
    } else {  // delimiters
      if (!parsed.is_array())
        return fail(l, "'delimiters' is a JSON array of delimiter objects", error);
      for (const auto& d : parsed) {
        if (!check_delimiter(d, l, error)) return false;
        delimiters.push_back(d);
      }
    }
  }

  if (!any) return true;
  if (!spec.is_object()) spec = Json::object();
  for (auto it = scalars.begin(); it != scalars.end(); ++it) spec[it.key()] = it.value();
  if (!delimiters.empty()) spec["delimiters"] = std::move(delimiters);
  return true;
}

} // namespace bucle::syntax
