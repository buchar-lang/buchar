// =============================================
// File: src/compiler/dyn-lower/validator.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/dyn-lower/validator.hpp>

#include <mutex>
#include <unordered_map>
#include <unordered_set>

namespace bucle::lower {
namespace {

// Core opcode allowlists — language-agnostic ops only.
// Language-specific ops are registered via registerLanguageOpcodes.
// Keep in sync with: lower_ops.hpp/cpp (impl functions) and
//                    emit_lower_package.cpp (emit_lower_step_body).

static const std::unordered_set<std::string> kExprOpcodes = {
  "emit_const_cstr",
  "emit_const_i1",
  "emit_const_char",
  "emit_number_const",
  "load_symbol_value",
  "emit_unary_op",
  "emit_binary_op",
  "emit_call",
  "lower_array_access",
  "lower_field_access",
  "lower_deref",
  "lower_address_of",
  "lower_nil",
  "lower_set_literal",
  // BUCLE/VARIANT-1: Tier B, the type-error runtime named by the language.
  "lower_tagged_union_is",
  "lower_tagged_union_as",
};

static const std::unordered_set<std::string> kStmtOpcodes = {
  "lower_assign",
  "lower_sequence_stmts",
  "lower_call_stmt",
  "alloca_decl_idents",
  "lower_if",
  "lower_while",
  "lower_repeat",
  "lower_for",
  "lower_for_range",
  "lower_loop_ctrl",
  "lower_case",
  "emit_goto",
  "lower_label_entry",
  "lower_program",
  "lower_unit",
  "lower_routine_decl",
  "lower_new_stmt",
  "lower_dispose_stmt",
};

// Language-specific opcode registry — keyed by LoweringPackage::language.
struct LangOpcodeSet {
  std::unordered_set<std::string> exprOpcodes;
  std::unordered_set<std::string> stmtOpcodes;
};

using LangOpcodeMap = std::unordered_map<std::string, LangOpcodeSet>;

LangOpcodeMap& getLangOpcodeMap() {
  static LangOpcodeMap* m = new LangOpcodeMap();
  return *m;
}

std::mutex& getLangOpcodeMutex() {
  static std::mutex* mu = new std::mutex();
  return *mu;
}

bool package_declares_tier_c_opcode(const LoweringPackage& package,
                                    const std::string& op,
                                    const std::string& mode) {
  if (!package.raw.contains("tierCOpcodes")
      || !package.raw.at("tierCOpcodes").is_array())
    return false;

  for (const auto& declared : package.raw.at("tierCOpcodes")) {
    if (!declared.is_object()) continue;
    if (declared.value("name", "") == op
        && declared.value("kind", "expr") == mode)
      return true;
  }
  return false;
}

bool validate_instruction(const LoweringPackage& package,
                          const LoweringInstruction& step,
                          const std::string& mode,
                          std::string* err) {
  const auto& coreOpcodes = (mode == "expr") ? kExprOpcodes : kStmtOpcodes;
  if (coreOpcodes.find(step.op) == coreOpcodes.end()) {
    bool found = false;
    {
      std::lock_guard<std::mutex> lock(getLangOpcodeMutex());
      auto it = getLangOpcodeMap().find(package.language);
      if (it != getLangOpcodeMap().end()) {
        const auto& langSet = (mode == "expr") ? it->second.exprOpcodes
                                               : it->second.stmtOpcodes;
        found = langSet.count(step.op) > 0;
      }
    }
    if (!found && !package_declares_tier_c_opcode(package, step.op, mode)) {
      if (err) *err = "Unsupported lowering opcode '" + step.op + "' for mode '" + mode + "'.";
      return false;
    }
  }
  if (step.op == "invoke_hook") {
    if (!step.args.is_object() || !step.args.contains("hook")) {
      if (err) *err = "invoke_hook requires args.hook.";
      return false;
    }
    const auto& hookVal = step.args["hook"];
    std::string hookName;
    if (hookVal.is_string()) {
      hookName = hookVal.get<std::string>();
    } else if (hookVal.is_object() && hookVal.value("kind","") == "literal") {
      hookName = hookVal.value("value", "");
    }
    if (hookName.empty()) {
      if (err) *err = "invoke_hook.hook must be a non-empty string.";
      return false;
    }
    if (!package.hooksDecl.contains(hookName)) {
      if (err) *err = "Lowering package does not declare hook: " + hookName;
      return false;
    }
  }
  return true;
}

bool validate_node_hook(const LoweringPackage& package,
                        const std::string& name,
                        const LoweringNodeHook& hook,
                        std::string* err) {
  if (hook.mode != "expr" && hook.mode != "stmt") {
    if (err) *err = "nodeHook '" + name + "': mode must be 'expr' or 'stmt'.";
    return false;
  }
  if (hook.steps.empty() && hook.hook.empty()) {
    if (err) *err = "nodeHook '" + name + "': must have steps or hook.";
    return false;
  }
  for (const auto& step : hook.steps) {
    if (!validate_instruction(package, step, hook.mode, err)) return false;
  }
  if (!hook.hook.empty() && !package.hooksDecl.contains(hook.hook)) {
    if (err) *err = "nodeHook '" + name + "': unknown hook '" + hook.hook + "'.";
    return false;
  }
  return true;
}

} // namespace

bool validateLoweringPackage(const LoweringPackage& package, std::string* err) {
  if (package.nodeHooks.empty()) {
    if (err) *err = "Lowering package has no nodeHooks.";
    return false;
  }
  for (const auto& [name, hook] : package.nodeHooks) {
    if (!validate_node_hook(package, name, hook, err)) return false;
  }
  if (err) err->clear();
  return true;
}

void registerLanguageOpcodes(const std::string& lang,
                             std::unordered_set<std::string> exprOpcodes,
                             std::unordered_set<std::string> stmtOpcodes) {
  std::lock_guard<std::mutex> lock(getLangOpcodeMutex());
  auto& entry = getLangOpcodeMap()[lang];
  entry.exprOpcodes = std::move(exprOpcodes);
  entry.stmtOpcodes = std::move(stmtOpcodes);
}

} // namespace bucle::lower
