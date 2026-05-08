// =============================================
// File: src/compiler/dyn-lower/validator.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/dyn-lower/validator.hpp>

#include <unordered_set>

namespace bucle::lower {
namespace {

static const std::unordered_set<std::string> kExprOpcodes = {
  // Original vocabulary
  "emit_const_i64", "emit_const_f64", "emit_const_i1", "emit_const_cstr",
  "emit_alloca", "emit_load", "emit_store",
  "emit_add_i64", "emit_sub_i64", "emit_mul_i64", "emit_sdiv_i64", "emit_srem_i64",
  "emit_and_i64", "emit_or_i64", "emit_xor_i64", "emit_shl_i64", "emit_lshr_i64",
  "emit_not_i64",
  "emit_add_f64", "emit_sub_f64", "emit_mul_f64", "emit_fdiv_f64",
  "emit_icmp", "emit_fcmp",
  "emit_call",
  "invoke_hook",
  // F-3 parametric expr opcodes
  "emit_number_const",
  "load_symbol_value",
  "emit_unary_op",
  "emit_binary_op",
  // E-3 array opcodes
  "lower_array_access"
};

static const std::unordered_set<std::string> kStmtOpcodes = {
  // Original vocabulary
  "lower_expr", "lower_stmt", "ensure_slot",
  "invoke_hook",
  // F-3 parametric stmt opcodes
  "lower_assign",
  "lower_sequence_stmts",
  "lower_call_stmt",
  "alloca_decl_idents",
  "lower_if",
  "lower_while",
  "lower_repeat",
  "lower_for",
  "lower_loop_ctrl",
  "lower_case",
  "emit_goto",
  "lower_label_entry",
  "lower_program",
  "lower_routine_decl"
};

bool validate_instruction(const LoweringPackage& package,
                          const LoweringInstruction& step,
                          const std::string& mode,
                          std::string* err) {
  const auto& opcodes = (mode == "expr") ? kExprOpcodes : kStmtOpcodes;
  if (opcodes.find(step.op) == opcodes.end()) {
    if (err) *err = "Unsupported lowering opcode '" + step.op + "' for mode '" + mode + "'.";
    return false;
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

} // namespace bucle::lower
