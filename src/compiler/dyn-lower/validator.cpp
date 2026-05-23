// =============================================
// File: src/compiler/dyn-lower/validator.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/dyn-lower/validator.hpp>

#include <unordered_set>

namespace bucle::lower {
namespace {

// Current canonical lowering opcode sets (updated for T-1 shared impl architecture).
// Any opcode not in these sets is rejected by validateLoweringPackage.
// Keep in sync with: lower_ops.hpp/cpp (impl functions) and
//                    emit_lower_package.cpp (emit_lower_step_body).

static const std::unordered_set<std::string> kExprOpcodes = {
  "emit_const_cstr",
  "emit_const_i1",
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
  "emit_raw_cstr",
  // f64-typed opcodes (no sem required)
  "emit_f64_const",
  "emit_f64_unary",
  "emit_f64_binary",
  "load_f64_var",
  // BUBAS array opcodes (no sem type system required)
  "lower_bubas_array_access",
  // BUBAS string opcodes (BIR-6)
  "lower_bubas_string_literal",
  "lower_bubas_identifier",
  "lower_bubas_binary_op",
  "lower_bubas_string_unary_fn",
  "lower_bubas_string_arg_numeric_fn",
  // BUBAS user-defined function call (BIR-7)
  "lower_bubas_fn_call",
  // BUBAS math functions and RND (BIR-8)
  "lower_bubas_numeric_unary_fn",
  "lower_bubas_rnd"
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
  "lower_loop_ctrl",
  "lower_case",
  "emit_goto",
  "lower_label_entry",
  "lower_program",
  "lower_unit",
  "lower_routine_decl",
  "lower_new_stmt",
  "lower_dispose_stmt",
  // FOR / NEXT opcodes
  "lower_sm_for",
  "lower_sm_next",
  // GOTO-style state-machine opcodes
  "lower_sm_program",
  "lower_sm_goto",
  "lower_sm_gosub",
  "lower_sm_return",
  // f64-typed / BASIC opcodes (no sem required)
  "lower_basic_if",
  "lower_f64_assign",
  "lower_basic_stop",
  "lower_basic_print",
  "lower_basic_program",
  // BUBAS array opcodes
  "lower_bubas_dim",
  // BUBAS string assignment opcode (BIR-6)
  "lower_bubas_assign",
  // BUBAS user-defined function declaration (BIR-7)
  "lower_bubas_def_fn",
  // BUBAS INPUT statement (BIR-8)
  "lower_bubas_input"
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
