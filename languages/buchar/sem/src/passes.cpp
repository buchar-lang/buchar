// =============================================
// File: languages\buchar\sem\src\passes.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/sem/package.hpp>
#include <bucle/langs/buchar/sem/passes.hpp>
#include <bucle/langs/buchar/sem/json_hooks.hpp>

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
#include <utility>
#include <vector>

namespace bucle::langs::buchar::sem {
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
static bool buchar_build_scopes_process(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  const auto& pkg = get_buchar_semantic_package();
  ::bucle::sem::SemOpState _s{pkg, sem, &node, encl};
  (void)_s; (void)encl;
  // rule: program_global_scope
  if (nmatch(node, "ProgramASTNode")) {
      ::bucle::sem::ops::impl_sem_create_scope(_s, ::bucle::sem::ScopeKind::Global, nullptr);
      ::bucle::sem::ops::impl_sem_set_owning_scope(_s);
      return true;
  }
  // rule: def_function_scope
  if (nmatch(node, "DefFunctionDeclASTNode")) {
      ::bucle::sem::ops::impl_sem_create_scope(_s, ::bucle::sem::ScopeKind::Routine, encl);
      ::bucle::sem::ops::impl_sem_set_owning_scope(_s);
      return true;
  }
  // rule: expr_decl_scope
  if (nmatch(node, "ExpressionDeclASTNode")) {
      ::bucle::sem::ops::impl_sem_create_scope(_s, ::bucle::sem::ScopeKind::Block, encl);
      ::bucle::sem::ops::impl_sem_set_owning_scope(_s);
      return true;
  }
  // rule: if_block_scope
  if (nmatch(node, "IfASTNode")) {
      ::bucle::sem::ops::impl_sem_create_scope(_s, ::bucle::sem::ScopeKind::Block, encl);
      ::bucle::sem::ops::impl_sem_set_owning_scope(_s);
      ::bucle::sem::ops::impl_sem_create_child_block_scope(_s, "THEN_BODY");
      ::bucle::sem::ops::impl_sem_create_child_block_scope(_s, "ELSE_BODY");
      return true;
  }
  // rule: while_block_scope
  if (nmatch(node, "WhileASTNode")) {
      ::bucle::sem::ops::impl_sem_create_scope(_s, ::bucle::sem::ScopeKind::Block, encl);
      ::bucle::sem::ops::impl_sem_set_owning_scope(_s);
      return true;
  }
  // rule: using_scope
  if (nmatch(node, "UsingDeclASTNode")) {
      ::bucle::sem::ops::impl_sem_create_scope(_s, ::bucle::sem::ScopeKind::Using, encl);
      ::bucle::sem::ops::impl_sem_set_owning_scope(_s);
      return true;
  }
  // rule: rebase_scope
  if (nmatch(node, "RebaseDeclASTNode")) {
      ::bucle::sem::ops::impl_sem_create_scope(_s, ::bucle::sem::ScopeKind::Rebase, encl);
      ::bucle::sem::ops::impl_sem_set_owning_scope(_s);
      return true;
  }
  // rule: show_scope
  if (nmatch(node, "ShowDeclASTNode")) {
      ::bucle::sem::ops::impl_sem_create_scope(_s, ::bucle::sem::ScopeKind::Show, encl);
      ::bucle::sem::ops::impl_sem_set_owning_scope(_s);
      return true;
  }
  // rule: match_block_scope
  if (nmatch(node, "MatchASTNode")) {
      ::bucle::sem::ops::impl_sem_create_scope(_s, ::bucle::sem::ScopeKind::Block, encl);
      ::bucle::sem::ops::impl_sem_set_owning_scope(_s);
      ::bucle::sem::ops::impl_sem_create_child_block_scope(_s, "OTHERWISE");
      return true;
  }
  // rule: match_type_case_block_scope
  if (nmatch(node, "TypeCaseItemASTNode")) {
      ::bucle::sem::ops::impl_sem_create_scope(_s, ::bucle::sem::ScopeKind::Block, encl);
      ::bucle::sem::ops::impl_sem_set_owning_scope(_s);
      return true;
  }
  // rule: match_case_block_scope
  if (nmatch(node, "CaseItemASTNode")) {
      ::bucle::sem::ops::impl_sem_create_child_block_scope(_s, "BODY");
      return true;
  }
  // rule: for_block_scope
  if (nmatch(node, "ForASTNode")) {
      ::bucle::sem::ops::impl_sem_create_scope(_s, ::bucle::sem::ScopeKind::Block, encl);
      ::bucle::sem::ops::impl_sem_set_owning_scope(_s);
      return true;
  }
  // rule: with_block_scope
  if (nmatch(node, "WithASTNode")) {
      ::bucle::sem::ops::impl_sem_create_scope(_s, ::bucle::sem::ScopeKind::Block, encl);
      ::bucle::sem::ops::impl_sem_set_owning_scope(_s);
      return true;
  }
  return true;
}

static bool buchar_build_scopes_walk(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  if (encl && sem.owningScope.find(&node) == sem.owningScope.end())
    sem.owningScope[&node] = encl;
  if (!buchar_build_scopes_process(node, sem, encl)) return false;
  const ::bucle::sem::Scope* childScope = encl;
  auto _scit = sem.owningScope.find(&node);
  if (_scit != sem.owningScope.end()) childScope = _scit->second;
  std::vector<const ::bucle::ast::BaseASTNode*> _ch;
  collect_children(node, _ch);
  for (const auto* c : _ch)
    if (c && !buchar_build_scopes_walk(*c, sem, childScope)) return false;
  return true;
}

static bool buchar_collect_decls_process(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  const auto& pkg = get_buchar_semantic_package();
  ::bucle::sem::SemOpState _s{pkg, sem, &node, encl};
  (void)_s; (void)encl;
  // rule: declare_io_names
  if (nmatch(node, "ProgramASTNode")) {
      hook_buchar_declare_io_names(_s);
      hook_buchar_declare_net_names(_s);
      hook_buchar_declare_proc_names(_s);
      hook_buchar_declare_direct_names(_s);
  }
  // rule: declare_let_value
  if (nmatch(node, "LetValueDeclASTNode")) {
      { static constexpr bool kMut_NAME = false;
      ::bucle::sem::ops::impl_sem_declare_symbol(_s, "NAME", ::bucle::sem::SymbolKind::Variable, encl, true, &kMut_NAME); }
      return true;
  }
  // rule: declare_var_value
  if (nmatch(node, "VarValueDeclASTNode")) {
      ::bucle::sem::ops::impl_sem_declare_symbol(_s, "NAME", ::bucle::sem::SymbolKind::Variable, encl, true);
      return true;
  }
  // rule: declare_grouped_value
  if (nmatch(node, "GroupedValueDeclASTNode")) {
      hook_buchar_declare_grouped_value(_s);
      return true;
  }
  // rule: declare_type_decl
  if (nmatch(node, "TypeDeclASTNode")) {
      { static constexpr bool kMut_NAME = false;
      ::bucle::sem::ops::impl_sem_declare_symbol(_s, "NAME", ::bucle::sem::SymbolKind::TypeName, encl, true, &kMut_NAME); }
      return true;
  }
  // rule: declare_enum_values
  if (nmatch(node, "EnumTypeASTNode")) {
      ::bucle::sem::ops::impl_sem_declare_enum_values(_s, "VALUES");
  }
  // rule: declare_def_function
  if (nmatch(node, "DefFunctionDeclASTNode")) {
      ::bucle::sem::ops::impl_sem_declare_symbol(_s, "NAME", ::bucle::sem::SymbolKind::Function, encl, true);
      return true;
  }
  // rule: declare_def_params
  if (nmatch(node, "DefParamASTNode")) {
      ::bucle::sem::ops::impl_sem_declare_symbol(_s, "NAME", ::bucle::sem::SymbolKind::Parameter, own_scope(sem, &node), true);
      return true;
  }
  // rule: declare_let_symbolic
  if (nmatch(node, "ExpressionDeclASTNode")) {
      { static constexpr bool kMut_NAME = false;
      ::bucle::sem::ops::impl_sem_declare_symbol(_s, "NAME", ::bucle::sem::SymbolKind::Variable, encl, true, &kMut_NAME); }
      return true;
  }
  // rule: declare_formal_param
  if (nmatch(node, "FormalParamASTNode")) {
      hook_buchar_declare_formal_param(_s);
      return true;
  }
  // rule: declare_basedim
  if (nmatch(node, "BasedimDeclASTNode")) {
      hook_buchar_declare_basedim(_s);
      return true;
  }
  // rule: declare_dim
  if (nmatch(node, "DimDeclASTNode")) {
      hook_buchar_declare_dim(_s);
      return true;
  }
  // rule: declare_unit
  if (nmatch(node, "UnitDeclASTNode")) {
      hook_buchar_declare_unit(_s);
      return true;
  }
  // rule: declare_tuple_unpack
  if (nmatch(node, "TupleUnpackASTNode")) {
      hook_buchar_declare_tuple_unpack(_s);
      return true;
  }
  // rule: declare_prefix
  if (nmatch(node, "PrefixDeclASTNode")) {
      hook_buchar_declare_prefix(_s);
      return true;
  }
  // rule: declare_using_context
  if (nmatch(node, "UsingDeclASTNode")) {
      hook_buchar_declare_using_context(_s);
      return true;
  }
  // rule: declare_rules_block
  if (nmatch(node, "RulesDeclASTNode")) {
      hook_buchar_declare_rules(_s);
      return true;
  }
  // rule: declare_rebase_block
  if (nmatch(node, "RebaseDeclASTNode")) {
      hook_buchar_declare_rebase(_s);
      return true;
  }
  // rule: declare_show_block
  if (nmatch(node, "ShowDeclASTNode")) {
      hook_buchar_declare_show(_s);
      return true;
  }
  // rule: declare_type_case_binding
  if (nmatch(node, "TypeCaseItemASTNode")) {
      { static constexpr bool kMut_NAME = false;
      ::bucle::sem::ops::impl_sem_declare_symbol(_s, "NAME", ::bucle::sem::SymbolKind::Variable, own_scope(sem, &node), true, &kMut_NAME); }
      return true;
  }
  // rule: declare_for_var
  if (nmatch(node, "ForASTNode")) {
      { static constexpr bool kMut_NAME = true;
      ::bucle::sem::ops::impl_sem_declare_symbol(_s, "NAME", ::bucle::sem::SymbolKind::Variable, own_scope(sem, &node), true, &kMut_NAME); }
      hook_buchar_declare_for_var_int_type(_s);
      hook_buchar_declare_for_indices(_s);
      return true;
  }
  return true;
}

static bool buchar_collect_decls_walk(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  if (encl && sem.owningScope.find(&node) == sem.owningScope.end())
    sem.owningScope[&node] = encl;
  if (!buchar_collect_decls_process(node, sem, encl)) return false;
  const ::bucle::sem::Scope* childScope = encl;
  auto _scit = sem.owningScope.find(&node);
  if (_scit != sem.owningScope.end()) childScope = _scit->second;
  std::vector<const ::bucle::ast::BaseASTNode*> _ch;
  collect_children(node, _ch);
  for (const auto* c : _ch)
    if (c && !buchar_collect_decls_walk(*c, sem, childScope)) return false;
  return true;
}

static bool buchar_validate_reserved_names_process(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  const auto& pkg = get_buchar_semantic_package();
  ::bucle::sem::SemOpState _s{pkg, sem, &node, encl};
  (void)_s; (void)encl;
  // rule: check_reserved_names
  if (nmatch(node, "ProgramASTNode")) {
      hook_buchar_validate_reserved_names(_s);
      hook_buchar_validate_module_aliases(_s);
      return true;
  }
  return true;
}

static bool buchar_validate_reserved_names_walk(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  if (encl && sem.owningScope.find(&node) == sem.owningScope.end())
    sem.owningScope[&node] = encl;
  if (!buchar_validate_reserved_names_process(node, sem, encl)) return false;
  const ::bucle::sem::Scope* childScope = encl;
  auto _scit = sem.owningScope.find(&node);
  if (_scit != sem.owningScope.end()) childScope = _scit->second;
  std::vector<const ::bucle::ast::BaseASTNode*> _ch;
  collect_children(node, _ch);
  for (const auto* c : _ch)
    if (c && !buchar_validate_reserved_names_walk(*c, sem, childScope)) return false;
  return true;
}

static bool buchar_resolve_names_process(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  const auto& pkg = get_buchar_semantic_package();
  ::bucle::sem::SemOpState _s{pkg, sem, &node, encl};
  (void)_s; (void)encl;
  // rule: bind_identifier_uses
  if (nmatch(node, "IdentifierASTNode") && !(ident_role_eq(node, "let_name")) && !(ident_role_eq(node, "var_name")) && !(ident_role_eq(node, "def_name")) && !(ident_role_eq(node, "param_name")) && !(ident_role_eq(node, "for_name")) && !(ident_role_eq(node, "tuple_target_decl")) && !(ident_role_eq(node, "module_path")) && !(ident_role_eq(node, "field_name")) && !(ident_role_eq(node, "arg_name")) && !(sem.resolvedSymbol.count(&node) > 0)) {
      ::bucle::sem::ops::impl_sem_bind_identifier(_s, own_scope(sem, &node));
      hook_buchar_resolve_imported_identifier(_s);
  }
  return true;
}

static bool buchar_resolve_names_walk(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  if (encl && sem.owningScope.find(&node) == sem.owningScope.end())
    sem.owningScope[&node] = encl;
  if (!buchar_resolve_names_process(node, sem, encl)) return false;
  const ::bucle::sem::Scope* childScope = encl;
  auto _scit = sem.owningScope.find(&node);
  if (_scit != sem.owningScope.end()) childScope = _scit->second;
  std::vector<const ::bucle::ast::BaseASTNode*> _ch;
  collect_children(node, _ch);
  for (const auto* c : _ch)
    if (c && !buchar_resolve_names_walk(*c, sem, childScope)) return false;
  return true;
}

static bool buchar_check_forward_refs_process(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  const auto& pkg = get_buchar_semantic_package();
  ::bucle::sem::SemOpState _s{pkg, sem, &node, encl};
  (void)_s; (void)encl;
  // rule: check_variable_forward_refs
  if (nmatch(node, "ProgramASTNode")) {
      hook_buchar_check_forward_refs(_s);
      return true;
  }
  return true;
}

static bool buchar_check_forward_refs_walk(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  if (encl && sem.owningScope.find(&node) == sem.owningScope.end())
    sem.owningScope[&node] = encl;
  if (!buchar_check_forward_refs_process(node, sem, encl)) return false;
  const ::bucle::sem::Scope* childScope = encl;
  auto _scit = sem.owningScope.find(&node);
  if (_scit != sem.owningScope.end()) childScope = _scit->second;
  std::vector<const ::bucle::ast::BaseASTNode*> _ch;
  collect_children(node, _ch);
  for (const auto* c : _ch)
    if (c && !buchar_check_forward_refs_walk(*c, sem, childScope)) return false;
  return true;
}

static bool buchar_resolve_builtins_process(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  const auto& pkg = get_buchar_semantic_package();
  ::bucle::sem::SemOpState _s{pkg, sem, &node, encl};
  (void)_s; (void)encl;
  // rule: bind_builtin_call
  if (nmatch(node, "CallASTNode")) {
      ::bucle::sem::ops::impl_sem_bind_builtin(_s, "CALLEE", true);
  }
  // rule: bind_value_builtin_identifier
  if (nmatch(node, "IdentifierASTNode") && !(ident_role_eq(node, "let_name")) && !(ident_role_eq(node, "var_name")) && !(ident_role_eq(node, "def_name")) && !(ident_role_eq(node, "param_name")) && !(ident_role_eq(node, "for_name")) && !(ident_role_eq(node, "tuple_target_decl")) && !(ident_role_eq(node, "module_path")) && !(ident_role_eq(node, "field_name")) && !(ident_role_eq(node, "arg_name")) && !(sem.resolvedCall.count(&node) > 0) && !(sem.resolvedSymbol.count(&node) > 0)) {
      ::bucle::sem::ops::impl_sem_bind_builtin_identifier(_s, "valueBuiltins");
  }
  // rule: validate_call
  if (nmatch(node, "CallASTNode")) {
      hook_buchar_validate_call(_s);
  }
  return true;
}

static bool buchar_resolve_builtins_walk(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  if (encl && sem.owningScope.find(&node) == sem.owningScope.end())
    sem.owningScope[&node] = encl;
  if (!buchar_resolve_builtins_process(node, sem, encl)) return false;
  const ::bucle::sem::Scope* childScope = encl;
  auto _scit = sem.owningScope.find(&node);
  if (_scit != sem.owningScope.end()) childScope = _scit->second;
  std::vector<const ::bucle::ast::BaseASTNode*> _ch;
  collect_children(node, _ch);
  for (const auto* c : _ch)
    if (c && !buchar_resolve_builtins_walk(*c, sem, childScope)) return false;
  return true;
}

static bool buchar_resolve_types_process(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  const auto& pkg = get_buchar_semantic_package();
  ::bucle::sem::SemOpState _s{pkg, sem, &node, encl};
  (void)_s; (void)encl;
  // rule: let_value_decl_type
  if (nmatch(node, "LetValueDeclASTNode")) {
      hook_buchar_propagate_name_type(_s);
      hook_buchar_apply_source_unit(_s);
      hook_buchar_validate_typed_decl_type_is_dim(_s);
      hook_buchar_validate_static_array_decl(_s);
      hook_buchar_propagate_let_const_value(_s);
  }
  // rule: var_value_decl_type
  if (nmatch(node, "VarValueDeclASTNode")) {
      hook_buchar_propagate_name_type(_s);
      hook_buchar_apply_source_unit(_s);
      hook_buchar_validate_typed_decl_type_is_dim(_s);
      hook_buchar_validate_static_array_decl(_s);
  }
  // rule: grouped_value_decl_type
  if (nmatch(node, "GroupedValueDeclASTNode")) {
      hook_buchar_resolve_grouped_value_types(_s);
      hook_buchar_validate_typed_decl_type_is_dim(_s);
  }
  // rule: def_param_type
  if (nmatch(node, "DefParamASTNode")) {
      hook_buchar_propagate_name_type(_s);
  }
  // rule: def_function_type
  if (nmatch(node, "DefFunctionDeclASTNode")) {
      hook_buchar_resolve_def_fn_type(_s);
  }
  // rule: def_type_spec_type
  if (nmatch(node, "DefTypeSpecASTNode")) {
      hook_buchar_resolve_def_type_spec(_s);
      return true;
  }
  // rule: enum_type_resolve
  if (nmatch(node, "EnumTypeASTNode")) {
      ::bucle::sem::ops::impl_sem_resolve_enum_type_spec(_s, "VALUES");
  }
  // rule: type_decl_resolve
  if (nmatch(node, "TypeDeclASTNode")) {
      hook_buchar_resolve_type_decl(_s);
      return true;
  }
  // rule: for_var_type
  if (nmatch(node, "ForASTNode")) {
      hook_buchar_set_for_var_int_type(_s);
      hook_buchar_validate_for_indices(_s);
      hook_buchar_check_foreach_structural_mutation(_s);
  }
  // rule: quantity_array_type
  if (nmatch(node, "QuantityArrayTypeASTNode")) {
      hook_buchar_resolve_quantity_array_type(_s);
  }
  // rule: static_array_type_resolve
  if (nmatch(node, "StaticArrayTypeASTNode")) {
      hook_buchar_resolve_static_array_type(_s);
  }
  // rule: dynarray_type_resolve
  if (nmatch(node, "DynArrayTypeASTNode")) {
      hook_buchar_resolve_dynarray_type(_s);
  }
  // rule: view_type_resolve
  if (nmatch(node, "ViewTypeASTNode")) {
      hook_buchar_resolve_view_type(_s);
  }
  // rule: sparsearray_type_resolve
  if (nmatch(node, "SparseArrayTypeASTNode")) {
      hook_buchar_resolve_sparsearray_type(_s);
  }
  // rule: sparsematrix_type_resolve
  if (nmatch(node, "SparseMatrixTypeASTNode")) {
      hook_buchar_resolve_sparsematrix_type(_s);
  }
  // rule: view_ctor_resolve
  if (nmatch(node, "ViewConstructorASTNode")) {
      hook_buchar_resolve_view_ctor(_s);
  }
  // rule: char_literal_resolve
  if (nmatch(node, "CharLiteralASTNode")) {
      hook_buchar_resolve_char_literal(_s);
  }
  // rule: string_slice_resolve
  if (nmatch(node, "StringSliceASTNode")) {
      hook_buchar_resolve_string_slice(_s);
  }
  // rule: ref_type_resolve
  if (nmatch(node, "RefTypeASTNode")) {
      hook_buchar_resolve_ref_type(_s);
  }
  // rule: ref_expr_resolve
  if (nmatch(node, "RefExprASTNode")) {
      hook_buchar_resolve_ref_expr(_s);
  }
  // rule: list_type_resolve
  if (nmatch(node, "ListTypeASTNode")) {
      hook_buchar_resolve_list_type(_s);
  }
  // rule: list_constructor_resolve
  if (nmatch(node, "ListConstructorASTNode")) {
      hook_buchar_resolve_list_constructor(_s);
  }
  // rule: set_type_resolve
  if (nmatch(node, "SetTypeASTNode")) {
      hook_buchar_resolve_set_type(_s);
  }
  // rule: set_constructor_resolve
  if (nmatch(node, "SetConstructorASTNode")) {
      hook_buchar_resolve_set_constructor(_s);
  }
  // rule: assoc_type_resolve
  if (nmatch(node, "AssocTypeASTNode")) {
      hook_buchar_resolve_assoc_type(_s);
  }
  // rule: assoc_constructor_resolve
  if (nmatch(node, "AssocConstructorASTNode")) {
      hook_buchar_resolve_assoc_constructor(_s);
  }
  // rule: bare_array_type_reject
  if (nmatch(node, "ArrayTypeASTNode")) {
      hook_buchar_reject_bare_array(_s);
  }
  // rule: array_constructor_resolve
  if (nmatch(node, "ArrayConstructorASTNode")) {
      hook_buchar_resolve_array_constructor(_s);
  }
  // rule: dynarray_constructor_resolve
  if (nmatch(node, "DynArrayConstructorASTNode")) {
      hook_buchar_resolve_dynarray_constructor(_s);
  }
  // rule: sparsematrix_constructor_resolve
  if (nmatch(node, "SparseMatrixConstructorASTNode")) {
      hook_buchar_resolve_sparsematrix_constructor(_s);
  }
  // rule: fixed_string_type_resolve
  if (nmatch(node, "FixedStringTypeASTNode")) {
      hook_buchar_resolve_fixed_string_type(_s);
  }
  // rule: tuple_type_resolve
  if (nmatch(node, "TupleTypeASTNode")) {
      hook_buchar_resolve_tuple_type(_s);
  }
  // rule: tuple_literal_type
  if (nmatch(node, "TupleLiteralASTNode")) {
      hook_buchar_resolve_tuple_literal_type(_s);
  }
  // rule: tuple_unpack_types
  if (nmatch(node, "TupleUnpackASTNode")) {
      hook_buchar_resolve_tuple_unpack_types(_s);
  }
  // rule: primitive_type_node
  if (nmatch(node, "PrimitiveTypeASTNode")) {
      ::bucle::sem::ops::impl_sem_set_type_from_scalar_field(_s, "name");
      hook_buchar_resolve_variant_type(_s);
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
  }
  // rule: variant_is_type
  if (nmatch(node, "VariantIsASTNode")) {
      hook_buchar_resolve_variant_is(_s);
  }
  // rule: variant_as_type
  if (nmatch(node, "VariantAsASTNode")) {
      hook_buchar_resolve_variant_as(_s);
  }
  // rule: variant_type_case
  if (nmatch(node, "TypeCaseItemASTNode")) {
      hook_buchar_resolve_variant_type_case(_s);
  }
  // rule: variant_match_contract
  if (nmatch(node, "MatchASTNode")) {
      hook_buchar_validate_variant_match(_s);
  }
  // rule: number_literal
  if (nmatch(node, "NumberLiteralASTNode")) {
      ::bucle::sem::ops::impl_sem_infer_number_type_and_const(_s, "value");
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
  }
  // rule: bool_literal
  if (nmatch(node, "BoolLiteralASTNode")) {
      ::bucle::sem::ops::impl_sem_set_type(_s, "bool");
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
      ::bucle::sem::ops::impl_sem_set_const_literal(_s, ::bucle::sem::ConstValue::Kind::Bool, "text");
  }
  // rule: string_literal
  if (nmatch(node, "StringLiteralASTNode")) {
      ::bucle::sem::ops::impl_sem_set_type(_s, "string");
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
  }
  // rule: identifier_type_from_builtin
  if (nmatch(node, "IdentifierASTNode") && sem.resolvedCall.count(&node) > 0) {
      ::bucle::sem::ops::impl_sem_set_type_from_builtin_call_table(_s, "builtinReturnTypes", "");
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
  }
  // rule: identifier_type_from_symbol
  if (nmatch(node, "IdentifierASTNode") && !(sem.resolvedCall.count(&node) > 0)) {
      ::bucle::sem::ops::impl_sem_set_type_and_category_from_symbol(_s);
      hook_buchar_type_function_name_as_value(_s);
      hook_buchar_ref_transparent_deref(_s);
  }
  // rule: unary_operator_type
  if (nmatch(node, "UnaryOpASTNode")) {
      ::bucle::sem::ops::impl_sem_apply_unary_operator_typing(_s, "op", "OPERAND", "unaryOperatorTyping");
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
      hook_buchar_integer_unary_op(_s);
      hook_buchar_quantity_unary_op(_s);
      hook_buchar_operand_type_error(_s);
  }
  // rule: binary_operator_type
  if (nmatch(node, "BinaryOpASTNode")) {
      ::bucle::sem::ops::impl_sem_apply_binary_operator_typing(_s, "op", "LHS", "RHS", "binaryOperatorTyping");
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
      hook_buchar_integer_binary_op(_s);
      hook_buchar_integer_promotion_warn(_s);
      hook_buchar_power_exponent(_s);
      hook_buchar_quantity_binary_op(_s);
      hook_buchar_linalg_binary_op(_s);
      hook_buchar_string_binary_op(_s);
      hook_buchar_record_binary_op(_s);
      hook_buchar_variant_binary_op(_s);
      hook_buchar_enum_binary_op(_s);
      hook_buchar_complex_binary_op(_s);
      hook_buchar_operand_type_error(_s);
  }
  // rule: call_type
  if (nmatch(node, "CallASTNode")) {
      ::bucle::sem::ops::impl_sem_set_type_from_callee_return_type(_s, "CALLEE");
      hook_buchar_reject_call_before_definition(_s);
      ::bucle::sem::ops::impl_sem_set_type_from_builtin_call_table(_s, "builtinReturnTypes", "ARGS");
      hook_buchar_narrow_cast_type(_s);
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
      hook_buchar_real_literal_call_arguments(_s);
      hook_buchar_ref_call_arguments(_s);
      ::bucle::sem::ops::impl_sem_validate_call_arguments(_s, "CALLEE", "ARGS", "VALUE", true, false, "", "", "");
      hook_buchar_linalg_call_type(_s);
      hook_buchar_direct_call_type(_s);
      hook_buchar_swap_call_type(_s);
      hook_buchar_resolve_record_construct(_s);
      hook_buchar_math_fn_dimensionless_check(_s);
      hook_buchar_validate_value_builtin(_s);
      hook_buchar_validate_enum_builtin(_s);
      hook_buchar_validate_chr_builtin(_s);
      hook_buchar_validate_clock_builtin(_s);
      hook_buchar_validate_argument_builtin(_s);
      hook_buchar_validate_complex_builtin(_s);
      hook_buchar_io_call_type(_s);
      hook_buchar_net_call_type(_s);
      hook_buchar_proc_call_type(_s);
  }
  // rule: dim_name_type
  if (nmatch(node, "DimNameASTNode")) {
      hook_buchar_resolve_dim_type(_s);
  }
  // rule: dim_binary_op_type
  if (nmatch(node, "DimBinaryOpASTNode")) {
      hook_buchar_resolve_dim_type(_s);
  }
  // rule: dim_power_type
  if (nmatch(node, "DimPowerASTNode")) {
      hook_buchar_resolve_dim_type(_s);
  }
  // rule: quantity_type_node
  if (nmatch(node, "QuantityTypeASTNode")) {
      hook_buchar_resolve_dim_type(_s);
  }
  // rule: primitive_type_as_dim
  if (nmatch(node, "PrimitiveTypeASTNode")) {
      hook_buchar_resolve_primitive_as_dim(_s);
  }
  // rule: formal_param_type
  if (nmatch(node, "FormalParamASTNode")) {
      hook_buchar_propagate_formal_type(_s);
  }
  // rule: member_expr_type
  if (nmatch(node, "MemberExprASTNode")) {
      hook_buchar_io_member_type(_s);
      hook_buchar_net_member_type(_s);
      hook_buchar_resolve_member_expr_type(_s);
  }
  // rule: subscript_type
  if (nmatch(node, "SubscriptASTNode")) {
      hook_buchar_resolve_subscript_type(_s);
  }
  // rule: assignment_target_validation
  if (nmatch(node, "AssignmentASTNode")) {
      hook_buchar_validate_assignment_target(_s);
      hook_buchar_validate_assignment_type(_s);
  }
  // rule: aug_assignment_target_validation
  if (nmatch(node, "AugAssignASTNode")) {
      hook_buchar_validate_assignment_target(_s);
      hook_buchar_aug_assign_binary_typing(_s);
      hook_buchar_integer_binary_op(_s);
      hook_buchar_integer_promotion_warn(_s);
      hook_buchar_quantity_binary_op(_s);
      hook_buchar_linalg_binary_op(_s);
      hook_buchar_string_binary_op(_s);
      hook_buchar_record_binary_op(_s);
      hook_buchar_variant_binary_op(_s);
      hook_buchar_enum_binary_op(_s);
      hook_buchar_complex_binary_op(_s);
      hook_buchar_operand_type_error(_s);
      hook_buchar_validate_aug_assignment_type(_s);
  }
  // rule: show_block_assign_check
  if (nmatch(node, "AssignmentASTNode")) {
      hook_buchar_validate_no_pq_assign_in_show(_s);
  }
  // rule: show_block_aug_assign_check
  if (nmatch(node, "AugAssignASTNode")) {
      hook_buchar_validate_no_pq_assign_in_show(_s);
  }
  // rule: let_symbolic_decl_check
  if (nmatch(node, "ExpressionDeclASTNode")) {
      hook_buchar_check_let_symbolic_decl(_s);
  }
  // rule: symbolic_op_check
  if (nmatch(node, "SymbolicASTNode")) {
      hook_buchar_check_symbolic_op(_s);
  }
  // rule: return_statement_type_check
  if (nmatch(node, "ReturnASTNode")) {
      hook_buchar_check_return_type(_s);
  }
  // rule: program_frame_storage_check
  if (nmatch(node, "ProgramASTNode")) {
      hook_buchar_check_frame_storage(_s);
  }
  // rule: validate_typed_call
  if (nmatch(node, "CallASTNode")) {
      hook_buchar_validate_typed_call(_s);
      hook_buchar_validate_fixed_string_call_arguments(_s);
  }
  // rule: reject_named_argument
  if ((nmatch(node, "CallASTNode") || nmatch(node, "MemberExprASTNode") || nmatch(node, "ArrayConstructorASTNode") || nmatch(node, "DynArrayConstructorASTNode") || nmatch(node, "ListConstructorASTNode") || nmatch(node, "SetConstructorASTNode") || nmatch(node, "AssocConstructorASTNode") || nmatch(node, "SparseMatrixConstructorASTNode") || nmatch(node, "ViewConstructorASTNode"))) {
      hook_buchar_reject_named_argument(_s);
  }
  // rule: resolve_symbolic_call
  if ((nmatch(node, "LetValueDeclASTNode") || nmatch(node, "VarValueDeclASTNode"))) {
      hook_buchar_resolve_symbolic_call(_s);
  }
  // rule: quantity_binding_in_using
  if ((nmatch(node, "LetValueDeclASTNode") || nmatch(node, "VarValueDeclASTNode") || nmatch(node, "GroupedValueDeclASTNode") || nmatch(node, "TupleUnpackASTNode") || nmatch(node, "ForASTNode"))) {
      hook_buchar_require_quantity_in_using(_s);
  }
  // rule: check_unused_status
  if ((nmatch(node, "StmtItemASTNode") || nmatch(node, "SequenceItemASTNode"))) {
      hook_buchar_check_unused_status(_s);
  }
  return true;
}

static bool buchar_resolve_types_walk(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl,
    std::vector<std::pair<const ::bucle::ast::BaseASTNode*,
                          const ::bucle::sem::Scope*>>& _after) {
  if (encl && sem.owningScope.find(&node) == sem.owningScope.end())
    sem.owningScope[&node] = encl;
  const ::bucle::sem::Scope* childScope = encl;
  auto _scit = sem.owningScope.find(&node);
  if (_scit != sem.owningScope.end()) childScope = _scit->second;
  if (nmatch(node, "ForASTNode")) {
    static const std::vector<std::string> _deferred_fields_0 = {"WHERE", "BODY"};
    std::vector<SemChildEdge> _edges;
    collect_child_edges(node, _edges);
    for (const auto& c : _edges)
      if (c.node && !field_in_list(_deferred_fields_0, c.fieldName) && !buchar_resolve_types_walk(*c.node, sem, childScope, _after)) return false;
    if (!buchar_resolve_types_process(node, sem, encl)) return false;
    for (const auto& c : _edges)
      if (c.node && field_in_list(_deferred_fields_0, c.fieldName) && !buchar_resolve_types_walk(*c.node, sem, childScope, _after)) return false;
    return true;
  }
  if (nmatch(node, "TypeCaseItemASTNode")) {
    static const std::vector<std::string> _deferred_fields_1 = {"BODY"};
    std::vector<SemChildEdge> _edges;
    collect_child_edges(node, _edges);
    for (const auto& c : _edges)
      if (c.node && !field_in_list(_deferred_fields_1, c.fieldName) && !buchar_resolve_types_walk(*c.node, sem, childScope, _after)) return false;
    if (!buchar_resolve_types_process(node, sem, encl)) return false;
    for (const auto& c : _edges)
      if (c.node && field_in_list(_deferred_fields_1, c.fieldName) && !buchar_resolve_types_walk(*c.node, sem, childScope, _after)) return false;
    return true;
  }
  if (nmatch(node, "DefFunctionDeclASTNode")) {
    static const std::vector<std::string> _after_walk_fields_0 = {"BODY"};
    std::vector<SemChildEdge> _edges;
    collect_child_edges(node, _edges);
    for (const auto& c : _edges) {
      if (!c.node) continue;
      if (field_in_list(_after_walk_fields_0, c.fieldName)) {
        _after.emplace_back(c.node, childScope);
        continue;
      }
      if (!buchar_resolve_types_walk(*c.node, sem, childScope, _after)) return false;
    }
    return buchar_resolve_types_process(node, sem, encl);
  }
  std::vector<const ::bucle::ast::BaseASTNode*> _ch;
  collect_children(node, _ch);
  for (const auto* c : _ch)
    if (c && !buchar_resolve_types_walk(*c, sem, childScope, _after)) return false;
  if (!buchar_resolve_types_process(node, sem, encl)) return false;
  return true;
}

static bool buchar_fixup_recursive_call_types_process(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  const auto& pkg = get_buchar_semantic_package();
  ::bucle::sem::SemOpState _s{pkg, sem, &node, encl};
  (void)_s; (void)encl;
  // rule: fixup_call_return_type
  if (nmatch(node, "CallASTNode")) {
      hook_buchar_fixup_call_return_type(_s);
      hook_buchar_validate_call_arguments(_s);
      hook_buchar_validate_print_builtin(_s);
  }
  // rule: def_function_returns_check
  if (nmatch(node, "DefFunctionDeclASTNode")) {
      hook_buchar_check_function_returns(_s);
  }
  // rule: def_function_frame_storage_check
  if (nmatch(node, "DefFunctionDeclASTNode")) {
      hook_buchar_check_frame_storage(_s);
  }
  // rule: foreach_where_bool_check
  if (nmatch(node, "ForASTNode")) {
      hook_buchar_check_where_bool(_s);
  }
  // rule: condition_bool_check
  if ((nmatch(node, "IfASTNode") || nmatch(node, "WhileASTNode"))) {
      hook_buchar_check_condition_bool(_s);
  }
  // rule: unknown_identifier_check
  if (nmatch(node, "IdentifierASTNode")) {
      hook_buchar_check_unknown_identifier(_s);
  }
  // rule: cross_frame_read_check
  if (nmatch(node, "IdentifierASTNode")) {
      hook_buchar_check_cross_frame_read(_s);
  }
  // rule: wide_literal_check
  if (nmatch(node, "ProgramASTNode")) {
      hook_buchar_check_wide_literals(_s);
  }
  return true;
}

static bool buchar_fixup_recursive_call_types_walk(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  if (encl && sem.owningScope.find(&node) == sem.owningScope.end())
    sem.owningScope[&node] = encl;
  const ::bucle::sem::Scope* childScope = encl;
  auto _scit = sem.owningScope.find(&node);
  if (_scit != sem.owningScope.end()) childScope = _scit->second;
  std::vector<const ::bucle::ast::BaseASTNode*> _ch;
  collect_children(node, _ch);
  for (const auto* c : _ch)
    if (c && !buchar_fixup_recursive_call_types_walk(*c, sem, childScope)) return false;
  if (!buchar_fixup_recursive_call_types_process(node, sem, encl)) return false;
  return true;
}

class BucharBuildScopesAST final : public ::bucle::passes::ASTPass {
public:
  const char* name() const override { return "BucharBuildScopesAST"; }
  bool run(::bucle::ast::BaseASTNode& root,
           ::bucle::passes::ASTPassContext& ctx) override {
    if (!ctx.sem) return true;
    auto& sem = *ctx.sem;
    sem.languageKey = "buchar";
    const auto& pkg = get_buchar_semantic_package();
    for (const auto& bt : pkg.builtinTypes)
      ::bucle::sem::helpers::ensureBuiltinType(sem, bt);
    return buchar_build_scopes_walk(root, sem, nullptr);
  }
};

class BucharCollectDeclsAST final : public ::bucle::passes::ASTPass {
public:
  const char* name() const override { return "BucharCollectDeclsAST"; }
  bool run(::bucle::ast::BaseASTNode& root,
           ::bucle::passes::ASTPassContext& ctx) override {
    if (!ctx.sem) return true;
    auto& sem = *ctx.sem;
    sem.languageKey = "buchar";
    const auto& pkg = get_buchar_semantic_package();
    for (const auto& bt : pkg.builtinTypes)
      ::bucle::sem::helpers::ensureBuiltinType(sem, bt);
    return buchar_collect_decls_walk(root, sem, nullptr);
  }
};

class BucharValidateReservedNamesAST final : public ::bucle::passes::ASTPass {
public:
  const char* name() const override { return "BucharValidateReservedNamesAST"; }
  bool run(::bucle::ast::BaseASTNode& root,
           ::bucle::passes::ASTPassContext& ctx) override {
    if (!ctx.sem) return true;
    auto& sem = *ctx.sem;
    sem.languageKey = "buchar";
    const auto& pkg = get_buchar_semantic_package();
    for (const auto& bt : pkg.builtinTypes)
      ::bucle::sem::helpers::ensureBuiltinType(sem, bt);
    return buchar_validate_reserved_names_walk(root, sem, nullptr);
  }
};

class BucharResolveNamesAST final : public ::bucle::passes::ASTPass {
public:
  const char* name() const override { return "BucharResolveNamesAST"; }
  bool run(::bucle::ast::BaseASTNode& root,
           ::bucle::passes::ASTPassContext& ctx) override {
    if (!ctx.sem) return true;
    auto& sem = *ctx.sem;
    sem.languageKey = "buchar";
    const auto& pkg = get_buchar_semantic_package();
    for (const auto& bt : pkg.builtinTypes)
      ::bucle::sem::helpers::ensureBuiltinType(sem, bt);
    return buchar_resolve_names_walk(root, sem, nullptr);
  }
};

class BucharCheckForwardRefsAST final : public ::bucle::passes::ASTPass {
public:
  const char* name() const override { return "BucharCheckForwardRefsAST"; }
  bool run(::bucle::ast::BaseASTNode& root,
           ::bucle::passes::ASTPassContext& ctx) override {
    if (!ctx.sem) return true;
    auto& sem = *ctx.sem;
    sem.languageKey = "buchar";
    const auto& pkg = get_buchar_semantic_package();
    for (const auto& bt : pkg.builtinTypes)
      ::bucle::sem::helpers::ensureBuiltinType(sem, bt);
    return buchar_check_forward_refs_walk(root, sem, nullptr);
  }
};

class BucharResolveBuiltinsAST final : public ::bucle::passes::ASTPass {
public:
  const char* name() const override { return "BucharResolveBuiltinsAST"; }
  bool run(::bucle::ast::BaseASTNode& root,
           ::bucle::passes::ASTPassContext& ctx) override {
    if (!ctx.sem) return true;
    auto& sem = *ctx.sem;
    sem.languageKey = "buchar";
    const auto& pkg = get_buchar_semantic_package();
    for (const auto& bt : pkg.builtinTypes)
      ::bucle::sem::helpers::ensureBuiltinType(sem, bt);
    return buchar_resolve_builtins_walk(root, sem, nullptr);
  }
};

class BucharResolveTypesAST final : public ::bucle::passes::ASTPass {
public:
  const char* name() const override { return "BucharResolveTypesAST"; }
  bool run(::bucle::ast::BaseASTNode& root,
           ::bucle::passes::ASTPassContext& ctx) override {
    if (!ctx.sem) return true;
    auto& sem = *ctx.sem;
    sem.languageKey = "buchar";
    const auto& pkg = get_buchar_semantic_package();
    for (const auto& bt : pkg.builtinTypes)
      ::bucle::sem::helpers::ensureBuiltinType(sem, bt);
    std::vector<std::pair<const ::bucle::ast::BaseASTNode*,
                          const ::bucle::sem::Scope*>> _after;
    if (!buchar_resolve_types_walk(root, sem, nullptr, _after)) return false;
    for (std::size_t i = 0; i < _after.size(); ++i) {
      const auto entry = _after[i];
      if (!buchar_resolve_types_walk(*entry.first, sem, entry.second, _after)) return false;
    }
    return true;
  }
};

class BucharFixupRecursiveCallTypesAST final : public ::bucle::passes::ASTPass {
public:
  const char* name() const override { return "BucharFixupRecursiveCallTypesAST"; }
  bool run(::bucle::ast::BaseASTNode& root,
           ::bucle::passes::ASTPassContext& ctx) override {
    if (!ctx.sem) return true;
    auto& sem = *ctx.sem;
    sem.languageKey = "buchar";
    const auto& pkg = get_buchar_semantic_package();
    for (const auto& bt : pkg.builtinTypes)
      ::bucle::sem::helpers::ensureBuiltinType(sem, bt);
    return buchar_fixup_recursive_call_types_walk(root, sem, nullptr);
  }
};

} // namespace

void register_buchar_semantic_passes() {
  ::bucle::passes::registerAstPassFactory(
    "BucharBuildScopesAST",
    []() { return std::make_unique<BucharBuildScopesAST>(); });
  ::bucle::passes::registerAstPassFactory(
    "BucharCollectDeclsAST",
    []() { return std::make_unique<BucharCollectDeclsAST>(); });
  ::bucle::passes::registerAstPassFactory(
    "BucharValidateReservedNamesAST",
    []() { return std::make_unique<BucharValidateReservedNamesAST>(); });
  ::bucle::passes::registerAstPassFactory(
    "BucharResolveNamesAST",
    []() { return std::make_unique<BucharResolveNamesAST>(); });
  ::bucle::passes::registerAstPassFactory(
    "BucharCheckForwardRefsAST",
    []() { return std::make_unique<BucharCheckForwardRefsAST>(); });
  ::bucle::passes::registerAstPassFactory(
    "BucharResolveBuiltinsAST",
    []() { return std::make_unique<BucharResolveBuiltinsAST>(); });
  ::bucle::passes::registerAstPassFactory(
    "BucharResolveTypesAST",
    []() { return std::make_unique<BucharResolveTypesAST>(); });
  ::bucle::passes::registerAstPassFactory(
    "BucharFixupRecursiveCallTypesAST",
    []() { return std::make_unique<BucharFixupRecursiveCallTypesAST>(); });
}

} // namespace bucle::langs::buchar::sem
