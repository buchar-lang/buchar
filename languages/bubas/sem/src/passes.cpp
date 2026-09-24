// =============================================
// File: languages\bubas\sem\src\passes.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUBAS’s Ultrasimple BUCLE Applied Syntax

#include <bucle/langs/bubas/sem/package.hpp>
#include <bucle/langs/bubas/sem/passes.hpp>
#include <bucle/langs/bubas/sem/json_hooks.hpp>

#include <bucle/compiler/sem/ops/sem_ops.hpp>
#include <bucle/compiler/sem/passes/ast_pass.hpp>
#include <bucle/compiler/sem/passes/registry.hpp>
#include <bucle/compiler/sem/helpers.hpp>
#include <bucle/compiler/sem/names.hpp>
#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/ast_node_factory.hpp>

#include <cmath>
#include <memory>
#include <string>
#include <unordered_set>
#include <vector>

namespace bucle::langs::bubas::sem {
namespace {

// ---- Dispatch-level helpers — used by match conditions and walk functions.
// Step body helpers (cfield, seq_items, extract_ident, etc.) have moved to sem_ops.cpp.

static bool nmatch(const ::bucle::ast::BaseASTNode& n, const char* expected) {
  std::string typeName;
  ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(n.nodeTypeId(), typeName);
  if (typeName == expected) return true;
  const std::string needle = std::string("::") + expected;
  return typeName.size() >= needle.size() &&
         typeName.compare(typeName.size() - needle.size(),
                          needle.size(), needle) == 0;
}

static const ::bucle::sem::Scope* own_scope(
    const ::bucle::sem::Context& sem,
    const ::bucle::ast::BaseASTNode* n) {
  if (!n) return nullptr;
  auto it = sem.owningScope.find(n);
  return it != sem.owningScope.end() ? it->second : nullptr;
}

static bool ident_role_eq(
    const ::bucle::ast::BaseASTNode& n, const char* role) {
  std::string r;
  n.getField("role", r);
  return r == role;
}

static void collect_children(
    const ::bucle::ast::BaseASTNode& n,
    std::vector<const ::bucle::ast::BaseASTNode*>& out) {
  for (const auto& fd : n.getFieldDescriptors()) {
    ::bucle::ast::FieldRole role = fd.role;
    if (role == ::bucle::ast::FieldRole::Auto && fd.getterAny)
      role = ::bucle::ast::FieldRole::Child;
    if (role != ::bucle::ast::FieldRole::Child || !fd.getterAny) continue;
    void* raw = nullptr;
    if (!fd.getterAny(const_cast<::bucle::ast::BaseASTNode*>(&n), raw) || !raw)
      continue;
    out.push_back(static_cast<const ::bucle::ast::BaseASTNode*>(raw));
  }
}

struct SemChildEdge {
  std::string fieldName;
  const ::bucle::ast::BaseASTNode* node = nullptr;
};

static void collect_child_edges(
    const ::bucle::ast::BaseASTNode& n,
    std::vector<SemChildEdge>& out) {
  for (const auto& fd : n.getFieldDescriptors()) {
    ::bucle::ast::FieldRole role = fd.role;
    if (role == ::bucle::ast::FieldRole::Auto && fd.getterAny)
      role = ::bucle::ast::FieldRole::Child;
    if (role != ::bucle::ast::FieldRole::Child || !fd.getterAny) continue;
    void* raw = nullptr;
    if (!fd.getterAny(const_cast<::bucle::ast::BaseASTNode*>(&n), raw) || !raw)
      continue;
    out.push_back({fd.name, static_cast<const ::bucle::ast::BaseASTNode*>(raw)});
  }
}

static bool field_in_list(const std::vector<std::string>& fields,
                          const std::string& fieldName) {
  for (const auto& candidate : fields)
    if (::bucle::ast::ast_lower_copy(candidate) == fieldName) return true;
  return false;
}
} // namespace

void register_bubas_semantic_passes() {
}

} // namespace bucle::langs::bubas::sem
