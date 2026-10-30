// =============================================
// File: src\tools\bulab\lab\tree_render.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include "tree_render.hpp"

#include <bucle/util/json_wrapper.hpp>

#include <cstdio>

namespace bulab {
namespace {

// Box-drawing pieces, spelt as UTF-8 so the source stays ASCII.
const char* const kBranch = "\xE2\x94\x9C\xE2\x94\x80 ";   // "├─ "
const char* const kLast   = "\xE2\x94\x94\xE2\x94\x80 ";   // "└─ "
const char* const kPipe   = "\xE2\x94\x82  ";              // "│  "
const char* const kBlank  = "   ";

// A value as a C-like string literal, so an empty value, a space and a
// newline are all visible.
std::string quoted(const std::string& s) {
  std::string out = "\"";
  for (unsigned char c : s) {
    switch (c) {
      case '"':  out += "\\\""; break;
      case '\\': out += "\\\\"; break;
      case '\n': out += "\\n";  break;
      case '\r': out += "\\r";  break;
      case '\t': out += "\\t";  break;
      default:
        if (c < 0x20) {
          char buf[8];
          std::snprintf(buf, sizeof buf, "\\x%02X", c);
          out += buf;
        } else {
          out += static_cast<char>(c);
        }
    }
  }
  out += "\"";
  return out;
}

// The type, then the token the node was created on: its name, its text when
// the node carries it, and where it stands.
std::string label(const TreeNode& n) {
  std::string out = n.type;
  if (!n.hasToken) return out;
  out += "  " + n.token;
  if (!n.lexeme.empty()) out += " " + quoted(n.lexeme);
  out += "  " + std::to_string(n.line) + ":" + std::to_string(n.column);
  return out;
}

void children(const TreeNode& n, const std::string& prefix, std::string& out);

void item_lines(const TreeNode& item, const std::string& prefix, bool last, std::string& out) {
  out += prefix + (last ? kLast : kBranch) + label(item) + "\n";
  children(item, prefix + (last ? kBlank : kPipe), out);
}

void children(const TreeNode& n, const std::string& prefix, std::string& out) {
  for (std::size_t i = 0; i < n.fields.size(); ++i) {
    const TreeField& f = n.fields[i];
    const bool last = i + 1 == n.fields.size();
    const std::string head = prefix + (last ? kLast : kBranch) + f.name;
    const std::string inner = prefix + (last ? kBlank : kPipe);
    switch (f.kind) {
      case TreeField::Kind::Scalar:
        out += head + " = " + quoted(f.value) + "\n";
        break;
      case TreeField::Kind::Node:
        out += head + ": " + label(*f.node) + "\n";
        children(*f.node, inner, out);
        break;
      case TreeField::Kind::List:
        out += head + ": [" + std::to_string(f.items.size()) + "]\n";
        for (std::size_t j = 0; j < f.items.size(); ++j)
          item_lines(*f.items[j], inner, j + 1 == f.items.size(), out);
        break;
    }
  }
}

using OJson = nlohmann::ordered_json;

OJson node_json(const TreeNode& n) {
  OJson j = OJson::object();
  j["type"] = n.type;
  if (n.hasToken) {
    j["token"] = n.token;
    if (!n.lexeme.empty()) j["lexeme"] = n.lexeme;
    j["line"] = n.line;
    j["column"] = n.column;
  }
  OJson fields = OJson::array();
  for (const TreeField& f : n.fields) {
    OJson jf = OJson::object();
    jf["name"] = f.name;
    switch (f.kind) {
      case TreeField::Kind::Scalar:
        jf["value"] = f.value;
        break;
      case TreeField::Kind::Node:
        jf["node"] = node_json(*f.node);
        break;
      case TreeField::Kind::List: {
        OJson items = OJson::array();
        for (const auto& item : f.items) items.push_back(node_json(*item));
        jf["list"] = std::move(items);
        break;
      }
    }
    fields.push_back(std::move(jf));
  }
  j["fields"] = std::move(fields);
  return j;
}

} // namespace

std::string render_text(const TreeNode& root) {
  std::string out = label(root) + "\n";
  children(root, "", out);
  return out;
}

std::string render_json(const TreeNode* root, const std::string& source) {
  OJson j = OJson::object();
  j["format"] = kTreeFormat;
  j["source"] = source;
  j["root"] = root ? node_json(*root) : OJson(nullptr);
  // A lexeme is source bytes and need not be UTF-8; replace rather than fail.
  return j.dump(2, ' ', false, OJson::error_handler_t::replace) + "\n";
}

} // namespace bulab
