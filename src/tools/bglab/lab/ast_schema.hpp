// =============================================
// File: src\tools\bglab\lab\ast_schema.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BGLAB_LAB_AST_SCHEMA_HPP
#define BGLAB_LAB_AST_SCHEMA_HPP

#include <string>
#include <vector>

namespace bglab {

// The tree contract a grammar's nodes are checked against (CLI/BUCLE-LAB-4,
// DG-BUCLE-LAB-4-A): a language's AST JSON, of which bglab reads only
// `batches[].nodes[].name` and each node's `fields[].name` and `.kind`
// (`scalar` or `child`). Every other key is ignored, so a shipped AST JSON is
// a schema as it stands.
struct SchemaField {
  std::string name;   // lowercase, as the kernel keys a field
  bool child = false; // `child`: holds a node; `scalar`: holds a value
};

struct SchemaNode {
  std::string name;   // exactly as CREATE must spell it
  std::vector<SchemaField> fields;
};

class AstSchema {
public:
  // Reads `path`. False, with `*error` set to a `<path>: error: ...` line,
  // when it is not JSON or not of the shape above.
  bool load(const std::string& path, std::string* error);

  const SchemaNode* node(const std::string& type) const noexcept;
  // True when some node declares a field of this lowercase name.
  bool declares_field(const std::string& name) const noexcept;

private:
  std::vector<SchemaNode> nodes_;
};

// The field of `node` with this lowercase name, or null.
const SchemaField* find_field(const SchemaNode& node, const std::string& name) noexcept;

} // namespace bglab

#endif // BGLAB_LAB_AST_SCHEMA_HPP
