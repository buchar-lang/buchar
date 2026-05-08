// =============================================
// File: src\sem\interpreter.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/sem/interpreter.hpp>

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

std::string canonical_operator(const std::string& text) {
  return canonicalize_name(text, false);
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

struct ExecState {
  const SemanticPackage& package;
  Context& sem;
  const ::bucle::ast::BaseASTNode* currentNode = nullptr;
  const Scope* enclosingScope = nullptr;
};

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
              const SemanticPackage& package,
              std::string& err) {
  SemanticHookFn fn = findSemanticHook(hookName);
  if (!fn) {
    err = "Unknown semantic hook: " + hookName;
    return false;
  }
  return fn(sem, node, package.raw, err);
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

bool exec_instruction(const SemanticInstruction& step, ExecState& state, std::string& err) {
  const std::string& op = step.op;
  const Json& args = step.args;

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
    const Scope* scope = helpers::scopeByOwner(state.sem, owner);
    if (!scope) {
      err = "set_owning_scope could not find scope for owner node.";
      return false;
    }
    helpers::setOwningScope(state.sem, target, owner);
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
    const Symbol* symbol = helpers::declareSymbol(state.sem, scope, kind, name, declNode, isMutable, state.package);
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
      const Symbol* symbol = helpers::declareSymbol(state.sem, scope, kind, name, item, isMutable, state.package);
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
    (void)helpers::bindIdentifier(state.sem, ident, name, scope, state.package);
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
    bool onlyIfNoResolved = false;
    (void)resolve_literal_bool(args["onlyIfNoResolvedSymbol"], onlyIfNoResolved);
    (void)helpers::bindBuiltinCall(state.sem, state.currentNode, callee, name, onlyIfNoResolved, state.package);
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
    helpers::setBuiltinType(state.sem, node, value.value("name", "error"));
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
    helpers::setTypeFromSymbol(state.sem, node, symbolNode);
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
    helpers::setValueCategory(state.sem, node, category);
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
    helpers::setConstValue(state.sem, node, std::move(value));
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
    return helpers::applyUnaryOperatorTyping(state.sem, state.currentNode, oper, operandType,
                                             state.package, tableName, &err);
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
    return helpers::applyBinaryOperatorTyping(state.sem, state.currentNode, oper, lhsType, rhsType,
                                              state.package, tableName, &err);
  }

  // ---- Parametric opcodes (Path A: F-2) ----
  // Field names are injected from JSON args; no language-specific strings are
  // hardcoded in these handlers.

  if (op == "set_type_from_scalar_field") {
    if (!state.currentNode) {
      err = "set_type_from_scalar_field requires a current node.";
      return false;
    }
    const std::string fieldName = args.value("field", "");
    if (fieldName.empty()) {
      err = "set_type_from_scalar_field.field must be a non-empty string.";
      return false;
    }
    std::string typeName;
    if (!extract_string_operand_from_field(*state.currentNode, fieldName, typeName)) {
      helpers::setBuiltinType(state.sem, state.currentNode, "error");
      return true;
    }
    const std::string key = canonicalize_name(typeName, state.package.namePolicy.caseSensitive);
    helpers::setBuiltinType(state.sem, state.currentNode, key);
    return true;
  }

  if (op == "infer_number_type_and_const") {
    if (!state.currentNode) {
      err = "infer_number_type_and_const requires a current node.";
      return false;
    }
    const std::string fieldName = args.value("valueField", "");
    if (fieldName.empty()) {
      err = "infer_number_type_and_const.valueField must be a non-empty string.";
      return false;
    }
    double d = 0.0;
    if (!extract_double_operand_from_field(*state.currentNode, fieldName, d)) {
      helpers::setBuiltinType(state.sem, state.currentNode, "error");
      return true;
    }
    const bool isIntegral = (std::floor(d) == d);
    ConstValue cv;
    if (isIntegral) {
      helpers::setBuiltinType(state.sem, state.currentNode, "integer");
      cv.kind = ConstValue::Kind::Int;
      cv.intValue = static_cast<long long>(d);
    } else {
      helpers::setBuiltinType(state.sem, state.currentNode, "real");
      cv.kind = ConstValue::Kind::Real;
      cv.realValue = d;
    }
    helpers::setConstValue(state.sem, state.currentNode, std::move(cv));
    return true;
  }

  if (op == "propagate_child_type_to_declaration") {
    if (!state.currentNode) {
      err = "propagate_child_type_to_declaration requires a current node.";
      return false;
    }
    const std::string typeField   = args.value("typeChildField", "");
    const std::string identsField = args.value("identifiersField", "");
    if (typeField.empty() || identsField.empty()) {
      err = "propagate_child_type_to_declaration requires typeChildField and identifiersField.";
      return false;
    }
    const auto* typeChild = child_field_node(*state.currentNode, typeField);
    const Type* type = resolved_type_for_node(typeChild, state.sem);
    if (!type) type = helpers::ensureBuiltinType(state.sem, "error");
    state.sem.resolvedType[state.currentNode] = type;
    const auto* idents = child_field_node(*state.currentNode, identsField);
    for (const auto* item : collect_sequence_items(idents)) {
      auto it = state.sem.resolvedSymbol.find(item);
      if (it == state.sem.resolvedSymbol.end() || !it->second) continue;
      auto* sym = const_cast<Symbol*>(it->second);
      sym->declaredType = type;
      state.sem.resolvedType[item] = type;
    }
    return true;
  }

  if (op == "set_type_and_category_from_symbol") {
    if (!state.currentNode) {
      err = "set_type_and_category_from_symbol requires a current node.";
      return false;
    }
    const Type* errorType = helpers::ensureBuiltinType(state.sem, "error");
    auto it = state.sem.resolvedSymbol.find(state.currentNode);
    if (it != state.sem.resolvedSymbol.end() && it->second) {
      const Symbol* sym = it->second;
      const Type* ty = sym->declaredType;
      if (sym->kind == SymbolKind::Function && ty
          && ty->kind == TypeKind::Function && !ty->params.empty())
        ty = ty->params.front(); // use return type, not the function type itself
      state.sem.resolvedType[state.currentNode] = ty ? ty : errorType;
      const bool mutableLvalue =
          sym->isMutable &&
          sym->kind != SymbolKind::Builtin &&
          sym->kind != SymbolKind::Procedure &&
          sym->kind != SymbolKind::Function;
      helpers::setValueCategory(state.sem, state.currentNode,
          mutableLvalue ? ValueCategory::LValue : ValueCategory::RValue);
    } else {
      state.sem.resolvedType[state.currentNode] = errorType;
      helpers::setValueCategory(state.sem, state.currentNode, ValueCategory::Invalid);
    }
    return true;
  }

  if (op == "propagate_const_value") {
    if (!state.currentNode) {
      err = "propagate_const_value requires a current node.";
      return false;
    }
    const std::string identFieldName = args.value("identField", "");
    const std::string valueFieldName = args.value("valueChildField", "");
    if (identFieldName.empty() || valueFieldName.empty()) {
      err = "propagate_const_value requires identField and valueChildField.";
      return false;
    }
    const auto* valueChild = child_field_node(*state.currentNode, valueFieldName);
    const auto* identChild = child_field_node(*state.currentNode, identFieldName);
    const Type* type = resolved_type_for_node(valueChild, state.sem);
    if (!type) type = helpers::ensureBuiltinType(state.sem, "error");
    state.sem.resolvedType[state.currentNode] = type;
    if (identChild) {
      auto symIt = state.sem.resolvedSymbol.find(identChild);
      if (symIt != state.sem.resolvedSymbol.end() && symIt->second) {
        auto* sym = const_cast<Symbol*>(symIt->second);
        sym->declaredType = type;
      }
      if (valueChild) {
        auto cvIt = state.sem.constValue.find(valueChild);
        if (cvIt != state.sem.constValue.end())
          state.sem.constValue[identChild] = cvIt->second;
      }
    }
    return true;
  }

  if (op == "build_routine_type") {
    if (!state.currentNode) {
      err = "build_routine_type requires a current node.";
      return false;
    }
    const std::string routineKind      = args.value("routineKind", "");
    const std::string paramsField      = args.value("parametersField", "");
    const std::string itemsField       = args.value("paramBlockItemsField", "");
    const std::string itemIdentsField  = args.value("paramItemIdentifiersField", "");
    const std::string identField       = args.value("identField", "");
    const std::string returnTypeField  = args.value("returnTypeField", "");
    if (routineKind.empty() || paramsField.empty() || itemsField.empty() || identField.empty()) {
      err = "build_routine_type: routineKind, parametersField, paramBlockItemsField, identField are required.";
      return false;
    }
    const TypeKind kind = (routineKind == "Function") ? TypeKind::Function : TypeKind::Procedure;
    std::vector<const Type*> paramTypes;
    if (kind == TypeKind::Function && !returnTypeField.empty()) {
      const auto* retChild = child_field_node(*state.currentNode, returnTypeField);
      const Type* retType = resolved_type_for_node(retChild, state.sem);
      if (!retType) retType = helpers::ensureBuiltinType(state.sem, "error");
      paramTypes.push_back(retType);
    }
    const auto* paramsBlock = child_field_node(*state.currentNode, paramsField);
    if (paramsBlock) {
      const auto* items = child_field_node(*paramsBlock, itemsField);
      for (const auto* item : collect_sequence_items(items)) {
        const Type* itemType = resolved_type_for_node(item, state.sem);
        if (!itemType) itemType = helpers::ensureBuiltinType(state.sem, "error");
        if (!itemIdentsField.empty()) {
          const auto* idents = child_field_node(*item, itemIdentsField);
          for (const auto* ident : collect_sequence_items(idents)) {
            (void)ident;
            paramTypes.push_back(itemType);
          }
        } else {
          paramTypes.push_back(itemType);
        }
      }
    }
    Type* routineType = helpers::ensureRoutineType(state.sem, kind, paramTypes);
    state.sem.resolvedType[state.currentNode] = routineType;
    const auto* identChild = child_field_node(*state.currentNode, identField);
    if (identChild) {
      auto symIt = state.sem.resolvedSymbol.find(identChild);
      if (symIt != state.sem.resolvedSymbol.end() && symIt->second) {
        auto* sym = const_cast<Symbol*>(symIt->second);
        sym->declaredType = routineType;
        state.sem.resolvedType[identChild] = routineType;
      }
    }
    return true;
  }

  if (op == "set_type_from_callee_return_type") {
    if (!state.currentNode) {
      err = "set_type_from_callee_return_type requires a current node.";
      return false;
    }
    const std::string calleeFieldName = args.value("calleeField", "");
    if (calleeFieldName.empty()) {
      err = "set_type_from_callee_return_type.calleeField must be a non-empty string.";
      return false;
    }
    const Type* type = helpers::ensureBuiltinType(state.sem, "error");
    const auto* callee = child_field_node(*state.currentNode, calleeFieldName);
    if (callee) {
      auto it = state.sem.resolvedSymbol.find(callee);
      if (it != state.sem.resolvedSymbol.end() && it->second) {
        const Type* decl = it->second->declaredType;
        if (decl && decl->kind == TypeKind::Function && !decl->params.empty())
          type = decl->params.front();
      }
    }
    state.sem.resolvedType[state.currentNode] = type;
    return true;
  }

  // ---- Parametric opcodes (I-4): builtin value identifiers ----

  if (op == "bind_builtin_identifier") {
    if (!state.currentNode) {
      err = "bind_builtin_identifier requires a current node.";
      return false;
    }
    const std::string tableName = args.value("table", "");
    if (tableName.empty()) {
      err = "bind_builtin_identifier.table must be a non-empty string.";
      return false;
    }
    if (!state.package.tables.contains(tableName)) return true;
    const auto& table = state.package.tables[tableName];
    if (!table.is_object()) return true;
    std::string identText;
    extract_identifier_like_text(*state.currentNode, identText);
    if (identText.empty() || !table.contains(identText)) return true;
    const std::string kindName = table[identText].get<std::string>();
    BuiltinKind bk = BuiltinKind::None;
    if (kindName == "InputLn") bk = BuiltinKind::InputLn;
    if (bk == BuiltinKind::None) return true;
    CallBinding binding;
    binding.builtin = bk;
    state.sem.resolvedCall[state.currentNode] = binding;
    return true;
  }

  if (op == "set_type_from_builtin_call_table") {
    if (!state.currentNode) {
      err = "set_type_from_builtin_call_table requires a current node.";
      return false;
    }
    const std::string tableName = args.value("table", "");
    if (tableName.empty()) {
      err = "set_type_from_builtin_call_table.table must be a non-empty string.";
      return false;
    }
    auto callIt = state.sem.resolvedCall.find(state.currentNode);
    if (callIt == state.sem.resolvedCall.end()) return true;
    std::string kindName;
    switch (callIt->second.builtin) {
      case BuiltinKind::InputLn: kindName = "InputLn"; break;
      default: break;
    }
    if (kindName.empty()) return true;
    if (!state.package.tables.contains(tableName)) return true;
    const auto& table = state.package.tables[tableName];
    if (!table.is_object() || !table.contains(kindName)) return true;
    const std::string typeName = table[kindName].get<std::string>();
    const std::string key = canonicalize_name(typeName, state.package.namePolicy.caseSensitive);
    helpers::setBuiltinType(state.sem, state.currentNode, key);
    return true;
  }

  // ---- Array type opcodes (E-2b) ----

  if (op == "resolve_array_type_spec") {
    if (!state.currentNode) {
      err = "resolve_array_type_spec requires a current node.";
      return false;
    }
    const std::string lowField  = args.value("lowField",  "");
    const std::string highField = args.value("highField", "");
    const std::string elemField = args.value("elementTypeField", "");
    if (lowField.empty() || highField.empty() || elemField.empty()) {
      err = "resolve_array_type_spec requires lowField, highField, elementTypeField.";
      return false;
    }
    const Type* errorType = helpers::ensureBuiltinType(state.sem, "error");

    double lowD = 0.0;
    const auto* lowNode = child_field_node(*state.currentNode, lowField);
    if (lowNode) extract_double_operand_from_field(*lowNode, "value", lowD);

    double highD = 0.0;
    const auto* highNode = child_field_node(*state.currentNode, highField);
    if (highNode) extract_double_operand_from_field(*highNode, "value", highD);

    const auto* elemNode = child_field_node(*state.currentNode, elemField);
    const Type* elemType = errorType;
    if (elemNode) {
      auto it = state.sem.resolvedType.find(elemNode);
      if (it != state.sem.resolvedType.end() && it->second) elemType = it->second;
    }

    auto* arrType = helpers::createArrayType(state.sem, elemType,
        static_cast<long long>(lowD), static_cast<long long>(highD));
    state.sem.resolvedType[state.currentNode] = arrType;
    return true;
  }

  if (op == "resolve_array_access_type") {
    if (!state.currentNode) {
      err = "resolve_array_access_type requires a current node.";
      return false;
    }
    const std::string varField  = args.value("arrayVarField", "");
    const std::string roleField = args.value("roleField", "role");
    if (varField.empty()) {
      err = "resolve_array_access_type.arrayVarField must be a non-empty string.";
      return false;
    }
    const Type* errorType = helpers::ensureBuiltinType(state.sem, "error");

    const auto* varNode = child_field_node(*state.currentNode, varField);
    const Type* elemType = errorType;
    if (varNode) {
      auto symIt = state.sem.resolvedSymbol.find(varNode);
      const Type* arrType = nullptr;
      if (symIt != state.sem.resolvedSymbol.end() && symIt->second)
        arrType = symIt->second->declaredType;
      const Type* elem = helpers::getArrayElementType(arrType);
      if (elem) elemType = elem;
    }
    state.sem.resolvedType[state.currentNode] = elemType;

    std::string role;
    state.currentNode->getFieldStr(roleField, role);
    helpers::setValueCategory(state.sem, state.currentNode,
        (role == "array_assignment_lhs") ? ValueCategory::LValue : ValueCategory::RValue);
    return true;
  }

  err = "Unsupported semantic opcode: " + op;
  return false;
}

bool execute_rule(const SemanticRule& rule, ExecState& state, bool& breakRules, std::string& err) {
  const Json& match = rule.match;
  if (!eval_match(match, state, err)) return err.empty();

  if (rule.steps.empty()) {
    err = "Rule has no steps array.";
    return false;
  }
  for (const auto& step : rule.steps) {
    if (!exec_instruction(step, state, err)) return false;
  }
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

bool execute_rules_for_node(const SemanticPass& pass,
                            ExecState& state,
                            std::string& err) {
  if (pass.rules.empty()) {
    err = "Pass has no rules array.";
    return false;
  }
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
               std::string& err) {
  const std::string order = pass.traversal.order.empty() ? "preorder" : pass.traversal.order;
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

void prepareSemanticContextForPackage(const SemanticPackage& package,
                                      Context& sem) {
  sem.languageKey = package.language;
  for (const auto& entry : package.builtinTypes) {
    (void)helpers::ensureBuiltinType(sem, entry);
  }
}

bool executeSemanticPassOrder(const SemanticPackage& package,
                              const ::bucle::ast::BaseASTNode& root,
                              Context& sem,
                              const std::vector<const SemanticPass*>& executionOrder,
                              std::string& err) {
  if (executionOrder.empty()) {
    err = "Semantic interpreter received no execution order.";
    return false;
  }

  for (const SemanticPass* pass : executionOrder) {
    if (!pass) {
      err = "Invalid semantic pass entry.";
      return false;
    }
    if (!walk_pass(*pass, root, sem, package, nullptr, err)) return false;
  }

  return true;
}

bool interpretSemanticPackage(const SemanticPackage& package,
                              const ::bucle::ast::BaseASTNode& root,
                              Context& sem,
                              const std::vector<const SemanticPass*>& executionOrder,
                              std::string& err) {
  sem = {};
  prepareSemanticContextForPackage(package, sem);
  return executeSemanticPassOrder(package, root, sem, executionOrder, err);
}

} // namespace bucle::sem
