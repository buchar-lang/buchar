// =============================================
// File: src\util\ini_wrapper.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/util/ini_wrapper.hpp>
#include <algorithm>
#include <cctype>
#include <fstream>
#include <sstream>

using namespace bucle::util;

static bool needs_quote_char(char c) {
  return std::isspace((unsigned char)c) || c=='#' || c==';' || c=='=' || c=='[' || c==']';
}

std::string Ini::trim(std::string s) {
  auto issp = [](unsigned char c){ return std::isspace(c); };
  s.erase(s.begin(), std::find_if(s.begin(), s.end(), [&](unsigned char c){ return !issp(c); }));
  s.erase(std::find_if(s.rbegin(), s.rend(), [&](unsigned char c){ return !issp(c); }).base(), s.end());
  return s;
}

bool Ini::toBool(std::string v) {
  std::transform(v.begin(), v.end(), v.begin(), [](unsigned char c){ return (char)std::tolower(c); });
  return v=="1" || v=="true" || v=="yes" || v=="on";
}

std::string Ini::quoteIfNeeded(std::string_view v) {
  if (v.empty()) return ""; // empty after '=' is allowed
  bool needs = false;
  for (char c : v) { if (needs_quote_char(c)) { needs = true; break; } }
  if (!needs) return std::string(v);
  std::string out; out.reserve(v.size()+2);
  out.push_back('"');
  for (char c : v) {
    if (c=='"') out += "\\\"";
    else out.push_back(c);
  }
  out.push_back('"');
  return out;
}

bool Ini::loadFromFile(const std::string& path, std::string* err) {
  clear();
  std::ifstream f(path, std::ios::binary);
  if (!f) { if (err) *err = "Cannot open INI: " + path; return false; }

  std::string line, current;
  size_t ln = 0;
  while (std::getline(f, line)) {
    ++ln;
    if (ln==1 && line.size()>=3 && (unsigned char)line[0]==0xEF
             && (unsigned char)line[1]==0xBB && (unsigned char)line[2]==0xBF)
      line.erase(0,3);
    // strip comments ; or # (not inside quotes)
    bool inq = false;
    std::string stripped; stripped.reserve(line.size());
    for (size_t i=0;i<line.size();++i) {
      char c = line[i];
      if (c=='"' && (i==0 || line[i-1] != '\\')) inq = !inq;
      if (!inq && (c=='#' || c==';')) break;
      stripped.push_back(c);
    }
    line = trim(stripped);
    if (line.empty()) continue;

    if (line.front()=='[' && line.back()==']' && line.size()>=2) {
      current = trim(line.substr(1, line.size()-2));
      addOrGetSection(current);
      continue;
    }

    auto eq = line.find('=');
    if (eq == std::string::npos) { if (err) *err = "INI syntax error at line " + std::to_string(ln); return false; }
    std::string key = trim(line.substr(0, eq));
    std::string val = trim(line.substr(eq+1));
    // unquote "..." (with \" escapes)
    if (val.size()>=2 && val.front()=='"' && val.back()=='"') {
      std::string u; u.reserve(val.size()-2);
      for (size_t i=1;i+1<val.size();++i) {
        if (val[i]=='\\' && i+1<val.size()-1 && val[i+1]=='"'){ u.push_back('"'); ++i; }
        else u.push_back(val[i]);
      }
      val = std::move(u);
    }
    set(current, key, std::move(val));
  }
  return true;
}

bool Ini::saveToFile(const std::string& path, std::string* err) const {
  std::ofstream o(path, std::ios::binary);
  if (!o) { if (err) *err = "Cannot write INI: " + path; return false; }
  for (size_t si=0; si<sections_.size(); ++si) {
    const auto& S = sections_[si];
    if (!S.name.empty()) o << "[" << S.name << "]\n";
    for (const auto& kv : S.items) {
      o << kv.key << "=" << quoteIfNeeded(kv.value) << "\n";
    }
    if (si+1 < sections_.size()) o << "\n";
  }
  return true;
}

bool Ini::hasSection(std::string_view sec) const { return findSection(sec) != nullptr; }

Ini::Section& Ini::addOrGetSection(std::string name) {
  if (auto* s = findSection(name)) return *s;
  sections_.push_back(Section{std::move(name), {}});
  return sections_.back();
}

const Ini::Section* Ini::findSection(std::string_view sec) const {
  for (const auto& s : sections_) if (s.name == sec) return &s;
  return nullptr;
}
Ini::Section* Ini::findSection(std::string_view sec) {
  for (auto& s : sections_) if (s.name == sec) return &s;
  return nullptr;
}

std::optional<std::string> Ini::get(std::string_view sec, std::string_view key) const {
  if (auto* s = findSection(sec)) {
    for (const auto& kv : s->items) if (kv.key == key) return kv.value;
  }
  return std::nullopt;
}

void Ini::set(std::string_view sec, std::string_view key, std::string value) {
  auto& S = addOrGetSection(std::string(sec));
  for (auto& kv : S.items) if (kv.key == key) { kv.value = std::move(value); return; }
  S.items.push_back({std::string(key), std::move(value)});
}

bool   Ini::getBool(std::string_view s, std::string_view k, bool def) const {
  auto v = get(s,k); return v ? toBool(*v) : def;
}
int    Ini::getInt (std::string_view s, std::string_view k, int def) const {
  auto v = get(s,k); if (!v) return def; try { return std::stoi(*v);} catch(...) { return def; }
}
size_t Ini::getSize(std::string_view s, std::string_view k, size_t def) const {
  auto v = get(s,k); if (!v) return def; try { return static_cast<size_t>(std::stoll(*v)); } catch(...) { return def; }
}
void Ini::setBool(std::string_view s, std::string_view k, bool v) { set(s,k, v ? "1":"0"); }
void Ini::setInt (std::string_view s, std::string_view k, int  v) { set(s,k, std::to_string(v)); }
void Ini::setSize(std::string_view s, std::string_view k, size_t v){ set(s,k, std::to_string(v)); }
