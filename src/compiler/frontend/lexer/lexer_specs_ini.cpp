// =============================================
// File: src\core\lexer\lexer_specs_ini.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/frontend/lexer/lexer_specs_ini.hpp>
#include <bucle/util/ini_wrapper.hpp>

// If you have the real types, include them:
#include <bucle/compiler/frontend/lexer/lexer_config.hpp> // defines LexerSpec, TerminalDef, DelimiterDef

using bucle::util::Ini;

namespace bucle::lex {

static std::string sec_terminal(size_t i){ return "Terminal."  + std::to_string(i+1); }
static std::string sec_delim   (size_t i){ return "Delimiter." + std::to_string(i+1); }
static std::string sec_incl    (size_t i){ return "IncludePath."+ std::to_string(i+1); }

bool readLexerSpecsIni(const std::string& filename, LexerSpecsDTO& out, std::string* err) {
  Ini ini;
  if (!ini.loadFromFile(filename, err)) return false;

  // [LexerSpecs]
  if (auto v = ini.get("LexerSpecs", "Name"))        out.name = *v;
  if (auto v = ini.get("LexerSpecs", "Description")) out.description = *v;

  out.identifiersCaseSensitive = ini.getBool("LexerSpecs", "IdentifiersCaseSensitive", false);
  out.skipCommentsToWhitespace = ini.getBool("LexerSpecs", "SkipCommentsToWhitespace", true);
  out.handleDirectives         = ini.getBool("LexerSpecs", "HandleDirectives", true);

  size_t tcnt = ini.getSize("LexerSpecs", "TerminalsCount",   0);
  size_t dcnt = ini.getSize("LexerSpecs", "DelimitersCount",  0);
  size_t pcnt = ini.getSize("LexerSpecs", "IncludePathsCount",0);

  out.terminals.clear();  out.terminals.resize(tcnt);
  out.delimiters.clear(); out.delimiters.resize(dcnt);
  out.includePaths.clear(); out.includePaths.resize(pcnt);

  // Terminals
  for (size_t i=0;i<tcnt;++i) {
    const auto S = sec_terminal(i);
    TerminalDTO td;
    td.spelling      = ini.get(S, "Spelling").value_or("");
    td.id            = ini.getInt(S, "id", 0);
    td.name          = ini.get(S, "name").value_or("");
    td.caseSensitive = ini.getBool(S, "caseSensitive", true);
    td.isKeyword     = ini.getBool(S, "isKeyword", false);
    out.terminals[i] = std::move(td);
  }

  // Delimiters
  for (size_t i=0;i<dcnt;++i) {
    const auto S = sec_delim(i);
    DelimiterDTO dd;
    dd.open          = ini.get(S, "open").value_or("");
    dd.close         = ini.get(S, "close").value_or("");
    dd.id            = ini.getInt(S, "id", 0);
    dd.allowNesting  = ini.getBool(S, "allowNesting", false);
    dd.allowEscapes  = ini.getBool(S, "allowEscapes", false);
    dd.includeDelims = ini.getBool(S, "includeDelims", false);
    dd.isComment     = ini.getBool(S, "isComment", false);
    dd.singleLine    = ini.getBool(S, "singleLine", false);
    out.delimiters[i]= std::move(dd);
  }

  // Include paths
  for (size_t i=0;i<pcnt;++i) {
    const auto S = sec_incl(i);
    out.includePaths[i] = ini.get(S, "path").value_or("");
  }

  return true;
}

bool writeLexerSpecsIni(const std::string& filename, const LexerSpecsDTO& spec, std::string* err) {
  Ini ini;

  // [LexerSpecs]
  if (spec.name)        ini.set("LexerSpecs", "Name", *spec.name);
  if (spec.description) ini.set("LexerSpecs", "Description", *spec.description);
  ini.setBool("LexerSpecs", "IdentifiersCaseSensitive", spec.identifiersCaseSensitive);
  ini.setBool("LexerSpecs", "SkipCommentsToWhitespace", spec.skipCommentsToWhitespace);
  ini.setBool("LexerSpecs", "HandleDirectives",         spec.handleDirectives);
  ini.setSize("LexerSpecs", "TerminalsCount",   spec.terminals.size());
  ini.setSize("LexerSpecs", "DelimitersCount",  spec.delimiters.size());
  ini.setSize("LexerSpecs", "IncludePathsCount",spec.includePaths.size());

  // Terminals
  for (size_t i=0;i<spec.terminals.size();++i) {
    const auto S = sec_terminal(i);
    const auto& t = spec.terminals[i];
    ini.set (S, "Spelling",      t.spelling);
    ini.setInt(S, "id",          t.id);
    ini.set (S, "name",          t.name);
    ini.setBool(S, "caseSensitive", t.caseSensitive);
    ini.setBool(S, "isKeyword",     t.isKeyword);
  }

  // Delimiters
  for (size_t i=0;i<spec.delimiters.size();++i) {
    const auto S = sec_delim(i);
    const auto& d = spec.delimiters[i];
    ini.set (S, "open", d.open);
    ini.set (S, "close", d.close);
    ini.setInt(S, "id",  d.id);
    ini.setBool(S, "allowNesting",  d.allowNesting);
    ini.setBool(S, "allowEscapes",  d.allowEscapes);
    ini.setBool(S, "includeDelims", d.includeDelims);
    ini.setBool(S, "isComment",     d.isComment);
    ini.setBool(S, "singleLine",    d.singleLine);
  }

  // Include paths
  for (size_t i=0;i<spec.includePaths.size();++i) {
    const auto S = sec_incl(i);
    ini.set(S, "path", spec.includePaths[i]);
  }

  return ini.saveToFile(filename, err);
}

// -------- Adapters (edit if your internal names differ) --------

bool dtoFromLexerSpec(const LexerSpec& in, LexerSpecsDTO& out) {
  // Map internal -> DTO (adjust names/types if needed)
  out.name.reset();
  out.description.reset();
  out.identifiersCaseSensitive = in.identifiersCaseSensitive;
  out.skipCommentsToWhitespace = in.skipCommentsToWhitespace;
  out.handleDirectives         = in.handleDirectives;

  out.includePaths = in.includePaths;
  out.terminals.clear();
  out.delimiters.clear();

  out.terminals.reserve(in.terminals.size());
  for (const auto& t : in.terminals) {
    TerminalDTO td;
    td.spelling      = t.spelling;
    td.id            = t.id;
    td.name          = t.name; 
    td.caseSensitive = t.caseSensitive;
    td.isKeyword     = t.isKeyword;
    out.terminals.push_back(std::move(td));
  }

  out.delimiters.reserve(in.delimiters.size());
  for (const auto& d : in.delimiters) {
    DelimiterDTO dd;
    dd.open          = d.open;
    dd.close         = d.close;
    dd.id            = d.id;
    dd.allowNesting  = d.allowNesting;
    dd.allowEscapes  = d.allowEscapes;
    dd.includeDelims = d.includeDelims;
    dd.isComment     = d.isComment;
    dd.singleLine    = d.singleLine;
    out.delimiters.push_back(std::move(dd));
  }

  return true;
}

bool dtoToLexerSpec(const LexerSpecsDTO& in, LexerSpec& out) {
  // Map DTO -> internal
  out.identifiersCaseSensitive = in.identifiersCaseSensitive;
  out.skipCommentsToWhitespace = in.skipCommentsToWhitespace;
  out.handleDirectives         = in.handleDirectives;

  out.includePaths = in.includePaths;

  out.terminals.clear();
  out.terminals.reserve(in.terminals.size());
  for (const auto& t : in.terminals) {
    TerminalDef td;
    td.spelling      = t.spelling;
    td.id            = t.id;
    td.name          = t.name;
    td.caseSensitive = t.caseSensitive;
    td.isKeyword     = t.isKeyword;
    out.terminals.push_back(std::move(td));
  }

  out.delimiters.clear();
  out.delimiters.reserve(in.delimiters.size());
  for (const auto& d : in.delimiters) {
    DelimiterDef dd;
    dd.open          = d.open;
    dd.close         = d.close;
    dd.id            = d.id;
    dd.allowNesting  = d.allowNesting;
    dd.allowEscapes  = d.allowEscapes;
    dd.includeDelims = d.includeDelims;
    dd.isComment     = d.isComment;
    dd.singleLine    = d.singleLine;
    out.delimiters.push_back(std::move(dd));
  }

  return true;
}

} // namespace bucle::lex