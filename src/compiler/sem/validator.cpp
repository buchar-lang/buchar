// =============================================
// File: src\sem\validator.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/sem/validator.hpp>

#include <unordered_map>
#include <unordered_set>

namespace bucle::sem {
namespace {

using Json = nlohmann::json;

const SemanticPass* find_pass(const SemanticPackage& package, const std::string& name) {
  for (const auto& pass : package.passes) {
    if (pass.name == name) return &pass;
  }
  return nullptr;
}

bool has_builtin_type(const SemanticPackage& package, const std::string& name) {
  for (const auto& builtin : package.builtinTypes) {
    if (builtin == name) return true;
  }
  return false;
}

bool has_table(const SemanticPackage& package, const std::string& name) {
  return package.tables.is_object() && package.tables.contains(name);
}

bool validate_operand_object(const Json& value,
                             const std::string& where,
                             std::string* err) {
  if (!value.is_object()) {
    if (err) *err = where + " must be an operand object.";
    return false;
  }
  if (!value.contains("kind") || !value["kind"].is_string()) {
    if (err) *err = where + " must contain string field 'kind'.";
    return false;
  }
  return true;
}

bool validate_predicate(const SemanticInstruction& pred,
                        std::string* err) {
  static const std::unordered_set<std::string> kPredicates = {
    "match_node_type",
    "match_identifier_role",
    "if_bound",
    "if_unbound"
  };
  if (kPredicates.find(pred.op) == kPredicates.end()) {
    if (err) *err = "Unsupported predicate opcode: " + pred.op;
    return false;
  }
  return true;
}

bool validate_match(const Json& match,
                    std::string* err) {
  bool hasClause = false;
  for (const auto* key : {"all", "any", "none"}) {
    if (!match.contains(key)) continue;
    hasClause = true;
    if (!match[key].is_array()) {
      if (err) *err = std::string("Rule match clause '") + key + "' must be an array.";
      return false;
    }
    for (const auto& predJson : match[key]) {
      if (!predJson.is_object()) {
        if (err) *err = "Rule predicate must be an object.";
        return false;
      }
      SemanticInstruction pred;
      pred.op = predJson.value("op", "");
      pred.args = predJson.value("args", Json::object());
      if (!validate_predicate(pred, err)) return false;
    }
  }
  if (!hasClause) {
    if (err) *err = "Rule match must contain at least one of: all, any, none.";
    return false;
  }
  return true;
}

bool validate_instruction(const SemanticPackage& package,
                          const SemanticInstruction& step,
                          std::string* err) {
  static const std::unordered_set<std::string> kActions = {
    "create_scope",
    "set_owning_scope",
    "create_child_block_scope",
    "declare_symbol",
    "declare_symbols_from_sequence",
    "bind_identifier",
    "bind_builtin",
    "invoke_hook",
    "set_type",
    "set_type_from_symbol",
    "set_value_category",
    "set_const_literal",
    "apply_unary_operator_typing",
    "apply_binary_operator_typing",
    // Parametric opcodes (Path A / F-2)
    "set_type_from_scalar_field",
    "infer_number_type_and_const",
    "propagate_child_type_to_declaration",
    "set_type_and_category_from_symbol",
    "propagate_const_value",
    "build_routine_type",
    "set_type_from_callee_return_type",
    // Parametric opcodes (I-4): builtin value identifiers
    "bind_builtin_identifier",
    "set_type_from_builtin_call_table",
    // Array type opcodes (E-2b)
    "resolve_array_type_spec",
    "resolve_array_access_type",
    // Parameter mode opcodes (P-2 / P-5)
    "validate_call_arguments",
    "validate_assignment_lhs",
    "validate_assignment_types",
    "validate_callee_is_procedure",
    "declare_type_alias",
    "resolve_type_alias",
    "declare_enum_values",
    "resolve_enum_type_spec",
    "resolve_subrange_type_spec",
    "resolve_record_type_spec",
    "resolve_field_access_type",
    "resolve_pointer_type_spec",
    "resolve_deref_type",
    "resolve_address_of_type",
    "resolve_nil_literal_type",
    "resolve_new_stmt",
    "resolve_dispose_stmt",
    // Set type opcodes (E7-2)
    "resolve_set_type_spec",
    "resolve_set_literal_type",
    "resolve_set_element_range_type",
    // Language-specific hook dispatch
    "hook_call"
  };

  if (kActions.find(step.op) == kActions.end()) {
    if (err) *err = "Unsupported semantic opcode: " + step.op;
    return false;
  }
  if (!step.args.is_object()) {
    if (err) *err = "Instruction args must be a JSON object.";
    return false;
  }

  if (step.op == "bind_builtin") {
    const Json& table = step.args.value("builtinTable", Json::object());
    if (!validate_operand_object(table, "bind_builtin.builtinTable", err)) return false;
    const std::string tableName = table.value("name", "");
    if (!has_table(package, tableName)) {
      if (err) *err = "Missing semantic table: " + tableName;
      return false;
    }
  } else if (step.op == "apply_unary_operator_typing" ||
             step.op == "apply_binary_operator_typing") {
    const Json& table = step.args.value("table", Json::object());
    if (!validate_operand_object(table, step.op + ".table", err)) return false;
    const std::string tableName = table.value("name", "");
    if (!has_table(package, tableName)) {
      if (err) *err = "Missing semantic table: " + tableName;
      return false;
    }
  } else if (step.op == "set_type") {
    const Json& value = step.args.value("value", Json::object());
    if (!validate_operand_object(value, "set_type.value", err)) return false;
    if (value.value("kind", "") != "builtinType") {
      if (err) *err = "set_type.value must be a builtinType operand.";
      return false;
    }
    const std::string typeName = value.value("name", "");
    if (!has_builtin_type(package, typeName)) {
      if (err) *err = "Unknown builtin semantic type: " + typeName;
      return false;
    }
  } else if (step.op == "invoke_hook") {
    const Json& hook = step.args.value("hook", Json::object());
    if (!validate_operand_object(hook, "invoke_hook.hook", err)) return false;
    if (hook.value("kind", "") != "literal" ||
        !hook.contains("value") || !hook["value"].is_string()) {
      if (err) *err = "invoke_hook.hook must be a literal string operand.";
      return false;
    }
    const std::string hookName = hook["value"].get<std::string>();
    if (!package.hooks.is_object() || !package.hooks.contains(hookName)) {
      if (err) *err = "Semantic package does not declare hook: " + hookName;
      return false;
    }
  }

  return true;
}

bool validate_rule(const SemanticPackage& package,
                   const SemanticRule& rule,
                   std::string* err) {
  if (!validate_match(rule.match, err)) return false;
  if (rule.steps.empty()) {
    if (err) *err = "Semantic rule must contain at least one step.";
    return false;
  }
  if (rule.control != "continue" && rule.control != "break_node_rules") {
    if (err) *err = "Unsupported rule control: " + rule.control;
    return false;
  }
  for (const auto& step : rule.steps) {
    if (!validate_instruction(package, step, err)) return false;
  }
  return true;
}

bool validate_deferred_child_fields(
    const SemanticTraversal& traversal,
    const std::vector<SemanticDeferredChildFields>& entries,
    const std::string& key,
    std::string* err) {
  if (!entries.empty() && traversal.order != "postorder") {
    if (err) *err = key + " is only valid for postorder traversal.";
    return false;
  }
  for (const auto& entry : entries) {
    if (entry.nodeType.empty()) {
      if (err) *err = "Deferred child entry must define nodeType.";
      return false;
    }
    if (entry.fields.empty()) {
      if (err) *err =
          "Deferred child entry must define at least one child field.";
      return false;
    }
    for (const auto& field : entry.fields) {
      if (field.empty()) {
        if (err) *err = "Deferred child field name must not be empty.";
        return false;
      }
    }
  }
  return true;
}

} // namespace

bool validateSemanticPackage(const SemanticPackage& package,
                             std::string* err) {
  // An empty passes array is valid: the language has no dynamic semantic analysis.
  if (err) err->clear();

  std::unordered_map<std::string, std::size_t> passOrder;
  for (std::size_t i = 0; i < package.passes.size(); ++i) {
    const auto& pass = package.passes[i];
    if (pass.name.empty()) {
      if (err) *err = "Semantic pass name must not be empty.";
      return false;
    }
    if (!passOrder.emplace(pass.name, i).second) {
      if (err) *err = "Duplicate semantic pass name: " + pass.name;
      return false;
    }
    if (pass.traversal.strategy != "walk") {
      if (err) *err = "Unsupported semantic traversal strategy: " + pass.traversal.strategy;
      return false;
    }
    if (pass.traversal.order != "preorder" && pass.traversal.order != "postorder") {
      if (err) *err = "Unsupported semantic traversal order: " + pass.traversal.order;
      return false;
    }
    if (pass.traversal.roots.empty()) {
      if (err) *err = "Semantic pass must define at least one traversal root.";
      return false;
    }
    for (const auto& root : pass.traversal.roots) {
      if (root.kind != "root") {
        if (err) *err = "Unsupported semantic traversal root kind: " + root.kind;
        return false;
      }
    }
    if (!validate_deferred_child_fields(
            pass.traversal, pass.traversal.deferChildFieldsUntilAfterProcess,
            "deferChildFieldsUntilAfterProcess", err))
      return false;
    if (!validate_deferred_child_fields(
            pass.traversal, pass.traversal.deferChildFieldsUntilAfterWalk,
            "deferChildFieldsUntilAfterWalk", err))
      return false;
    for (const auto& walkEntry : pass.traversal.deferChildFieldsUntilAfterWalk) {
      for (const auto& processEntry : pass.traversal.deferChildFieldsUntilAfterProcess) {
        if (walkEntry.nodeType != processEntry.nodeType) continue;
        if (err) *err = "Node type " + walkEntry.nodeType
            + " appears in both deferChildFieldsUntilAfterProcess and "
              "deferChildFieldsUntilAfterWalk.";
        return false;
      }
    }
  }

  for (std::size_t i = 0; i < package.passes.size(); ++i) {
    const auto& pass = package.passes[i];
    for (const auto& dep : pass.requires) {
      auto it = passOrder.find(dep);
      if (it == passOrder.end()) {
        if (err) *err = "Semantic pass dependency not found: " + dep;
        return false;
      }
      if (it->second >= i) {
        if (err) *err = "Semantic pass dependency must appear earlier: " + dep;
        return false;
      }
    }
    for (const auto& rule : pass.rules) {
      if (!validate_rule(package, rule, err)) return false;
    }
  }

  if (err) err->clear();
  return true;
}

bool validateSemanticSelection(const SemanticPackage& package,
                               const std::vector<std::string>& selectedPasses,
                               std::string* err) {
  if (selectedPasses.empty()) {
    if (err) err->clear();
    return true;
  }

  std::unordered_set<std::string> alreadySelected;
  for (const auto& name : selectedPasses) {
    if (name.empty()) continue;
    const SemanticPass* pass = find_pass(package, name);
    if (!pass) {
      if (err) *err = "Selected semantic pass not found in package: " + name;
      return false;
    }
    for (const auto& dep : pass->requires) {
      if (alreadySelected.find(dep) == alreadySelected.end()) {
        if (err) *err = "Selected semantic pass dependency not satisfied: " + dep;
        return false;
      }
    }
    alreadySelected.insert(name);
  }

  if (err) err->clear();
  return true;
}

bool resolveSemanticExecutionOrder(const SemanticPackage& package,
                                   const std::vector<std::string>& selectedPasses,
                                   std::vector<const SemanticPass*>& executionOrder,
                                   std::string* err) {
  executionOrder.clear();

  if (!validateSemanticSelection(package, selectedPasses, err)) {
    return false;
  }

  if (selectedPasses.empty()) {
    for (const auto& pass : package.passes) {
      executionOrder.push_back(&pass);
    }
    if (err) err->clear();
    return true;
  }

  bool anyExplicitPass = false;
  for (const auto& name : selectedPasses) {
    if (name.empty()) continue;
    anyExplicitPass = true;
    const SemanticPass* pass = find_pass(package, name);
    if (!pass) {
      if (err) *err = "Selected semantic pass not found in package: " + name;
      executionOrder.clear();
      return false;
    }
    executionOrder.push_back(pass);
  }

  if (!anyExplicitPass) {
    for (const auto& pass : package.passes) {
      executionOrder.push_back(&pass);
    }
  }

  if (err) err->clear();
  return true;
}

} // namespace bucle::sem
