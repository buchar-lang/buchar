// =============================================
// File: src/compiler/sem/interpreter.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering
//
// Generic semantic interpreter: drives pass-based semantic analysis via the
// SemanticPackage's passes and shared parametric opcode implementations.
// No language-specific code.

#include <bucle/compiler/sem/interpreter.hpp>
#include <bucle/compiler/sem/ops/sem_ops.hpp>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/ast_node_factory.hpp>
#include <bucle/compiler/sem/helpers.hpp>
#include <bucle/compiler/sem/hook_registry.hpp>
#include <bucle/compiler/sem/names.hpp>

#include <cmath>
#include <string>
#include <unordered_set>
#include <vector>

namespace bucle::sem {
namespace {

using Json = nlohmann::json;

// ---- Dispatch-level helpers (interpreter-specific) ----

std::string node_name(const ::bucle::ast::BaseASTNode& node) {
  std::string name;
  ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(node.nodeTypeId(), name);
  return name;
}

bool node_type_matches(const ::bucle::ast::BaseASTNode& node, const std::string& expected) {
  const std::string actual = node_name(node);
  if (actual == expected) return true;
  const std::string needle = "::" + expected;
  return actual.size() > needle.size() &&
         actual.compare(actual.size() - needle.size(), needle.size(), needle) == 0;
}

// ---- JSON operand resolution helpers (interpreter-specific) ----

const ::bucle::ast::BaseASTNode* resolve_node_operand(const Json& operand, const SemOpState& state);

const Scope* resolve_scope_operand(const Json& operand, const SemOpState& state, bool& ok) {
  ok = true;
  if (!operand.is_object()) { ok = false; return nullptr; }
  const std::string kind = operand.value("kind", "");
  if (kind == "literal") { return nullptr; }
  if (kind == "enclosingScope") return state.enclosingScope;
  if (kind == "fact") {
    const std::string table = operand.value("table", "");
    if (table != "owningScope") { ok = false; return nullptr; }
    const auto* node = resolve_node_operand(operand["node"], state);
    if (!node) return nullptr;
    auto it = state.sem.owningScope.find(node);
    return it != state.sem.owningScope.end() ? it->second : nullptr;
  }
  ok = false;
  return nullptr;
}

const ::bucle::ast::BaseASTNode* resolve_node_operand(const Json& operand, const SemOpState& state) {
  if (!operand.is_object()) return nullptr;
  const std::string kind = operand.value("kind", "");
  if (kind == "currentNode") return state.currentNode;
  if (kind == "field" && state.currentNode) {
    const ::bucle::ast::BaseASTNode* child = nullptr;
    state.currentNode->getField(operand.value("name", ""), child);
    return child;
  }
  return nullptr;
}

bool resolve_literal_bool(const Json& operand, bool& out) {
  if (!operand.is_object() || operand.value("kind", "") != "literal") return false;
  if (!operand.contains("value") || !operand["value"].is_boolean()) return false;
  out = operand["value"].get<bool>();
  return true;
}

bool resolve_literal_string(const Json& operand, std::string& out) {
  if (!operand.is_object() || operand.value("kind", "") != "literal") return false;
  if (!operand.contains("value") || !operand["value"].is_string()) return false;
  out = operand["value"].get<std::string>();
  return true;
}

bool fact_exists(const Json& operand, const SemOpState& state) {
  if (!operand.is_object() || operand.value("kind", "") != "fact") return false;
  const std::string table = operand.value("table", "");
  const auto* node = resolve_node_operand(operand["node"], state);
  if (!node) return false;
  if (table == "owningScope")    return state.sem.owningScope.count(node) > 0;
  if (table == "resolvedSymbol") return state.sem.resolvedSymbol.count(node) > 0;
  if (table == "resolvedType")   return state.sem.resolvedType.count(node) > 0;
  if (table == "constValue")     return state.sem.constValue.count(node) > 0;
  if (table == "resolvedCall")   return state.sem.resolvedCall.count(node) > 0;
  if (table == "valueCategory")  return state.sem.valueCategory.count(node) > 0;
  return false;
}

ScopeKind parse_scope_kind(const std::string& text) {
  if (text == "Global")      return ScopeKind::Global;
  if (text == "Unit")        return ScopeKind::Unit;
  if (text == "Routine")     return ScopeKind::Routine;
  if (text == "Loop")        return ScopeKind::Loop;
  if (text == "Conditional") return ScopeKind::Conditional;
  if (text == "Type")        return ScopeKind::Type;
  if (text == "Using")       return ScopeKind::Using;
  if (text == "Rebase")      return ScopeKind::Rebase;
  if (text == "Show")        return ScopeKind::Show;
  return ScopeKind::Block;
}

SymbolKind parse_symbol_kind(const std::string& text) {
  if (text == "Procedure") return SymbolKind::Procedure;
  if (text == "Function")  return SymbolKind::Function;
  if (text == "Parameter") return SymbolKind::Parameter;
  if (text == "Constant")  return SymbolKind::Constant;
  if (text == "Label")     return SymbolKind::Label;
  if (text == "TypeName")  return SymbolKind::TypeName;
  return SymbolKind::Variable;
}

ValueCategory parse_value_category(const std::string& text) {
  if (text == "LValue") return ValueCategory::LValue;
  if (text == "RValue") return ValueCategory::RValue;
  return ValueCategory::Invalid;
}

bool run_hook(SemOpState& s, const ::bucle::ast::BaseASTNode& node,
              const std::string& hookName, std::string& err) {
  SemanticHookFn fn = findSemanticHook(hookName);
  if (!fn) { err = "Unknown semantic hook: " + hookName; return false; }
  return fn(s.sem, node, s.package.raw, err);
}

bool eval_predicate(const Json& pred, const SemOpState& state, std::string& err) {
  if (!pred.is_object()) { err = "Predicate is not an object."; return false; }
  const std::string op = pred.value("op", "");
  const Json& args = pred.contains("args") ? pred["args"] : Json::object();
  if (op == "match_node_type") {
    if (!state.currentNode) return false;
    return node_type_matches(*state.currentNode, args.value("nodeType", ""));
  }
  if (op == "match_identifier_role") {
    if (!state.currentNode) return false;
    std::string role;
    if (!state.currentNode->getField("role", role)) return false;
    return role == args.value("role", "");
  }
  if (op == "if_bound")   return fact_exists(args["fact"], state);
  if (op == "if_unbound") return !fact_exists(args["fact"], state);
  err = "Unsupported predicate opcode: " + op;
  return false;
}

bool eval_match(const Json& match, const SemOpState& state, std::string& err) {
  bool hasClause = false;
  if (match.contains("all")) {
    hasClause = true;
    for (const auto& pred : match["all"])
      if (!eval_predicate(pred, state, err)) return false;
  }
  if (match.contains("any")) {
    hasClause = true;
    bool any = false;
    for (const auto& pred : match["any"]) {
      if (eval_predicate(pred, state, err)) { any = true; break; }
      if (!err.empty()) return false;
    }
    if (!any) return false;
  }
  if (match.contains("none")) {
    hasClause = true;
    for (const auto& pred : match["none"]) {
      if (eval_predicate(pred, state, err)) return false;
      if (!err.empty()) return false;
    }
  }
  if (!hasClause) { err = "Match object has no predicates."; return false; }
  return true;
}

// exec_instruction: extracts opcode-specific args from JSON at runtime,
// then delegates to the shared impl_sem_* function.
bool exec_instruction(const SemanticInstruction& step, SemOpState& s, std::string& err) {
  const std::string& op = step.op;
  const Json& args = step.args;

  namespace semops = ::bucle::sem::ops;

  if (op == "create_scope") {
    std::string scopeKindText;
    if (!resolve_literal_string(args["scopeKind"], scopeKindText)) {
      err = "create_scope.scopeKind must be a literal string."; return false;
    }
    bool ok = false;
    const Scope* parent = resolve_scope_operand(
        args.contains("parentScope") ? args["parentScope"] : Json{}, s, ok);
    if (!ok) { err = "create_scope.parentScope is invalid."; return false; }
    semops::impl_sem_create_scope(s, parse_scope_kind(scopeKindText), parent);
    return true;
  }

  if (op == "set_owning_scope") {
    semops::impl_sem_set_owning_scope(s);
    return true;
  }

  if (op == "create_child_block_scope") {
    std::string childField;
    if (!resolve_literal_string(args["childField"], childField)) {
      err = "create_child_block_scope.childField must be a literal string."; return false;
    }
    semops::impl_sem_create_child_block_scope(s, childField);
    return true;
  }

  if (op == "declare_symbol") {
    std::string kindText;
    if (!resolve_literal_string(args["symbolKind"], kindText)) {
      err = "declare_symbol.symbolKind must be a literal string."; return false;
    }
    const std::string nameField = args.contains("name") ? args["name"].value("name", "") : "";
    bool ok = false;
    const Scope* scope = resolve_scope_operand(
        args.contains("scope") ? args["scope"] : Json{}, s, ok);
    if (!ok || !scope) { err = "declare_symbol.scope could not be resolved."; return false; }
    bool record = false;
    if (args.contains("recordDeclIdentifier")) resolve_literal_bool(args["recordDeclIdentifier"], record);
    bool mutValue = false;
    const bool* mutPtr = nullptr;
    if (args.contains("mutable") && resolve_literal_bool(args["mutable"], mutValue))
      mutPtr = &mutValue;
    semops::impl_sem_declare_symbol(s, nameField, parse_symbol_kind(kindText), scope, record, mutPtr);
    return true;
  }

  if (op == "declare_symbols_from_sequence") {
    std::string kindText;
    if (!resolve_literal_string(args["symbolKind"], kindText)) {
      err = "declare_symbols_from_sequence.symbolKind must be a literal string."; return false;
    }
    const std::string namesField = args.contains("names") ? args["names"].value("name", "") : "";
    bool ok = false;
    const Scope* scope = resolve_scope_operand(
        args.contains("scope") ? args["scope"] : Json{}, s, ok);
    if (!ok || !scope) { err = "declare_symbols_from_sequence.scope could not be resolved."; return false; }
    bool record = false;
    if (args.contains("recordDeclIdentifiers")) resolve_literal_bool(args["recordDeclIdentifiers"], record);
    semops::impl_sem_declare_symbols_from_sequence(s, namesField, parse_symbol_kind(kindText), scope, record);
    return true;
  }

  if (op == "bind_identifier") {
    bool ok = false;
    const Scope* scope = resolve_scope_operand(
        args.contains("scope") ? args["scope"] : Json{}, s, ok);
    semops::impl_sem_bind_identifier(s, scope);
    return true;
  }

  if (op == "bind_builtin") {
    const std::string calleeField = args.contains("callee") ? args["callee"].value("name", "") : "";
    bool onlyIfNo = false;
    if (args.contains("onlyIfNoResolvedSymbol")) resolve_literal_bool(args["onlyIfNoResolvedSymbol"], onlyIfNo);
    semops::impl_sem_bind_builtin(s, calleeField, onlyIfNo);
    return true;
  }

  if (op == "invoke_hook") {
    std::string hookName;
    if (!resolve_literal_string(args["hook"], hookName)) {
      err = "invoke_hook.hook must be a literal string."; return false;
    }
    const auto* node = resolve_node_operand(args.contains("node") ? args["node"] : Json{}, s);
    if (!node) { err = "invoke_hook.node could not be resolved."; return false; }
    return run_hook(s, *node, hookName, err);
  }

  if (op == "set_type") {
    const Json& value = args.contains("value") ? args["value"] : Json{};
    semops::impl_sem_set_type(s, value.is_object() ? value.value("name", "error") : "error");
    return true;
  }

  if (op == "set_type_from_symbol") {
    const std::string symField = args.contains("symbol") ? args["symbol"].value("name", "") : "";
    semops::impl_sem_set_type_from_symbol(s, symField);
    return true;
  }

  if (op == "set_type_from_scalar_field") {
    semops::impl_sem_set_type_from_scalar_field(s, args.value("field", ""));
    return true;
  }

  if (op == "set_value_category") {
    std::string catText;
    resolve_literal_string(args.contains("value") ? args["value"] : Json{}, catText);
    semops::impl_sem_set_value_category(s, parse_value_category(catText));
    return true;
  }

  if (op == "set_const_literal") {
    std::string constKindText;
    resolve_literal_string(args.contains("constKind") ? args["constKind"] : Json{}, constKindText);
    const std::string valueField = args.contains("value") ? args["value"].value("name", "") : "";
    ConstValue::Kind kind = ConstValue::Kind::Int;
    if (constKindText == "String") kind = ConstValue::Kind::String;
    else if (constKindText == "Bool") kind = ConstValue::Kind::Bool;
    else if (constKindText == "Real") kind = ConstValue::Kind::Real;
    semops::impl_sem_set_const_literal(s, kind, valueField);
    return true;
  }

  if (op == "infer_number_type_and_const") {
    semops::impl_sem_infer_number_type_and_const(s, args.value("valueField", "value"));
    return true;
  }

  if (op == "set_type_and_category_from_symbol") {
    semops::impl_sem_set_type_and_category_from_symbol(s,
        args.value("roleField", ""),
        args.value("callRole",  ""));
    return true;
  }

  if (op == "propagate_child_type_to_declaration") {
    semops::impl_sem_propagate_child_type_to_declaration(s,
        args.value("typeChildField", ""),
        args.value("identifiersField", ""));
    return true;
  }

  if (op == "propagate_const_value") {
    semops::impl_sem_propagate_const_value(s,
        args.value("identField", ""),
        args.value("valueChildField", ""));
    return true;
  }

  if (op == "build_routine_type") {
    semops::impl_sem_build_routine_type(s,
        args.value("routineKind", "Procedure"),
        args.value("parametersField", ""),
        args.value("paramBlockItemsField", ""),
        args.value("paramItemIdentifiersField", ""),
        args.value("identField", ""),
        args.value("returnTypeField", ""));
    return true;
  }

  if (op == "set_type_from_callee_return_type") {
    semops::impl_sem_set_type_from_callee_return_type(s, args.value("calleeField", ""));
    return true;
  }

  if (op == "validate_call_arguments") {
    semops::impl_sem_validate_call_arguments(s,
        args.value("calleeField",       ""),
        args.value("argumentsField",    ""),
        args.value("argumentItemField", "ITEM"),
        args.value("allowNumericWidening", false),
        args.value("diagnoseArity", false),
        args.value("elementBaseField", ""),
        args.value("fieldBaseField", ""),
        args.value("dereferenceField", ""));
    return true;
  }

  if (op == "validate_assignment_lhs") {
    semops::impl_sem_validate_assignment_lhs(s,
        args.value("lhsField", ""),
        args.value("elementBaseField", ""),
        args.value("fieldBaseField", ""),
        args.value("dereferenceField", ""));
    return true;
  }

  if (op == "validate_callee_is_procedure") {
    semops::impl_sem_validate_callee_is_procedure(s, args.value("calleeField", ""));
    return true;
  }

  if (op == "declare_type_alias") {
    semops::impl_sem_declare_type_alias(s,
        args.value("identField", "IDENT"),
        args.value("typeField",  "TYPE"));
    return true;
  }

  if (op == "resolve_type_alias") {
    semops::impl_sem_resolve_type_alias(s,
        args.value("identField", "IDENT"),
        args.value("typeField",  "TYPE"));
    return true;
  }

  if (op == "validate_assignment_types") {
    semops::impl_sem_validate_assignment_types(s,
        args.value("lhsField", ""),
        args.value("rhsField", ""));
    return true;
  }

  if (op == "apply_unary_operator_typing") {
    semops::impl_sem_apply_unary_operator_typing(s,
        args.contains("operatorField") ? args["operatorField"].value("name", "") : "",
        args.contains("operand")       ? args["operand"].value("name", "")       : "",
        args.contains("table")         ? args["table"].value("name", "")         : "");
    return true;
  }

  if (op == "apply_binary_operator_typing") {
    semops::impl_sem_apply_binary_operator_typing(s,
        args.contains("operatorField") ? args["operatorField"].value("name", "") : "",
        args.contains("lhs")           ? args["lhs"].value("name", "")           : "",
        args.contains("rhs")           ? args["rhs"].value("name", "")           : "",
        args.contains("table")         ? args["table"].value("name", "")         : "");
    return true;
  }

  if (op == "bind_builtin_identifier") {
    semops::impl_sem_bind_builtin_identifier(s, args.value("table", ""));
    return true;
  }

  if (op == "set_type_from_builtin_call_table") {
    semops::impl_sem_set_type_from_builtin_call_table(s,
        args.value("table", ""),
        args.value("argumentsField", ""));
    return true;
  }

  if (op == "resolve_array_type_spec") {
    semops::impl_sem_resolve_array_type_spec(s,
        args.value("lowField",  ""),
        args.value("highField", ""),
        args.value("elementTypeField", ""));
    return true;
  }

  if (op == "resolve_array_access_type") {
    semops::impl_sem_resolve_array_access_type(s,
        args.value("arrayVarField", ""),
        args.value("roleField",     "role"),
        args.value("indexField",    ""),
        args.value("callFunctionBase", false),
        args.value("recordVarField", ""));
    return true;
  }

  if (op == "resolve_record_type_spec") {
    semops::impl_sem_resolve_record_type_spec(s,
        args.value("fieldsField", "FIELDS"));
    return true;
  }

  if (op == "resolve_field_access_type") {
    semops::impl_sem_resolve_field_access_type(s,
        args.value("recordVarField", "RECORD_VAR"),
        args.value("fieldNameField", "FIELD_NAME"),
        args.value("roleField",      "role"),
        args.value("callFunctionBase", false),
        args.value("arrayVarField",  ""));
    return true;
  }

  if (op == "declare_enum_values") {
    semops::impl_sem_declare_enum_values(s,
        args.value("valuesField", "VALUES"));
    return true;
  }

  if (op == "resolve_enum_type_spec") {
    semops::impl_sem_resolve_enum_type_spec(s,
        args.value("valuesField", "VALUES"));
    return true;
  }

  if (op == "resolve_subrange_type_spec") {
    semops::impl_sem_resolve_subrange_type_spec(s,
        args.value("lowField",  "LOW"),
        args.value("highField", "HIGH"));
    return true;
  }

  if (op == "resolve_pointer_type_spec") {
    semops::impl_sem_resolve_pointer_type_spec(s,
        args.value("elementField", "ELEMENT_TYPE"));
    return true;
  }

  if (op == "resolve_set_type_spec") {
    semops::impl_sem_resolve_set_type_spec(s,
        args.value("elementTypeField", "ELEMENT_TYPE"));
    return true;
  }

  if (op == "resolve_set_literal_type") {
    semops::impl_sem_resolve_set_literal_type(s,
        args.value("elementsField", "ELEMENTS"));
    return true;
  }

  if (op == "resolve_set_element_range_type") {
    semops::impl_sem_resolve_set_element_range_type(s,
        args.value("lowField", "LOW"));
    return true;
  }

  if (op == "resolve_deref_type") {
    semops::impl_sem_resolve_deref_type(s,
        args.value("ptrField",  "POINTER"),
        args.value("roleField", "role"),
        args.value("callFunctionBase", false));
    return true;
  }

  if (op == "resolve_address_of_type") {
    semops::impl_sem_resolve_address_of_type(s,
        args.value("varField", "VARIABLE"));
    return true;
  }

  if (op == "resolve_nil_literal_type") {
    semops::impl_sem_resolve_nil_literal_type(s);
    return true;
  }

  if (op == "resolve_new_stmt") {
    semops::impl_sem_resolve_new_stmt(s,
        args.value("ptrVarField", "POINTER_VAR"));
    return true;
  }

  if (op == "resolve_dispose_stmt") {
    semops::impl_sem_resolve_dispose_stmt(s,
        args.value("ptrVarField", "POINTER_VAR"));
    return true;
  }

  if (op == "hook_call") {
    const std::string fn = args.value("fn", "");
    if (fn.empty()) return true;
    auto hookFn = ::bucle::sem::findSemStateHook(s.package.language, fn);
    if (!hookFn) {
      err = "Unregistered sem state hook: " + fn + " (language: " + s.package.language + ")";
      return false;
    }
    hookFn(s);
    return true;
  }

  err = "Unsupported semantic opcode: " + op;
  return false;
}

bool execute_rule(const SemanticRule& rule, SemOpState& state, bool& breakRules, std::string& err) {
  if (!eval_match(rule.match, state, err)) return err.empty();
  if (rule.steps.empty()) { err = "Rule has no steps array."; return false; }
  for (const auto& step : rule.steps)
    if (!exec_instruction(step, state, err)) return false;
  breakRules = (rule.control == "break_node_rules");
  return true;
}

void collect_child_nodes(const ::bucle::ast::BaseASTNode& node,
                         std::vector<const ::bucle::ast::BaseASTNode*>& out) {
  for (const auto& fd : node.getFieldDescriptors()) {
    ::bucle::ast::FieldRole role = fd.role;
    if (role == ::bucle::ast::FieldRole::Auto && fd.getterAny) role = ::bucle::ast::FieldRole::Child;
    if (role != ::bucle::ast::FieldRole::Child || !fd.getterAny) continue;
    void* raw = nullptr;
    if (!fd.getterAny(const_cast<::bucle::ast::BaseASTNode*>(&node), raw) || !raw) continue;
    out.push_back(static_cast<const ::bucle::ast::BaseASTNode*>(raw));
  }
}

struct ChildEdge {
  std::string fieldName;
  const ::bucle::ast::BaseASTNode* node = nullptr;
};

void collect_child_edges(const ::bucle::ast::BaseASTNode& node,
                         std::vector<ChildEdge>& out) {
  for (const auto& fd : node.getFieldDescriptors()) {
    ::bucle::ast::FieldRole role = fd.role;
    if (role == ::bucle::ast::FieldRole::Auto && fd.getterAny) role = ::bucle::ast::FieldRole::Child;
    if (role != ::bucle::ast::FieldRole::Child || !fd.getterAny) continue;
    void* raw = nullptr;
    if (!fd.getterAny(const_cast<::bucle::ast::BaseASTNode*>(&node), raw) || !raw) continue;
    out.push_back({fd.name, static_cast<const ::bucle::ast::BaseASTNode*>(raw)});
  }
}

bool field_is_deferred(const std::vector<std::string>& fields, const std::string& field) {
  for (const auto& candidate : fields) {
    if (::bucle::ast::ast_lower_copy(candidate) == field) return true;
  }
  return false;
}

const std::vector<std::string>* deferred_fields_for(
    const SemanticPass& pass,
    const std::vector<SemanticDeferredChildFields>& entries,
    const ::bucle::ast::BaseASTNode& node) {
  if (pass.traversal.order != "postorder") return nullptr;
  for (const auto& entry : entries) {
    if (node_type_matches(node, entry.nodeType)) return &entry.fields;
  }
  return nullptr;
}

// A child subtree queued by deferChildFieldsUntilAfterWalk, with the scope it
// would have been walked under.
struct AfterWalkEntry {
  const ::bucle::ast::BaseASTNode* node = nullptr;
  const Scope* enclosingScope = nullptr;
};

bool execute_rules_for_node(const SemanticPass& pass, SemOpState& state, std::string& err) {
  if (pass.rules.empty()) { err = "Pass has no rules array."; return false; }
  for (const auto& rule : pass.rules) {
    bool breakRules = false;
    if (!execute_rule(rule, state, breakRules, err)) {
      if (err.empty()) continue;
      return false;
    }
    if (breakRules) break;
  }
  return true;
}

bool walk_pass(const SemanticPass& pass,
               const ::bucle::ast::BaseASTNode& node,
               Context& sem,
               const SemanticPackage& package,
               const Scope* enclosingScope,
               std::vector<AfterWalkEntry>& afterWalk,
               std::string& err) {
  const std::string order = pass.traversal.order.empty() ? "preorder" : pass.traversal.order;
  if (enclosingScope && sem.owningScope.find(&node) == sem.owningScope.end())
    sem.owningScope[&node] = enclosingScope;

  SemOpState state{package, sem, &node, enclosingScope};

  if (order == "preorder")
    if (!execute_rules_for_node(pass, state, err)) return false;

  const Scope* childScope = enclosingScope;
  auto it = sem.owningScope.find(&node);
  if (it != sem.owningScope.end()) childScope = it->second;

  if (const auto* deferredFields = deferred_fields_for(
          pass, pass.traversal.deferChildFieldsUntilAfterProcess, node)) {
    std::vector<ChildEdge> children;
    collect_child_edges(node, children);
    for (const auto& child : children) {
      if (!child.node || field_is_deferred(*deferredFields, child.fieldName)) continue;
      if (!walk_pass(pass, *child.node, sem, package, childScope, afterWalk, err))
        return false;
    }
    if (!execute_rules_for_node(pass, state, err)) return false;
    for (const auto& child : children) {
      if (!child.node || !field_is_deferred(*deferredFields, child.fieldName)) continue;
      if (!walk_pass(pass, *child.node, sem, package, childScope, afterWalk, err))
        return false;
    }
    return true;
  }

  if (const auto* queuedFields = deferred_fields_for(
          pass, pass.traversal.deferChildFieldsUntilAfterWalk, node)) {
    std::vector<ChildEdge> children;
    collect_child_edges(node, children);
    for (const auto& child : children) {
      if (!child.node) continue;
      if (field_is_deferred(*queuedFields, child.fieldName)) {
        afterWalk.push_back({child.node, childScope});
        continue;
      }
      if (!walk_pass(pass, *child.node, sem, package, childScope, afterWalk, err))
        return false;
    }
    return execute_rules_for_node(pass, state, err);
  }

  std::vector<const ::bucle::ast::BaseASTNode*> children;
  collect_child_nodes(node, children);
  for (const auto* child : children) {
    if (!child) continue;
    if (!walk_pass(pass, *child, sem, package, childScope, afterWalk, err)) return false;
  }

  if (order == "postorder")
    if (!execute_rules_for_node(pass, state, err)) return false;

  return true;
}

} // namespace

void prepareSemanticContextForPackage(const SemanticPackage& package, Context& sem) {
  sem.languageKey = package.language;
  for (const auto& entry : package.builtinTypes)
    (void)helpers::ensureBuiltinType(sem, entry);
}

bool executeSemanticPassOrder(const SemanticPackage& package,
                              const ::bucle::ast::BaseASTNode& root,
                              Context& sem,
                              const std::vector<const SemanticPass*>& executionOrder,
                              std::string& err) {
  if (executionOrder.empty()) { return true; } // no passes — language has no semantic analysis
  for (const SemanticPass* pass : executionOrder) {
    if (!pass) { err = "Invalid semantic pass entry."; return false; }
    std::vector<AfterWalkEntry> afterWalk;
    if (!walk_pass(*pass, root, sem, package, nullptr, afterWalk, err)) return false;
    // First queued, first walked; an entry may queue more, so index rather
    // than iterate, and copy the entry before the walk can reallocate.
    for (std::size_t i = 0; i < afterWalk.size(); ++i) {
      const AfterWalkEntry entry = afterWalk[i];
      if (!walk_pass(*pass, *entry.node, sem, package, entry.enclosingScope,
                     afterWalk, err))
        return false;
    }
  }
  return true;
}

bool interpretSemanticPackage(const SemanticPackage& package,
                              const ::bucle::ast::BaseASTNode& root,
                              Context& sem,
                              const std::vector<const SemanticPass*>& executionOrder,
                              std::string& err) {
  // Save any unit metadata populated by bridge pre-passes (e.g. resolve-uses)
  // before the full context reset below. The owned Scope/Symbol/Type objects
  // must be saved alongside the raw Scope*/Type* references so pointers remain
  // valid - e.g. injected external symbols' declaredType is resolved to a Type*
  // during the bridge pass (cross-unit type propagation) and would otherwise
  // dangle once `sem = {}` destroys the owning vector. Dimensional system
  // tables are included because BUCHAR's module-resolution bridge replays
  // imported modules' basedim/dim declarations into these tables (rule P2).
  auto bridgeScopes     = std::move(sem.scopes);
  auto bridgeSymbols    = std::move(sem.symbols);
  auto bridgeTypes      = std::move(sem.types);
  auto bridgeUnitScopes    = std::move(sem.unitScopes);
  auto bridgeUnitFilePaths = std::move(sem.unitFilePaths);
  auto bridgeUnitInitNames = std::move(sem.unitInitNames);
  auto bridgeUnitFinalNames= std::move(sem.unitFinalNames);
  auto bridgeUnitInitSet   = std::move(sem.unitInitSet);
  auto bridgeUnitFinalSet  = std::move(sem.unitFinalSet);
  // 5-11b/DG-5-T: retained imported-module ASTs. Injected external symbols'
  // declNode point into these trees; they must outlive the reset (rule P2).
  auto bridgeRetainedModuleAsts = std::move(sem.retainedModuleAsts);
  // 5-11c G4b: constant values a bridge pass stamps on imported decl nodes (e.g.
  // cross-module enum-value ordinals, keyed by the value's decl node inside a
  // retained module AST). The lowering resolves an enum-value use through
  // `symbol->declNode → constValue[declNode]`, so these entries must outlive the
  // reset or the value silently reads as 0 in the dynamic pipeline (rule P2).
  auto bridgeConstValue       = std::move(sem.constValue);
  // BUCHAR/3-6: leaf facts a bridge pass resolved on a retained module AST. The
  // module's `expr` bodies are analysed at export, and both consumers of such a
  // body — symbolic-call type inference and the inline expansion in lowering —
  // read `resolvedType`/`resolvedSymbol` on the module's own nodes. Without these
  // two, cross-module `expr` works in hardcoded mode and fails in dynamic (rule
  // P2). The keys are nodes of the retained trees, disjoint from anything the
  // JSON-driven passes below will stamp on the program's own AST.
  auto bridgeResolvedType     = std::move(sem.resolvedType);
  auto bridgeResolvedSymbol   = std::move(sem.resolvedSymbol);
  // BUCHAR/3-16: the exact exponent of a power node in such a body, and the
  // builtin binding of a call in one, for the same two consumers and the same
  // reason.
  auto bridgePowerExponent    = std::move(sem.powerExponent);
  // BUCHAR/5-38: an over-wide integer literal such a body left unresolved.
  auto bridgeUnresolvedIntegerLiterals = std::move(sem.unresolvedIntegerLiterals);
  auto bridgeResolvedCall     = std::move(sem.resolvedCall);
  // BUCLE/VARIANT-1: the alternative a boxed value or a projection names.
  auto bridgeTaggedUnionAlternative = std::move(sem.taggedUnionAlternative);
  auto bridgeDimSystems       = std::move(sem.dimSystems);
  auto bridgeDimNamespaces    = std::move(sem.dimNamespaces);
  auto bridgeDimPrefixes      = std::move(sem.dimPrefixes);
  auto bridgeConversionRules  = std::move(sem.conversionRules);
  auto bridgeDimVecKeyToDimName = std::move(sem.dimVecKeyToDimName);
  const std::string savedSourceFilePath    = sem.sourceFilePath;
  // BUCLE/MODPATH-1: where modules are looked for is an input like the source
  // path, and must not differ between the bridge and the package passes (P2).
  auto savedModuleSearchRoots = std::move(sem.moduleSearchRoots);
  // Literal type names must survive the reset so number-type inference inside
  // the JSON-driven passes stamps literals with the correct language-specific
  // names (e.g. "int"/"float" for BUCHAR, "integer"/"real" for PASCALLI).
  // Rule P2: save before reset, restore after.
  const std::string savedLiteralIntTypeName  = sem.literalIntTypeName;
  const std::string savedLiteralRealTypeName = sem.literalRealTypeName;
  // BUCLE/PARITY-1: which scope holds the program's builtins is an input like
  // the source path, not something the reset may re-decide (rule P2). The saved
  // scopes are restored below by pushing them into `sem.scopes` directly rather
  // than through `createScope`, so nothing re-claims this slot on their behalf.
  //
  // In practice this is null today: BUCHAR's module-resolution bridge clears it
  // again once each imported module's own passes have run, and no other bridge
  // pass creates a Global scope. Carrying it anyway is what keeps the two modes
  // from drifting a second time — a bridge pass that one day builds the
  // program's global scope would otherwise have it silently discarded here, and
  // the hardcoded pipeline, which never resets, would keep it.
  const Scope* savedGlobalScope = sem.globalScope;

  sem = {};  // Full context reset for a clean JSON-driven interpretation pass.

  // Restore: source path, literal type names, owned objects, and unit metadata
  // so bindIdentifier can resolve imported unit symbols during the JSON
  // name-resolution pass.
  sem.sourceFilePath    = savedSourceFilePath;
  sem.moduleSearchRoots = std::move(savedModuleSearchRoots);
  sem.literalIntTypeName  = savedLiteralIntTypeName;
  sem.literalRealTypeName = savedLiteralRealTypeName;
  sem.globalScope         = savedGlobalScope;
  for (auto& s : bridgeScopes)  sem.scopes.push_back(std::move(s));
  for (auto& s : bridgeSymbols) sem.symbols.push_back(std::move(s));
  for (auto& t : bridgeTypes)   sem.types.push_back(std::move(t));
  sem.unitScopes    = std::move(bridgeUnitScopes);
  sem.unitFilePaths = std::move(bridgeUnitFilePaths);
  sem.unitInitNames = std::move(bridgeUnitInitNames);
  sem.unitFinalNames= std::move(bridgeUnitFinalNames);
  sem.unitInitSet   = std::move(bridgeUnitInitSet);
  sem.unitFinalSet  = std::move(bridgeUnitFinalSet);
  sem.retainedModuleAsts = std::move(bridgeRetainedModuleAsts);
  sem.constValue      = std::move(bridgeConstValue);
  sem.resolvedType    = std::move(bridgeResolvedType);
  sem.resolvedSymbol  = std::move(bridgeResolvedSymbol);
  sem.powerExponent   = std::move(bridgePowerExponent);
  sem.unresolvedIntegerLiterals = std::move(bridgeUnresolvedIntegerLiterals);
  sem.resolvedCall    = std::move(bridgeResolvedCall);
  sem.taggedUnionAlternative = std::move(bridgeTaggedUnionAlternative);
  sem.dimSystems      = std::move(bridgeDimSystems);
  sem.dimNamespaces   = std::move(bridgeDimNamespaces);
  sem.dimPrefixes       = std::move(bridgeDimPrefixes);
  sem.conversionRules   = std::move(bridgeConversionRules);
  sem.dimVecKeyToDimName  = std::move(bridgeDimVecKeyToDimName);

  prepareSemanticContextForPackage(package, sem);
  return executeSemanticPassOrder(package, root, sem, executionOrder, err);
}

} // namespace bucle::sem
