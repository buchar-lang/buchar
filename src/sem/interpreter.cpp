// =============================================
// File: src\sem\interpreter.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/sem/interpreter.hpp>

#include <bucle/ast/ast_kernel.hpp>
#include <bucle/ast/ast_node_factory.hpp>
#include <bucle/sem/hook_registry.hpp>
#include <bucle/sem/names.hpp>

#include <algorithm>
#include <cmath>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>

namespace bucle::sem {
namespace {

using Json = nlohmann::json;

std::string node_name(const ::bucle::ast::BaseASTNode& node) {
  std::string name;
  if (::bucle::ast::ASTNodeFactory::tryGetTypeNameById(node.nodeTypeId(), name)) {
    return name;
  }
  return {};
}

bool node_type_matches(const ::bucle::ast::BaseASTNode& node, const std::string& expected) {
  const std::string actual = node_name(node);
  if (actual == expected) return true;

  const std::string needle = "::" + expected;
  if (actual.size() > needle.size() &&
      actual.compare(actual.size() - needle.size(), needle.size(), needle) == 0) {
    return true;
  }

  return false;
}

bool package_case_sensitive(const Json& package) {
  if (!package.is_object()) return true;
  if (!package.contains("namePolicy")) return true;
  const auto& policy = package["namePolicy"];
  if (!policy.is_object()) return true;
  if (!policy.contains("caseSensitive")) return true;
  return policy["caseSensitive"].get<bool>();
}

std::string canonical_name(const Json& package, const std::string& text) {
  return canonicalize_name(text, package_case_sensitive(package));
}

std::string canonical_operator(const std::string& text) {
  return canonicalize_name(text, false);
}

TypeKind builtin_type_kind(const std::string& name) {
  if (name == "void") return TypeKind::Void;
  if (name == "integer") return TypeKind::Integer;
  if (name == "real") return TypeKind::Real;
  if (name == "boolean") return TypeKind::Boolean;
  if (name == "string") return TypeKind::String;
  return TypeKind::Error;
}

Type* ensure_builtin_type(Context& sem, const std::string& name) {
  const TypeKind kind = builtin_type_kind(name);
  for (const auto& type : sem.types) {
    if (type && type->kind == kind && type->name == name) return type.get();
  }
  return sem.createType(kind, name);
}

const Scope* scope_by_owner(const Context& sem, const ::bucle::ast::BaseASTNode* owner) {
  for (const auto& scope : sem.scopes) {
    if (scope && scope->owner == owner) return scope.get();
  }
  return nullptr;
}

const Symbol* declare_symbol(Context& sem,
                             const Scope* scope,
                             SymbolKind kind,
                             const std::string& name,
                             const ::bucle::ast::BaseASTNode* declNode,
                             bool isMutable,
                             const Json& package) {
  if (!scope) return nullptr;
  Scope* writable = const_cast<Scope*>(scope);
  const std::string key = canonical_name(package, name);
  auto it = writable->names.find(key);
  if (it != writable->names.end()) return it->second;

  Symbol* symbol = sem.createSymbol(kind, name);
  symbol->declNode = declNode;
  symbol->scope = scope;
  symbol->isMutable = isMutable;
  writable->names.emplace(key, symbol);
  return symbol;
}

const Symbol* ensure_builtin_symbol(Context& sem, const std::string& name, const Json& package) {
  if (!sem.globalScope) sem.createScope(ScopeKind::Global);
  Scope* global = const_cast<Scope*>(sem.globalScope);
  const std::string key = canonical_name(package, name);
  auto it = global->names.find(key);
  if (it != global->names.end()) return it->second;

  Symbol* symbol = sem.createSymbol(SymbolKind::Builtin, name);
  symbol->scope = global;
  global->names.emplace(key, symbol);
  return symbol;
}

const Symbol* lookup_symbol(const Scope* scope, const std::string& name, const Json& package) {
  const std::string key = canonical_name(package, name);
  const Scope* current = scope;
  while (current) {
    auto it = current->names.find(key);
    if (it != current->names.end()) return it->second;
    current = current->parent;
  }
  return nullptr;
}

BuiltinKind builtin_kind_from_table(const Json& package, const std::string& name) {
  if (!package.contains("tables")) return BuiltinKind::None;
  const auto& tables = package["tables"];
  if (!tables.is_object()) return BuiltinKind::None;
  auto it = tables.find("builtins");
  if (it == tables.end() || !it->is_object()) return BuiltinKind::None;
  const std::string key = canonical_operator(name);
  auto bt = it->find(key);
  if (bt == it->end() || !bt->is_string()) return BuiltinKind::None;
  const std::string value = bt->get<std::string>();
  if (value == "Write") return BuiltinKind::Write;
  if (value == "WriteLn") return BuiltinKind::WriteLn;
  if (value == "Read") return BuiltinKind::Read;
  if (value == "ReadLn") return BuiltinKind::ReadLn;
  return BuiltinKind::None;
}

const ::bucle::ast::BaseASTNode* child_field_node(const ::bucle::ast::BaseASTNode& node, const std::string& field) {
  const ::bucle::ast::BaseASTNode* child = nullptr;
  if (node.getField(field, child)) return child;
  return nullptr;
}

bool scalar_field_string(const ::bucle::ast::BaseASTNode& node,
                         const std::string& field,
                         std::string& out) {
  const std::string lowered = ::bucle::ast::ast_lower_copy(field);
  for (const auto& fd : node.getFieldDescriptors()) {
    if (fd.name != lowered) continue;
    if (!fd.getterStr) return false;
    return node.getFieldStr(field, out);
  }
  return false;
}

bool extract_identifier_like_text(const ::bucle::ast::BaseASTNode& node, std::string& out) {
  if (node.getField("identifier", out)) return true;
  if (node.getField("tname", out)) return true;
  if (node.getField("text", out)) return true;
  return false;
}

bool extract_string_operand_from_field(const ::bucle::ast::BaseASTNode& node,
                                       const std::string& field,
                                       std::string& out) {
  if (scalar_field_string(node, field, out)) return true;
  const auto* child = child_field_node(node, field);
  if (!child) return false;
  return extract_identifier_like_text(*child, out);
}

bool extract_bool_operand_from_field(const ::bucle::ast::BaseASTNode& node,
                                     const std::string& field,
                                     bool& out) {
  std::string text;
  if (!node.getFieldStr(field, text)) return false;
  const std::string key = canonical_operator(text);
  if (key == "true" || key == "1") {
    out = true;
    return true;
  }
  if (key == "false" || key == "0") {
    out = false;
    return true;
  }
  return false;
}

bool extract_double_operand_from_field(const ::bucle::ast::BaseASTNode& node,
                                       const std::string& field,
                                       double& out) {
  return node.getField(field, out);
}

std::vector<const ::bucle::ast::BaseASTNode*> collect_sequence_items(const ::bucle::ast::BaseASTNode* head) {
  std::vector<const ::bucle::ast::BaseASTNode*> items;
  std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
  const ::bucle::ast::BaseASTNode* current = head;
  while (current && seen.insert(current).second) {
    const ::bucle::ast::BaseASTNode* item = nullptr;
    const ::bucle::ast::BaseASTNode* next = nullptr;
    (void)current->getField("ITEM", item);
    (void)current->getField("NEXT", next);
    if (item) items.push_back(item);
    current = next;
  }
  return items;
}

bool type_matches_name(const Type* type, const std::string& name) {
  if (!type) return false;
  if (name == "numeric") {
    return type->kind == TypeKind::Integer || type->kind == TypeKind::Real;
  }
  return type->name == name;
}

struct ExecState {
  const Json& package;
  Context& sem;
  const ::bucle::ast::BaseASTNode* currentNode = nullptr;
  const Scope* enclosingScope = nullptr;
};

const Json* find_pass_by_name(const Json& package, const std::string& name) {
  if (!package.contains("passes") || !package["passes"].is_array()) return nullptr;
  for (const auto& pass : package["passes"]) {
    if (pass.is_object() && pass.value("name", "") == name) return &pass;
  }
  return nullptr;
}

const ::bucle::ast::BaseASTNode* resolve_node_operand(const Json& operand, const ExecState& state);

const Scope* resolve_scope_operand(const Json& operand, const ExecState& state, bool& ok) {
  ok = true;
  if (!operand.is_object()) {
    ok = false;
    return nullptr;
  }
  const std::string kind = operand.value("kind", "");
  if (kind == "literal") {
    if (operand.contains("value") && operand["value"].is_null()) return nullptr;
    ok = false;
    return nullptr;
  }
  if (kind == "enclosingScope") return state.enclosingScope;
  if (kind == "fact") {
    const std::string table = operand.value("table", "");
    if (table != "owningScope") {
      ok = false;
      return nullptr;
    }
    const auto* node = resolve_node_operand(operand["node"], state);
    if (!node) return nullptr;
    auto it = state.sem.owningScope.find(node);
    if (it == state.sem.owningScope.end()) return nullptr;
    return it->second;
  }
  ok = false;
  return nullptr;
}

const ::bucle::ast::BaseASTNode* resolve_node_operand(const Json& operand, const ExecState& state) {
  if (!operand.is_object()) return nullptr;
  const std::string kind = operand.value("kind", "");
  if (kind == "currentNode") return state.currentNode;
  if (kind == "field" && state.currentNode) {
    return child_field_node(*state.currentNode, operand.value("name", ""));
  }
  if (kind == "fact") {
    const std::string table = operand.value("table", "");
    if (table.empty()) return nullptr;
    const auto* base = resolve_node_operand(operand["node"], state);
    if (!base) return nullptr;
    if (table == "owningScope" ||
        table == "resolvedSymbol" ||
        table == "resolvedType" ||
        table == "constValue" ||
        table == "resolvedCall" ||
        table == "valueCategory") {
      return base;
    }
  }
  return nullptr;
}

bool resolve_literal_bool(const Json& operand, bool& out) {
  if (!operand.is_object()) return false;
  if (operand.value("kind", "") != "literal") return false;
  if (!operand.contains("value") || !operand["value"].is_boolean()) return false;
  out = operand["value"].get<bool>();
  return true;
}

bool resolve_literal_string(const Json& operand, std::string& out) {
  if (!operand.is_object()) return false;
  if (operand.value("kind", "") != "literal") return false;
  if (!operand.contains("value") || !operand["value"].is_string()) return false;
  out = operand["value"].get<std::string>();
  return true;
}

bool fact_exists(const Json& operand, const ExecState& state) {
  if (!operand.is_object()) return false;
  if (operand.value("kind", "") != "fact") return false;
  const std::string table = operand.value("table", "");
  const auto* node = resolve_node_operand(operand["node"], state);
  if (!node) return false;
  if (table == "owningScope") return state.sem.owningScope.find(node) != state.sem.owningScope.end();
  if (table == "resolvedSymbol") return state.sem.resolvedSymbol.find(node) != state.sem.resolvedSymbol.end();
  if (table == "resolvedType") return state.sem.resolvedType.find(node) != state.sem.resolvedType.end();
  if (table == "constValue") return state.sem.constValue.find(node) != state.sem.constValue.end();
  if (table == "resolvedCall") return state.sem.resolvedCall.find(node) != state.sem.resolvedCall.end();
  if (table == "valueCategory") return state.sem.valueCategory.find(node) != state.sem.valueCategory.end();
  return false;
}

const Type* resolved_type_for_node(const ::bucle::ast::BaseASTNode* node, const Context& sem) {
  if (!node) return nullptr;
  auto it = sem.resolvedType.find(node);
  if (it == sem.resolvedType.end()) return nullptr;
  return it->second;
}

bool run_hook(Context& sem,
              const ::bucle::ast::BaseASTNode& node,
              const std::string& hookName,
              const Json& package,
              std::string& err) {
  SemanticHookFn fn = findSemanticHook(hookName);
  if (!fn) {
    err = "Unknown semantic hook: " + hookName;
    return false;
  }
  return fn(sem, node, package, err);
}

bool eval_predicate(const Json& pred, const ExecState& state, std::string& err) {
  if (!pred.is_object()) {
    err = "Predicate is not an object.";
    return false;
  }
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
  if (op == "if_bound") {
    return fact_exists(args["fact"], state);
  }
  if (op == "if_unbound") {
    return !fact_exists(args["fact"], state);
  }

  err = "Unsupported predicate opcode: " + op;
  return false;
}

bool eval_match(const Json& match, const ExecState& state, std::string& err) {
  bool hasClause = false;
  if (match.contains("all")) {
    hasClause = true;
    for (const auto& pred : match["all"]) {
      if (!eval_predicate(pred, state, err)) return false;
    }
  }
  if (match.contains("any")) {
    hasClause = true;
    bool any = false;
    for (const auto& pred : match["any"]) {
      if (eval_predicate(pred, state, err)) {
        any = true;
        break;
      }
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
  if (!hasClause) {
    err = "Match object has no predicates.";
    return false;
  }
  return true;
}

bool exec_instruction(const Json& step, ExecState& state, std::string& err) {
  const std::string op = step.value("op", "");
  const Json& args = step.contains("args") ? step["args"] : Json::object();

  if (op == "create_scope") {
    std::string scopeKindText;
    if (!resolve_literal_string(args["scopeKind"], scopeKindText)) {
      err = "create_scope.scopeKind must be a literal string.";
      return false;
    }
    const ::bucle::ast::BaseASTNode* owner = resolve_node_operand(args["ownerNode"], state);
    bool ok = false;
    const Scope* parent = resolve_scope_operand(args["parentScope"], state, ok);
    if (!ok) {
      err = "create_scope.parentScope is invalid.";
      return false;
    }
    ScopeKind kind = ScopeKind::Block;
    if (scopeKindText == "Global") kind = ScopeKind::Global;
    else if (scopeKindText == "Routine") kind = ScopeKind::Routine;
    else if (scopeKindText == "Block") kind = ScopeKind::Block;
    else if (scopeKindText == "Loop") kind = ScopeKind::Loop;
    else if (scopeKindText == "Conditional") kind = ScopeKind::Conditional;
    else if (scopeKindText == "Type") kind = ScopeKind::Type;
    state.sem.createScope(kind, parent, owner);
    return true;
  }

  if (op == "set_owning_scope") {
    const ::bucle::ast::BaseASTNode* target = resolve_node_operand(args["target"], state);
    const ::bucle::ast::BaseASTNode* owner = resolve_node_operand(args["scopeFromOwner"], state);
    if (!target || !owner) {
      err = "set_owning_scope requires valid target and owner nodes.";
      return false;
    }
    const Scope* scope = scope_by_owner(state.sem, owner);
    if (!scope) {
      err = "set_owning_scope could not find scope for owner node.";
      return false;
    }
    state.sem.owningScope[target] = scope;
    return true;
  }

  if (op == "declare_symbol") {
    std::string kindText;
    if (!resolve_literal_string(args["symbolKind"], kindText)) {
      err = "declare_symbol.symbolKind must be a literal string.";
      return false;
    }
    std::string name;
    if (!state.currentNode ||
        !extract_string_operand_from_field(*state.currentNode, args["name"].value("name", ""), name)) {
      err = "declare_symbol.name could not be resolved.";
      return false;
    }
    bool ok = false;
    const Scope* scope = resolve_scope_operand(args["scope"], state, ok);
    if (!ok || !scope) {
      err = "declare_symbol.scope could not be resolved.";
      return false;
    }
    SymbolKind kind = SymbolKind::Variable;
    bool isMutable = false;
    if (kindText == "Procedure") kind = SymbolKind::Procedure;
    else if (kindText == "Function") kind = SymbolKind::Function;
    else if (kindText == "Parameter") { kind = SymbolKind::Parameter; isMutable = true; }
    else if (kindText == "Variable") { kind = SymbolKind::Variable; isMutable = true; }
    else if (kindText == "Constant") kind = SymbolKind::Constant;
    else if (kindText == "Label") kind = SymbolKind::Label;
    const ::bucle::ast::BaseASTNode* declNode = nullptr;
    if (state.currentNode && args["name"].value("kind", "") == "field") {
      declNode = child_field_node(*state.currentNode, args["name"].value("name", ""));
    }
    const Symbol* symbol = declare_symbol(state.sem, scope, kind, name, declNode, isMutable, state.package);
    bool record = false;
    if (args.contains("recordDeclIdentifier")) {
      (void)resolve_literal_bool(args["recordDeclIdentifier"], record);
    }
    if (record && declNode) state.sem.resolvedSymbol[declNode] = symbol;
    return true;
  }

  if (op == "declare_symbols_from_sequence") {
    std::string kindText;
    if (!resolve_literal_string(args["symbolKind"], kindText)) {
      err = "declare_symbols_from_sequence.symbolKind must be a literal string.";
      return false;
    }
    bool ok = false;
    const Scope* scope = resolve_scope_operand(args["scope"], state, ok);
    if (!ok || !scope) {
      err = "declare_symbols_from_sequence.scope could not be resolved.";
      return false;
    }
    const auto* head = resolve_node_operand(args["names"], state);
    SymbolKind kind = SymbolKind::Variable;
    bool isMutable = false;
    if (kindText == "Parameter") { kind = SymbolKind::Parameter; isMutable = true; }
    else if (kindText == "Variable") { kind = SymbolKind::Variable; isMutable = true; }
    else if (kindText == "Label") kind = SymbolKind::Label;
    bool record = false;
    if (args.contains("recordDeclIdentifiers")) {
      (void)resolve_literal_bool(args["recordDeclIdentifiers"], record);
    }
    for (const auto* item : collect_sequence_items(head)) {
      std::string name;
      if (!extract_identifier_like_text(*item, name)) continue;
      const Symbol* symbol = declare_symbol(state.sem, scope, kind, name, item, isMutable, state.package);
      if (record) state.sem.resolvedSymbol[item] = symbol;
    }
    return true;
  }

  if (op == "bind_identifier") {
    auto* ident = state.currentNode;
    if (!ident) {
      err = "bind_identifier requires a current node.";
      return false;
    }
    std::string name;
    if (!extract_identifier_like_text(*ident, name)) {
      err = "bind_identifier could not extract identifier text.";
      return false;
    }
    bool ok = false;
    const Scope* scope = resolve_scope_operand(args["scope"], state, ok);
    if (!ok) {
      err = "bind_identifier.scope is invalid.";
      return false;
    }
    const Symbol* symbol = lookup_symbol(scope, name, state.package);
    if (symbol) state.sem.resolvedSymbol[ident] = symbol;
    return true;
  }

  if (op == "bind_builtin") {
    if (!state.currentNode) {
      err = "bind_builtin requires a current node.";
      return false;
    }
    const auto* callee = resolve_node_operand(args["callee"], state);
    if (!callee) return true;
    std::string name;
    if (!extract_identifier_like_text(*callee, name)) return true;
    BuiltinKind builtin = builtin_kind_from_table(state.package, name);
    if (builtin == BuiltinKind::None) return true;
    bool onlyIfNoResolved = false;
    (void)resolve_literal_bool(args["onlyIfNoResolvedSymbol"], onlyIfNoResolved);
    auto it = state.sem.resolvedSymbol.find(callee);
    if (onlyIfNoResolved &&
        it != state.sem.resolvedSymbol.end() &&
        it->second &&
        it->second->kind != SymbolKind::Builtin) {
      return true;
    }

    CallBinding binding;
    binding.builtin = builtin;
    binding.calleeSymbol = ensure_builtin_symbol(state.sem, name, state.package);
    state.sem.resolvedSymbol[callee] = binding.calleeSymbol;
    state.sem.resolvedCall[state.currentNode] = binding;
    return true;
  }

  if (op == "invoke_hook") {
    std::string hookName;
    if (!resolve_literal_string(args["hook"], hookName)) {
      err = "invoke_hook.hook must be a literal string.";
      return false;
    }
    const auto* node = resolve_node_operand(args["node"], state);
    if (!node) {
      err = "invoke_hook.node could not be resolved.";
      return false;
    }
    return run_hook(state.sem, *node, hookName, state.package, err);
  }

  if (op == "set_type") {
    const auto* node = resolve_node_operand(args["target"], state);
    if (!node) {
      err = "set_type.target could not be resolved.";
      return false;
    }
    const Json& value = args["value"];
    if (!value.is_object() || value.value("kind", "") != "builtinType") {
      err = "set_type.value must be a builtinType operand.";
      return false;
    }
    state.sem.resolvedType[node] = ensure_builtin_type(state.sem, value.value("name", "error"));
    return true;
  }

  if (op == "set_type_from_symbol") {
    const auto* node = resolve_node_operand(args["target"], state);
    if (!node) {
      err = "set_type_from_symbol.target could not be resolved.";
      return false;
    }
    const Json& fact = args["symbol"];
    if (!fact.is_object() || fact.value("kind", "") != "fact" || fact.value("table", "") != "resolvedSymbol") {
      err = "set_type_from_symbol.symbol must be a resolvedSymbol fact operand.";
      return false;
    }
    const auto* symbolNode = resolve_node_operand(fact["node"], state);
    if (!symbolNode) return true;
    auto it = state.sem.resolvedSymbol.find(symbolNode);
    if (it != state.sem.resolvedSymbol.end() && it->second && it->second->declaredType) {
      state.sem.resolvedType[node] = it->second->declaredType;
    }
    return true;
  }

  if (op == "set_value_category") {
    const auto* node = resolve_node_operand(args["target"], state);
    if (!node) {
      err = "set_value_category.target could not be resolved.";
      return false;
    }
    std::string value;
    if (!resolve_literal_string(args["value"], value)) {
      err = "set_value_category.value must be a literal string.";
      return false;
    }
    ValueCategory category = ValueCategory::Invalid;
    if (value == "RValue") category = ValueCategory::RValue;
    else if (value == "LValue") category = ValueCategory::LValue;
    state.sem.valueCategory[node] = category;
    return true;
  }

  if (op == "set_const_literal") {
    const auto* node = resolve_node_operand(args["target"], state);
    if (!node) {
      err = "set_const_literal.target could not be resolved.";
      return false;
    }
    std::string constKind;
    if (!resolve_literal_string(args["constKind"], constKind)) {
      err = "set_const_literal.constKind must be a literal string.";
      return false;
    }
    ConstValue value;
    if (constKind == "String") {
      std::string text;
      if (!extract_string_operand_from_field(*state.currentNode, args["value"].value("name", ""), text)) {
        err = "set_const_literal could not read string field.";
        return false;
      }
      value.kind = ConstValue::Kind::String;
      value.stringValue = text;
    } else if (constKind == "Bool") {
      bool b = false;
      if (!extract_bool_operand_from_field(*state.currentNode, args["value"].value("name", ""), b)) {
        err = "set_const_literal could not read bool field.";
        return false;
      }
      value.kind = ConstValue::Kind::Bool;
      value.boolValue = b;
    } else if (constKind == "Int") {
      double d = 0.0;
      if (!extract_double_operand_from_field(*state.currentNode, args["value"].value("name", ""), d)) {
        err = "set_const_literal could not read number field.";
        return false;
      }
      value.kind = ConstValue::Kind::Int;
      value.intValue = static_cast<long long>(d);
    } else if (constKind == "Real") {
      double d = 0.0;
      if (!extract_double_operand_from_field(*state.currentNode, args["value"].value("name", ""), d)) {
        err = "set_const_literal could not read number field.";
        return false;
      }
      value.kind = ConstValue::Kind::Real;
      value.realValue = d;
    } else {
      err = "Unsupported const literal kind: " + constKind;
      return false;
    }
    state.sem.constValue[node] = std::move(value);
    return true;
  }

  if (op == "apply_unary_operator_typing") {
    if (!state.currentNode) {
      err = "apply_unary_operator_typing requires a current node.";
      return false;
    }
    std::string oper;
    if (!extract_string_operand_from_field(*state.currentNode, args["operatorField"].value("name", ""), oper)) {
      err = "apply_unary_operator_typing could not read operator field.";
      return false;
    }
    const auto* operandNode = resolve_node_operand(args["operand"], state);
    const Type* operandType = resolved_type_for_node(operandNode, state.sem);
    const Json& tableOp = args["table"];
    if (!tableOp.is_object() || tableOp.value("kind", "") != "table") {
      err = "apply_unary_operator_typing.table must be a table operand.";
      return false;
    }
    const std::string tableName = tableOp.value("name", "");
    if (!state.package.contains("tables") || !state.package["tables"].contains(tableName)) {
      err = "Missing typing table: " + tableName;
      return false;
    }
    const Json& rows = state.package["tables"][tableName];
    const std::string canonOper = canonical_operator(oper);
    for (const auto& row : rows) {
      if (canonical_operator(row.value("operator", "")) != canonOper) continue;
      if (!type_matches_name(operandType, row.value("operandType", ""))) continue;
      state.sem.resolvedType[state.currentNode] = ensure_builtin_type(state.sem, row.value("resultType", "error"));
      return true;
    }
    state.sem.resolvedType[state.currentNode] = ensure_builtin_type(state.sem, "error");
    return true;
  }

  if (op == "apply_binary_operator_typing") {
    if (!state.currentNode) {
      err = "apply_binary_operator_typing requires a current node.";
      return false;
    }
    std::string oper;
    if (!extract_string_operand_from_field(*state.currentNode, args["operatorField"].value("name", ""), oper)) {
      err = "apply_binary_operator_typing could not read operator field.";
      return false;
    }
    const Type* lhsType = resolved_type_for_node(resolve_node_operand(args["lhs"], state), state.sem);
    const Type* rhsType = resolved_type_for_node(resolve_node_operand(args["rhs"], state), state.sem);
    const Json& tableOp = args["table"];
    if (!tableOp.is_object() || tableOp.value("kind", "") != "table") {
      err = "apply_binary_operator_typing.table must be a table operand.";
      return false;
    }
    const std::string tableName = tableOp.value("name", "");
    if (!state.package.contains("tables") || !state.package["tables"].contains(tableName)) {
      err = "Missing typing table: " + tableName;
      return false;
    }
    const Json& rows = state.package["tables"][tableName];
    const std::string canonOper = canonical_operator(oper);
    for (const auto& row : rows) {
      if (canonical_operator(row.value("operator", "")) != canonOper) continue;
      if (!type_matches_name(lhsType, row.value("lhsType", ""))) continue;
      if (!type_matches_name(rhsType, row.value("rhsType", ""))) continue;
      state.sem.resolvedType[state.currentNode] = ensure_builtin_type(state.sem, row.value("resultType", "error"));
      return true;
    }
    state.sem.resolvedType[state.currentNode] = ensure_builtin_type(state.sem, "error");
    return true;
  }

  err = "Unsupported semantic opcode: " + op;
  return false;
}

bool execute_rule(const Json& rule, ExecState& state, bool& breakRules, std::string& err) {
  const Json& match = rule.contains("match") ? rule["match"] : Json::object();
  if (!eval_match(match, state, err)) return err.empty();

  if (!rule.contains("steps") || !rule["steps"].is_array()) {
    err = "Rule has no steps array.";
    return false;
  }
  for (const auto& step : rule["steps"]) {
    if (!exec_instruction(step, state, err)) return false;
  }
  if (rule.contains("control") && rule["control"].is_string()) {
    breakRules = (rule["control"].get<std::string>() == "break_node_rules");
  }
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

bool execute_rules_for_node(const Json& pass,
                            ExecState& state,
                            std::string& err) {
  if (!pass.contains("rules") || !pass["rules"].is_array()) {
    err = "Pass has no rules array.";
    return false;
  }
  for (const auto& rule : pass["rules"]) {
    bool breakRules = false;
    if (!execute_rule(rule, state, breakRules, err)) {
      if (err.empty()) continue;
      return false;
    }
    if (breakRules) break;
  }
  return true;
}

bool walk_pass(const Json& pass,
               const ::bucle::ast::BaseASTNode& node,
               Context& sem,
               const Json& package,
               const Scope* enclosingScope,
               std::string& err) {
  const std::string order = pass["traversal"].value("order", "preorder");
  if (enclosingScope && sem.owningScope.find(&node) == sem.owningScope.end()) {
    sem.owningScope[&node] = enclosingScope;
  }
  ExecState state{package, sem, &node, enclosingScope};

  if (order == "preorder") {
    if (!execute_rules_for_node(pass, state, err)) return false;
  }

  const Scope* childScope = enclosingScope;
  auto it = sem.owningScope.find(&node);
  if (it != sem.owningScope.end()) childScope = it->second;

  std::vector<const ::bucle::ast::BaseASTNode*> children;
  collect_child_nodes(node, children);
  for (const auto* child : children) {
    if (!child) continue;
    if (!walk_pass(pass, *child, sem, package, childScope, err)) return false;
  }

  if (order == "postorder") {
    if (!execute_rules_for_node(pass, state, err)) return false;
  }

  return true;
}

} // namespace

bool interpretSemanticPackage(const nlohmann::json& package,
                              const ::bucle::ast::BaseASTNode& root,
                              Context& sem,
                              const std::vector<std::string>& selectedPasses,
                              std::string& err) {
  if (!package.is_object()) {
    err = "Semantic package is not a JSON object.";
    return false;
  }
  if (!package.contains("passes") || !package["passes"].is_array()) {
    err = "Semantic package has no passes array.";
    return false;
  }

  sem = {};
  sem.languageKey = package.value("language", "");
  if (package.contains("builtinTypes") && package["builtinTypes"].is_array()) {
    for (const auto& entry : package["builtinTypes"]) {
      if (!entry.is_string()) continue;
      (void)ensure_builtin_type(sem, entry.get<std::string>());
    }
  }

  std::vector<const Json*> executionOrder;
  if (selectedPasses.empty()) {
    for (const auto& pass : package["passes"]) executionOrder.push_back(&pass);
  } else {
    bool anyExplicitPass = false;
    for (const auto& name : selectedPasses) {
      if (name.empty()) continue;
      anyExplicitPass = true;
      const Json* pass = find_pass_by_name(package, name);
      if (!pass) {
        err = "Selected semantic pass not found in package: " + name;
        return false;
      }
      executionOrder.push_back(pass);
    }
    if (!anyExplicitPass) {
      for (const auto& pass : package["passes"]) executionOrder.push_back(&pass);
    }
  }

  std::unordered_set<std::string> completed;
  for (const Json* pass : executionOrder) {
    if (!pass || !pass->is_object()) {
      err = "Invalid semantic pass entry.";
      return false;
    }
    if (pass->contains("requires") && (*pass)["requires"].is_array()) {
      for (const auto& dep : (*pass)["requires"]) {
        if (!dep.is_string()) continue;
        if (completed.find(dep.get<std::string>()) == completed.end()) {
          err = "Semantic pass dependency not satisfied: " + dep.get<std::string>();
          return false;
        }
      }
    }
    if (!walk_pass(*pass, root, sem, package, nullptr, err)) return false;
    completed.insert(pass->value("name", ""));
  }

  return true;
}

} // namespace bucle::sem
