// =============================================
// File: languages\pascalli\sem\src\passes.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/sem/package.hpp>
#include <bucle/langs/pascalli/sem/passes.hpp>
#include <bucle/langs/pascalli/sem/json_hooks.hpp>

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

namespace bucle::langs::pascalli::sem {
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
static bool pascalli_build_scopes_process(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  const auto& pkg = get_pascalli_semantic_package();
  ::bucle::sem::SemOpState _s{pkg, sem, &node, encl};
  (void)_s; (void)encl;
  // rule: program_global_scope
  if (nmatch(node, "ProgramDeclarationASTNode")) {
      ::bucle::sem::ops::impl_sem_create_scope(_s, ::bucle::sem::ScopeKind::Global, nullptr);
      ::bucle::sem::ops::impl_sem_set_owning_scope(_s);
      return true;
  }
  // rule: unit_global_scope
  if (nmatch(node, "UnitDeclarationASTNode")) {
      ::bucle::sem::ops::impl_sem_create_scope(_s, ::bucle::sem::ScopeKind::Global, nullptr);
      ::bucle::sem::ops::impl_sem_set_owning_scope(_s);
      return true;
  }
  // rule: procedure_routine_scope
  if (nmatch(node, "ProcedureDeclarationASTNode")) {
      ::bucle::sem::ops::impl_sem_create_scope(_s, ::bucle::sem::ScopeKind::Routine, encl);
      ::bucle::sem::ops::impl_sem_set_owning_scope(_s);
      return true;
  }
  // rule: function_routine_scope
  if (nmatch(node, "FunctionDeclarationASTNode")) {
      ::bucle::sem::ops::impl_sem_create_scope(_s, ::bucle::sem::ScopeKind::Routine, encl);
      ::bucle::sem::ops::impl_sem_set_owning_scope(_s);
      return true;
  }
  // rule: procedure_type_scope
  if (nmatch(node, "ProcedureTypeSpecASTNode")) {
      ::bucle::sem::ops::impl_sem_create_scope(_s, ::bucle::sem::ScopeKind::Type, encl);
      ::bucle::sem::ops::impl_sem_set_owning_scope(_s);
      return true;
  }
  // rule: function_type_scope
  if (nmatch(node, "FunctionTypeSpecASTNode")) {
      ::bucle::sem::ops::impl_sem_create_scope(_s, ::bucle::sem::ScopeKind::Type, encl);
      ::bucle::sem::ops::impl_sem_set_owning_scope(_s);
      return true;
  }
  // rule: compound_block_scope
  if (nmatch(node, "CompoundStatementASTNode")) {
      ::bucle::sem::ops::impl_sem_create_scope(_s, ::bucle::sem::ScopeKind::Block, encl);
      ::bucle::sem::ops::impl_sem_set_owning_scope(_s);
      return true;
  }
  return true;
}

static bool pascalli_build_scopes_walk(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  if (encl && sem.owningScope.find(&node) == sem.owningScope.end())
    sem.owningScope[&node] = encl;
  if (!pascalli_build_scopes_process(node, sem, encl)) return false;
  const ::bucle::sem::Scope* childScope = encl;
  auto _scit = sem.owningScope.find(&node);
  if (_scit != sem.owningScope.end()) childScope = _scit->second;
  std::vector<const ::bucle::ast::BaseASTNode*> _ch;
  collect_children(node, _ch);
  for (const auto* c : _ch)
    if (c && !pascalli_build_scopes_walk(*c, sem, childScope)) return false;
  return true;
}

static bool pascalli_collect_decls_process(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  const auto& pkg = get_pascalli_semantic_package();
  ::bucle::sem::SemOpState _s{pkg, sem, &node, encl};
  (void)_s; (void)encl;
  // rule: declare_process_surface_names
  if ((nmatch(node, "ProgramDeclarationASTNode") || nmatch(node, "UnitDeclarationASTNode"))) {
      hook_pascalli_declare_proc_names(_s);
  }
  // rule: declare_procedure_symbol
  if (nmatch(node, "ProcedureDeclarationASTNode")) {
      ::bucle::sem::ops::impl_sem_declare_symbol(_s, "IDENT", ::bucle::sem::SymbolKind::Procedure, encl, true);
      hook_forward_decl_mark(_s);
      return true;
  }
  // rule: declare_function_symbol
  if (nmatch(node, "FunctionDeclarationASTNode")) {
      ::bucle::sem::ops::impl_sem_declare_symbol(_s, "IDENT", ::bucle::sem::SymbolKind::Function, encl, true);
      hook_forward_decl_mark(_s);
      return true;
  }
  // rule: declare_parameters
  if (nmatch(node, "ParamDeclarationItemASTNode")) {
      ::bucle::sem::ops::impl_sem_declare_symbols_from_sequence(_s, "IDENTIFIERS", ::bucle::sem::SymbolKind::Parameter, own_scope(sem, &node), true);
      return true;
  }
  // rule: declare_variables
  if (nmatch(node, "VarDeclarationItemASTNode")) {
      ::bucle::sem::ops::impl_sem_declare_symbols_from_sequence(_s, "IDENTIFIERS", ::bucle::sem::SymbolKind::Variable, own_scope(sem, &node), true);
      return true;
  }
  // rule: declare_const_symbol
  if (nmatch(node, "ConstDeclarationItemASTNode")) {
      ::bucle::sem::ops::impl_sem_declare_symbol(_s, "IDENT", ::bucle::sem::SymbolKind::Constant, own_scope(sem, &node), true);
      return true;
  }
  // rule: declare_labels
  if (nmatch(node, "LabelDeclarationBlockASTNode")) {
      ::bucle::sem::ops::impl_sem_declare_symbols_from_sequence(_s, "LABELS", ::bucle::sem::SymbolKind::Label, own_scope(sem, &node), true);
      return true;
  }
  // rule: declare_type_alias
  if (nmatch(node, "TypeAliasDeclarationItemASTNode")) {
      ::bucle::sem::ops::impl_sem_declare_type_alias(_s, "IDENT", "TYPE");
      return true;
  }
  // rule: enum_values_collect
  if (nmatch(node, "EnumTypeASTNode")) {
      ::bucle::sem::ops::impl_sem_declare_enum_values(_s, "VALUES");
  }
  return true;
}

static bool pascalli_collect_decls_walk(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  if (encl && sem.owningScope.find(&node) == sem.owningScope.end())
    sem.owningScope[&node] = encl;
  if (!pascalli_collect_decls_process(node, sem, encl)) return false;
  const ::bucle::sem::Scope* childScope = encl;
  auto _scit = sem.owningScope.find(&node);
  if (_scit != sem.owningScope.end()) childScope = _scit->second;
  std::vector<const ::bucle::ast::BaseASTNode*> _ch;
  collect_children(node, _ch);
  for (const auto* c : _ch)
    if (c && !pascalli_collect_decls_walk(*c, sem, childScope)) return false;
  return true;
}

static bool pascalli_resolve_names_process(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  const auto& pkg = get_pascalli_semantic_package();
  ::bucle::sem::SemOpState _s{pkg, sem, &node, encl};
  (void)_s; (void)encl;
  // rule: bind_identifier_uses
  if (nmatch(node, "IdentifierASTNode") && !(ident_role_eq(node, "program_name")) && !(ident_role_eq(node, "procedure_name")) && !(ident_role_eq(node, "function_name")) && !(ident_role_eq(node, "variable_declaration")) && !(ident_role_eq(node, "parameter")) && !(ident_role_eq(node, "const_declaration")) && !(ident_role_eq(node, "label_declaration")) && !(ident_role_eq(node, "field_name_declaration")) && !(ident_role_eq(node, "field_name")) && !(ident_role_eq(node, "enum_value_declaration")) && !(sem.resolvedSymbol.count(&node) > 0)) {
      ::bucle::sem::ops::impl_sem_bind_identifier(_s, own_scope(sem, &node));
  }
  return true;
}

static bool pascalli_resolve_names_walk(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  if (encl && sem.owningScope.find(&node) == sem.owningScope.end())
    sem.owningScope[&node] = encl;
  if (!pascalli_resolve_names_process(node, sem, encl)) return false;
  const ::bucle::sem::Scope* childScope = encl;
  auto _scit = sem.owningScope.find(&node);
  if (_scit != sem.owningScope.end()) childScope = _scit->second;
  std::vector<const ::bucle::ast::BaseASTNode*> _ch;
  collect_children(node, _ch);
  for (const auto* c : _ch)
    if (c && !pascalli_resolve_names_walk(*c, sem, childScope)) return false;
  return true;
}

static bool pascalli_resolve_builtins_process(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  const auto& pkg = get_pascalli_semantic_package();
  ::bucle::sem::SemOpState _s{pkg, sem, &node, encl};
  (void)_s; (void)encl;
  // rule: bind_builtin_procedure_call
  if (nmatch(node, "ProcedureCallStatementASTNode")) {
      ::bucle::sem::ops::impl_sem_bind_builtin(_s, "CALLEE", true);
  }
  // rule: bind_builtin_function_call
  if (nmatch(node, "FunctionCallASTNode")) {
      ::bucle::sem::ops::impl_sem_bind_builtin(_s, "CALLEE", true);
  }
  // rule: bind_builtin_value_identifiers
  if (nmatch(node, "IdentifierASTNode")) {
      ::bucle::sem::ops::impl_sem_bind_builtin_identifier(_s, "valueBuiltins");
  }
  return true;
}

static bool pascalli_resolve_builtins_walk(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  if (encl && sem.owningScope.find(&node) == sem.owningScope.end())
    sem.owningScope[&node] = encl;
  if (!pascalli_resolve_builtins_process(node, sem, encl)) return false;
  const ::bucle::sem::Scope* childScope = encl;
  auto _scit = sem.owningScope.find(&node);
  if (_scit != sem.owningScope.end()) childScope = _scit->second;
  std::vector<const ::bucle::ast::BaseASTNode*> _ch;
  collect_children(node, _ch);
  for (const auto* c : _ch)
    if (c && !pascalli_resolve_builtins_walk(*c, sem, childScope)) return false;
  return true;
}

static bool pascalli_resolve_types_process(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  const auto& pkg = get_pascalli_semantic_package();
  ::bucle::sem::SemOpState _s{pkg, sem, &node, encl};
  (void)_s; (void)encl;
  // rule: type_specification_item
  if (nmatch(node, "TypeSpecificationItemASTNode")) {
      ::bucle::sem::ops::impl_sem_set_type_from_scalar_field(_s, "tname");
      hook_pascalli_check_type_name(_s);
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
  }
  // rule: fixed_string_type_specification
  if (nmatch(node, "FixedStringTypeASTNode")) {
      hook_resolve_fixed_string_type(_s);
  }
  // rule: array_type_specification
  if (nmatch(node, "ArrayTypeSpecificationASTNode")) {
      ::bucle::sem::ops::impl_sem_resolve_array_type_spec(_s, "LOW", "HIGH", "ELEMENT_TYPE");
  }
  // rule: type_alias_resolve
  if (nmatch(node, "TypeAliasDeclarationItemASTNode")) {
      ::bucle::sem::ops::impl_sem_resolve_type_alias(_s, "IDENT", "TYPE");
  }
  // rule: type_section_forward_pointers
  if (nmatch(node, "TypeAliasDeclarationBlockASTNode")) {
      hook_pascalli_resolve_forward_pointers(_s);
      return true;
  }
  // rule: record_type_specification
  if (nmatch(node, "RecordTypeSpecificationASTNode")) {
      ::bucle::sem::ops::impl_sem_resolve_record_type_spec(_s, "FIELDS");
  }
  // rule: enum_type_specification
  if (nmatch(node, "EnumTypeASTNode")) {
      ::bucle::sem::ops::impl_sem_resolve_enum_type_spec(_s, "VALUES");
  }
  // rule: subrange_type_specification
  if (nmatch(node, "SubrangeTypeASTNode")) {
      ::bucle::sem::ops::impl_sem_resolve_subrange_type_spec(_s, "LOW", "HIGH");
      return true;
  }
  // rule: field_access_type
  if (nmatch(node, "FieldAccessASTNode")) {
      ::bucle::sem::ops::impl_sem_resolve_field_access_type(_s, "RECORD_VAR", "FIELD_NAME", "role", true, "ARRAY_VAR");
  }
  // rule: pointer_type_specification
  if (nmatch(node, "PointerTypeASTNode")) {
      ::bucle::sem::ops::impl_sem_resolve_pointer_type_spec(_s, "ELEMENT_TYPE");
  }
  // rule: set_type_specification
  if (nmatch(node, "SetTypeSpecASTNode")) {
      ::bucle::sem::ops::impl_sem_resolve_set_type_spec(_s, "ELEMENT_TYPE");
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
      return true;
  }
  // rule: set_element_range_type
  if (nmatch(node, "SetElementRangeASTNode")) {
      hook_pascalli_set_range_bounds(_s);
      ::bucle::sem::ops::impl_sem_resolve_set_element_range_type(_s, "LOW");
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
      return true;
  }
  // rule: set_literal_type
  if (nmatch(node, "SetLiteralASTNode")) {
      hook_pascalli_set_literal_elements(_s);
      ::bucle::sem::ops::impl_sem_resolve_set_literal_type(_s, "ELEMENTS");
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
      return true;
  }
  // rule: procedure_type_specification
  if (nmatch(node, "ProcedureTypeSpecASTNode")) {
      ::bucle::sem::ops::impl_sem_build_routine_type(_s, "Procedure", "PARAMETERS", "PARAMETERS", "IDENTIFIERS", "", "");
  }
  // rule: function_type_specification
  if (nmatch(node, "FunctionTypeSpecASTNode")) {
      ::bucle::sem::ops::impl_sem_build_routine_type(_s, "Function", "PARAMETERS", "PARAMETERS", "IDENTIFIERS", "", "RETURN_TYPE");
  }
  // rule: deref_type
  if (nmatch(node, "DereferenceASTNode")) {
      ::bucle::sem::ops::impl_sem_resolve_deref_type(_s, "POINTER", "role", true);
  }
  // rule: address_of_type
  if (nmatch(node, "AddressOfASTNode")) {
      ::bucle::sem::ops::impl_sem_resolve_address_of_type(_s, "VARIABLE");
  }
  // rule: nil_literal_type
  if (nmatch(node, "NilLiteralASTNode")) {
      ::bucle::sem::ops::impl_sem_resolve_nil_literal_type(_s);
  }
  // rule: new_stmt_validate
  if (nmatch(node, "NewStmtASTNode")) {
      ::bucle::sem::ops::impl_sem_resolve_new_stmt(_s, "POINTER_VAR");
      ::bucle::sem::ops::impl_sem_validate_assignment_lhs(_s, "POINTER_VAR", "ARRAY_VAR", "RECORD_VAR", "POINTER");
  }
  // rule: dispose_stmt_validate
  if (nmatch(node, "DisposeStmtASTNode")) {
      ::bucle::sem::ops::impl_sem_resolve_dispose_stmt(_s, "POINTER_VAR");
      ::bucle::sem::ops::impl_sem_validate_assignment_lhs(_s, "POINTER_VAR", "ARRAY_VAR", "RECORD_VAR", "POINTER");
  }
  // rule: number_literal
  if (nmatch(node, "NumberASTNode")) {
      ::bucle::sem::ops::impl_sem_infer_number_type_and_const(_s, "value");
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
  }
  // rule: string_literal
  if (nmatch(node, "StringASTNode")) {
      ::bucle::sem::ops::impl_sem_set_type(_s, "string");
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
      ::bucle::sem::ops::impl_sem_set_const_literal(_s, ::bucle::sem::ConstValue::Kind::String, "text");
  }
  // rule: boolean_literal
  if (nmatch(node, "BooleanASTNode")) {
      ::bucle::sem::ops::impl_sem_set_type(_s, "boolean");
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
      ::bucle::sem::ops::impl_sem_set_const_literal(_s, ::bucle::sem::ConstValue::Kind::Bool, "value");
  }
  // rule: builtin_identifier_type
  if (nmatch(node, "IdentifierASTNode")) {
      ::bucle::sem::ops::impl_sem_set_type_from_builtin_call_table(_s, "builtinReturnTypes", "");
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
  }
  // rule: identifier_type_from_symbol
  if (nmatch(node, "IdentifierASTNode") && !(sem.resolvedCall.count(&node) > 0)) {
      ::bucle::sem::ops::impl_sem_set_type_and_category_from_symbol(_s, "role", "variable_operand_rhs");
  }
  // rule: array_access_type
  if (nmatch(node, "ArrayAccessASTNode")) {
      ::bucle::sem::ops::impl_sem_resolve_array_access_type(_s, "ARRAY_VAR", "role", "INDEX", true, "RECORD_VAR");
  }
  // rule: parameter_decl_type
  if (nmatch(node, "ParamDeclarationItemASTNode")) {
      hook_resolve_set_type_for_decl(_s);
      ::bucle::sem::ops::impl_sem_propagate_child_type_to_declaration(_s, "TYPE", "IDENTIFIERS");
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
  }
  // rule: variable_decl_type
  if (nmatch(node, "VarDeclarationItemASTNode")) {
      hook_resolve_set_type_for_decl(_s);
      ::bucle::sem::ops::impl_sem_propagate_child_type_to_declaration(_s, "TYPE", "IDENTIFIERS");
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
  }
  // rule: const_decl_type_and_value
  if (nmatch(node, "ConstDeclarationItemASTNode")) {
      hook_fold_const_declaration(_s);
      ::bucle::sem::ops::impl_sem_propagate_const_value(_s, "IDENT", "VALUE");
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
  }
  // rule: procedure_decl_type
  if (nmatch(node, "ProcedureDeclarationASTNode")) {
      hook_procedure_decl_type(_s);
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
  }
  // rule: function_decl_type
  if (nmatch(node, "FunctionDeclarationASTNode")) {
      hook_function_decl_type(_s);
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
  }
  // rule: unary_operator_type
  if (nmatch(node, "UnaryOperatorASTNode")) {
      hook_resolve_unary_operator_type(_s);
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
  }
  // rule: binary_operator_type
  if (nmatch(node, "BinaryOperatorASTNode")) {
      hook_resolve_binary_operator_type(_s);
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
  }
  // rule: function_call_type
  if (nmatch(node, "FunctionCallASTNode")) {
      hook_pascalli_char_literal_arguments(_s);
      ::bucle::sem::ops::impl_sem_set_type_from_callee_return_type(_s, "CALLEE");
      ::bucle::sem::ops::impl_sem_set_type_from_builtin_call_table(_s, "builtinReturnTypes", "ARGUMENTS");
      hook_pascalli_proc_call_type(_s);
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
  }
  // rule: procedure_call_statement_type
  if (nmatch(node, "ProcedureCallStatementASTNode")) {
      ::bucle::sem::ops::impl_sem_set_type(_s, "void");
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
  }
  // rule: assignment_lhs_mutability
  if (nmatch(node, "AssignmentStatementASTNode")) {
      ::bucle::sem::ops::impl_sem_validate_assignment_lhs(_s, "LHS", "ARRAY_VAR", "RECORD_VAR", "POINTER");
  }
  return true;
}

static bool pascalli_resolve_types_walk(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  if (encl && sem.owningScope.find(&node) == sem.owningScope.end())
    sem.owningScope[&node] = encl;
  const ::bucle::sem::Scope* childScope = encl;
  auto _scit = sem.owningScope.find(&node);
  if (_scit != sem.owningScope.end()) childScope = _scit->second;
  if (nmatch(node, "FunctionDeclarationASTNode")) {
    static const std::vector<std::string> _deferred_fields_0 = {"IMPLEMENTATION"};
    std::vector<SemChildEdge> _edges;
    collect_child_edges(node, _edges);
    for (const auto& c : _edges)
      if (c.node && !field_in_list(_deferred_fields_0, c.fieldName) && !pascalli_resolve_types_walk(*c.node, sem, childScope)) return false;
    if (!pascalli_resolve_types_process(node, sem, encl)) return false;
    for (const auto& c : _edges)
      if (c.node && field_in_list(_deferred_fields_0, c.fieldName) && !pascalli_resolve_types_walk(*c.node, sem, childScope)) return false;
    return true;
  }
  std::vector<const ::bucle::ast::BaseASTNode*> _ch;
  collect_children(node, _ch);
  for (const auto* c : _ch)
    if (c && !pascalli_resolve_types_walk(*c, sem, childScope)) return false;
  if (!pascalli_resolve_types_process(node, sem, encl)) return false;
  return true;
}

static bool pascalli_validate_contracts_process(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  const auto& pkg = get_pascalli_semantic_package();
  ::bucle::sem::SemOpState _s{pkg, sem, &node, encl};
  (void)_s; (void)encl;
  // rule: validate_function_call
  if (nmatch(node, "FunctionCallASTNode")) {
      ::bucle::sem::ops::impl_sem_set_type_from_callee_return_type(_s, "CALLEE");
      ::bucle::sem::ops::impl_sem_set_type_from_builtin_call_table(_s, "builtinReturnTypes", "ARGUMENTS");
      hook_pascalli_char_literal_arguments(_s);
      ::bucle::sem::ops::impl_sem_validate_call_arguments(_s, "CALLEE", "ARGUMENTS", "ITEM", false, true, "ARRAY_VAR", "RECORD_VAR", "POINTER");
      hook_validate_fixed_string_call(_s);
      hook_pascalli_proc_call_validate(_s);
  }
  // rule: validate_procedure_call
  if (nmatch(node, "ProcedureCallStatementASTNode")) {
      hook_pascalli_char_literal_arguments(_s);
      ::bucle::sem::ops::impl_sem_validate_call_arguments(_s, "CALLEE", "ARGUMENTS", "ITEM", false, true, "ARRAY_VAR", "RECORD_VAR", "POINTER");
      ::bucle::sem::ops::impl_sem_validate_callee_is_procedure(_s, "CALLEE");
      hook_validate_fixed_string_call(_s);
  }
  // rule: validate_case_labels
  if (nmatch(node, "CaseStatementASTNode")) {
      hook_pascalli_validate_case_labels(_s);
  }
  // rule: validate_for_bounds
  if (nmatch(node, "ForStatementASTNode")) {
      hook_pascalli_validate_for_bounds(_s);
  }
  // rule: validate_assignment
  if (nmatch(node, "AssignmentStatementASTNode")) {
      hook_validate_assignment(_s);
  }
  // rule: validate_identifier
  if (nmatch(node, "IdentifierASTNode")) {
      hook_pascalli_check_unknown_identifier(_s);
      hook_pascalli_check_redeclaration(_s);
  }
  return true;
}

static bool pascalli_validate_contracts_walk(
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
    if (c && !pascalli_validate_contracts_walk(*c, sem, childScope)) return false;
  if (!pascalli_validate_contracts_process(node, sem, encl)) return false;
  return true;
}

static bool pascalli_validate_function_names_process(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  const auto& pkg = get_pascalli_semantic_package();
  ::bucle::sem::SemOpState _s{pkg, sem, &node, encl};
  (void)_s; (void)encl;
  // rule: validate_function_name_arguments
  if (nmatch(node, "IdentifierASTNode")) {
      hook_pascalli_check_function_name_arguments(_s);
  }
  return true;
}

static bool pascalli_validate_function_names_walk(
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
    if (c && !pascalli_validate_function_names_walk(*c, sem, childScope)) return false;
  if (!pascalli_validate_function_names_process(node, sem, encl)) return false;
  return true;
}

class PascalliBuildScopesAST final : public ::bucle::passes::ASTPass {
public:
  const char* name() const override { return "PascalliBuildScopesAST"; }
  bool run(::bucle::ast::BaseASTNode& root,
           ::bucle::passes::ASTPassContext& ctx) override {
    if (!ctx.sem) return true;
    auto& sem = *ctx.sem;
    sem.languageKey = "pascalli";
    const auto& pkg = get_pascalli_semantic_package();
    for (const auto& bt : pkg.builtinTypes)
      ::bucle::sem::helpers::ensureBuiltinType(sem, bt);
    return pascalli_build_scopes_walk(root, sem, nullptr);
  }
};

class PascalliCollectDeclsAST final : public ::bucle::passes::ASTPass {
public:
  const char* name() const override { return "PascalliCollectDeclsAST"; }
  bool run(::bucle::ast::BaseASTNode& root,
           ::bucle::passes::ASTPassContext& ctx) override {
    if (!ctx.sem) return true;
    auto& sem = *ctx.sem;
    sem.languageKey = "pascalli";
    const auto& pkg = get_pascalli_semantic_package();
    for (const auto& bt : pkg.builtinTypes)
      ::bucle::sem::helpers::ensureBuiltinType(sem, bt);
    return pascalli_collect_decls_walk(root, sem, nullptr);
  }
};

class PascalliResolveNamesAST final : public ::bucle::passes::ASTPass {
public:
  const char* name() const override { return "PascalliResolveNamesAST"; }
  bool run(::bucle::ast::BaseASTNode& root,
           ::bucle::passes::ASTPassContext& ctx) override {
    if (!ctx.sem) return true;
    auto& sem = *ctx.sem;
    sem.languageKey = "pascalli";
    const auto& pkg = get_pascalli_semantic_package();
    for (const auto& bt : pkg.builtinTypes)
      ::bucle::sem::helpers::ensureBuiltinType(sem, bt);
    return pascalli_resolve_names_walk(root, sem, nullptr);
  }
};

class PascalliResolveBuiltinsAST final : public ::bucle::passes::ASTPass {
public:
  const char* name() const override { return "PascalliResolveBuiltinsAST"; }
  bool run(::bucle::ast::BaseASTNode& root,
           ::bucle::passes::ASTPassContext& ctx) override {
    if (!ctx.sem) return true;
    auto& sem = *ctx.sem;
    sem.languageKey = "pascalli";
    const auto& pkg = get_pascalli_semantic_package();
    for (const auto& bt : pkg.builtinTypes)
      ::bucle::sem::helpers::ensureBuiltinType(sem, bt);
    return pascalli_resolve_builtins_walk(root, sem, nullptr);
  }
};

class PascalliResolveTypesAST final : public ::bucle::passes::ASTPass {
public:
  const char* name() const override { return "PascalliResolveTypesAST"; }
  bool run(::bucle::ast::BaseASTNode& root,
           ::bucle::passes::ASTPassContext& ctx) override {
    if (!ctx.sem) return true;
    auto& sem = *ctx.sem;
    sem.languageKey = "pascalli";
    const auto& pkg = get_pascalli_semantic_package();
    for (const auto& bt : pkg.builtinTypes)
      ::bucle::sem::helpers::ensureBuiltinType(sem, bt);
    return pascalli_resolve_types_walk(root, sem, nullptr);
  }
};

class PascalliValidateContractsAST final : public ::bucle::passes::ASTPass {
public:
  const char* name() const override { return "PascalliValidateContractsAST"; }
  bool run(::bucle::ast::BaseASTNode& root,
           ::bucle::passes::ASTPassContext& ctx) override {
    if (!ctx.sem) return true;
    auto& sem = *ctx.sem;
    sem.languageKey = "pascalli";
    const auto& pkg = get_pascalli_semantic_package();
    for (const auto& bt : pkg.builtinTypes)
      ::bucle::sem::helpers::ensureBuiltinType(sem, bt);
    return pascalli_validate_contracts_walk(root, sem, nullptr);
  }
};

class PascalliValidateFunctionNamesAST final : public ::bucle::passes::ASTPass {
public:
  const char* name() const override { return "PascalliValidateFunctionNamesAST"; }
  bool run(::bucle::ast::BaseASTNode& root,
           ::bucle::passes::ASTPassContext& ctx) override {
    if (!ctx.sem) return true;
    auto& sem = *ctx.sem;
    sem.languageKey = "pascalli";
    const auto& pkg = get_pascalli_semantic_package();
    for (const auto& bt : pkg.builtinTypes)
      ::bucle::sem::helpers::ensureBuiltinType(sem, bt);
    return pascalli_validate_function_names_walk(root, sem, nullptr);
  }
};

} // namespace

void register_pascalli_semantic_passes() {
  ::bucle::passes::registerAstPassFactory(
    "PascalliBuildScopesAST",
    []() { return std::make_unique<PascalliBuildScopesAST>(); });
  ::bucle::passes::registerAstPassFactory(
    "PascalliCollectDeclsAST",
    []() { return std::make_unique<PascalliCollectDeclsAST>(); });
  ::bucle::passes::registerAstPassFactory(
    "PascalliResolveNamesAST",
    []() { return std::make_unique<PascalliResolveNamesAST>(); });
  ::bucle::passes::registerAstPassFactory(
    "PascalliResolveBuiltinsAST",
    []() { return std::make_unique<PascalliResolveBuiltinsAST>(); });
  ::bucle::passes::registerAstPassFactory(
    "PascalliResolveTypesAST",
    []() { return std::make_unique<PascalliResolveTypesAST>(); });
  ::bucle::passes::registerAstPassFactory(
    "PascalliValidateContractsAST",
    []() { return std::make_unique<PascalliValidateContractsAST>(); });
  ::bucle::passes::registerAstPassFactory(
    "PascalliValidateFunctionNamesAST",
    []() { return std::make_unique<PascalliValidateFunctionNamesAST>(); });
}

} // namespace bucle::langs::pascalli::sem
