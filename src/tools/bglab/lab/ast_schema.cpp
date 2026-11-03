// =============================================
// File: src\tools\bglab\lab\ast_schema.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include "ast_schema.hpp"

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/util/json_wrapper.hpp>

#include <fstream>
#include <sstream>

namespace bglab {
namespace {

using Json = bucle::util::json::Json;

bool fail(const std::string& path, const std::string& what, std::string* error) {
  if (error) *error = path + ": error: " + what;
  return false;
}

bool is_string(const Json& j, const char* key) {
  return j.is_object() && j.contains(key) && j.at(key).is_string();
}

} // namespace

bool AstSchema::load(const std::string& path, std::string* error) {
  std::ifstream in(path, std::ios::binary);
  if (!in) return fail(path, "cannot read the schema", error);
  std::ostringstream text;
  text << in.rdbuf();
  const Json doc = Json::parse(text.str(), nullptr, /*allow_exceptions=*/false);
  if (doc.is_discarded()) return fail(path, "the schema is not valid JSON", error);
  if (!doc.is_object() || !doc.contains("batches") || !doc.at("batches").is_array())
    return fail(path, "a schema is an object with a 'batches' array", error);

  nodes_.clear();
  for (const Json& batch : doc.at("batches")) {
    if (!batch.is_object() || !batch.contains("nodes") || !batch.at("nodes").is_array())
      return fail(path, "every batch is an object with a 'nodes' array", error);
    for (const Json& n : batch.at("nodes")) {
      if (!is_string(n, "name"))
        return fail(path, "every node has a string 'name'", error);
      SchemaNode node;
      node.name = n.at("name").get<std::string>();
      if (this->node(node.name))
        return fail(path, "node type '" + node.name + "' is declared twice", error);
      if (n.contains("fields")) {
        if (!n.at("fields").is_array())
          return fail(path, "the 'fields' of '" + node.name + "' are not an array", error);
        for (const Json& f : n.at("fields")) {
          if (!is_string(f, "name") || !is_string(f, "kind"))
            return fail(path, "every field of '" + node.name +
                                  "' has a string 'name' and 'kind'", error);
          const std::string kind = f.at("kind").get<std::string>();
          if (kind != "scalar" && kind != "child")
            return fail(path, "field kind '" + kind + "' in '" + node.name +
                                  "' is neither 'scalar' nor 'child'", error);
          SchemaField field;
          field.name = bucle::ast::ast_lower_copy(f.at("name").get<std::string>());
          field.child = kind == "child";
          if (find_field(node, field.name))
            return fail(path, "field '" + field.name + "' of '" + node.name +
                                  "' is declared twice", error);
          node.fields.push_back(std::move(field));
        }
      }
      nodes_.push_back(std::move(node));
    }
  }
  return true;
}

const SchemaNode* AstSchema::node(const std::string& type) const noexcept {
  for (const SchemaNode& n : nodes_)
    if (n.name == type) return &n;
  return nullptr;
}

bool AstSchema::declares_field(const std::string& name) const noexcept {
  for (const SchemaNode& n : nodes_)
    if (find_field(n, name)) return true;
  return false;
}

const SchemaField* find_field(const SchemaNode& node, const std::string& name) noexcept {
  for (const SchemaField& f : node.fields)
    if (f.name == name) return &f;
  return nullptr;
}

} // namespace bglab
