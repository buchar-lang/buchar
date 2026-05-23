// =============================================
// File: src/compiler/dyn-lower/interpreter.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering
//
// Generic lowering interpreter: drives AST -> BIR lowering via the
// LoweringPackage's nodeHooks and shared parametric opcode handlers.
// No language-specific code.  Language frontends instantiate
// LoweringInterpreter and register it via registerDynamicLowerer.

#include <bucle/compiler/dyn-lower/interpreter.hpp>
#include <bucle/compiler/lowering/ops/lower_ops.hpp>

#include <bucle/compiler/frontend/ast/ast_node_factory.hpp>
#include <bucle/compiler/bir/instruction.hpp>
#include <bucle/compiler/bir/module.hpp>
#include <bucle/compiler/sem/builtin.hpp>
#include <bucle/compiler/sem/context.hpp>
#include <bucle/compiler/sem/names.hpp>
#include <bucle/compiler/sem/symbol.hpp>
#include <bucle/compiler/sem/type.hpp>

#include <string>
#include <unordered_set>
#include <vector>

using namespace bucle::bir;

namespace bucle::lower {
namespace {

// ---- Dispatch-level helpers (not shared with the hardcoded path) ----

static void collect_post_order_impl(
    const ::bucle::ast::BaseASTNode* node,
    std::vector<const ::bucle::ast::BaseASTNode*>& result,
    std::unordered_set<const ::bucle::ast::BaseASTNode*>& seen) {
  if (!node || !seen.insert(node).second) return;
  for (const auto& fd : node->getFieldDescriptors()) {
    ::bucle::ast::FieldRole role = fd.role;
    if (role == ::bucle::ast::FieldRole::Auto && fd.getterAny)
      role = ::bucle::ast::FieldRole::Child;
    if (role != ::bucle::ast::FieldRole::Child || !fd.getterAny) continue;
    void* raw = nullptr;
    if (!fd.getterAny(const_cast<::bucle::ast::BaseASTNode*>(node), raw) || !raw) continue;
    collect_post_order_impl(static_cast<const ::bucle::ast::BaseASTNode*>(raw), result, seen);
  }
  result.push_back(node);
}

static std::vector<const ::bucle::ast::BaseASTNode*>
collect_post_order(const ::bucle::ast::BaseASTNode& root) {
  std::vector<const ::bucle::ast::BaseASTNode*> result;
  std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
  collect_post_order_impl(&root, result, seen);
  return result;
}

static bool block_has_terminator(const BasicBlock* BB) {
  if (!BB || BB->insts.empty()) return false;
  const auto op = BB->insts.back().op;
  return op == Op::Ret || op == Op::Br || op == Op::CondBr;
}

static bool node_type_matches(const ::bucle::ast::BaseASTNode& node, const std::string& key) {
  std::string actual;
  if (!::bucle::ast::ASTNodeFactory::tryGetTypeNameById(node.nodeTypeId(), actual))
    return false;
  if (actual == key) return true;
  const std::string suffix = "::" + key;
  if (actual.size() > suffix.size())
    return actual.compare(actual.size() - suffix.size(), suffix.size(), suffix) == 0;
  return false;
}

// ---- JSON operand resolution helpers (interpreter-specific) ----

static bool resolve_string_operand(const ::bucle::ast::BaseASTNode& node,
                                   const nlohmann::json& operand,
                                   std::string& out, std::string& err) {
  if (!operand.is_object()) { err = "operand must be object"; return false; }
  const std::string kind = operand.value("kind", "");
  if (kind == "scalar_field") {
    const std::string field = operand.value("name", "");
    if (!node.getFieldStr(field, out)) { err = "could not read scalar field: " + field; return false; }
    return true;
  }
  if (kind == "literal") {
    if (!operand["value"].is_string()) { err = "literal value must be string"; return false; }
    out = operand["value"].get<std::string>();
    return true;
  }
  err = "unsupported string operand kind: " + kind;
  return false;
}

static bool resolve_bool_operand(const ::bucle::ast::BaseASTNode& node,
                                 const nlohmann::json& operand,
                                 bool& out, std::string& err) {
  if (!operand.is_object()) { err = "operand must be object"; return false; }
  const std::string kind = operand.value("kind", "");
  if (kind == "scalar_field") {
    const std::string field = operand.value("name", "");
    std::string text;
    if (!node.getFieldStr(field, text)) { err = "could not read scalar field: " + field; return false; }
    out = (text == "true" || text == "1");
    return true;
  }
  if (kind == "literal") {
    if (!operand["value"].is_boolean()) { err = "literal value must be bool"; return false; }
    out = operand["value"].get<bool>();
    return true;
  }
  err = "unsupported bool operand kind: " + kind;
  return false;
}

// Converts a BuiltinKind name string (as it appears in the JSON contract)
// to the corresponding enum value.  Unknown names return None.
static ::bucle::sem::BuiltinKind parse_builtin_kind(const std::string& name) {
  if (name == "InputLn") return ::bucle::sem::BuiltinKind::InputLn;
  return ::bucle::sem::BuiltinKind::None;
}

} // namespace

// ============================================================
// LoweringInterpreter implementation
// ============================================================

LoweringInterpreter::LoweringInterpreter(LoweringContext& C, const LoweringPackage& pkg)
    : C_(C), pkg_(pkg) {
  C_.lowerExprCallback = [this](const ::bucle::ast::BaseASTNode* n) { lowerExprTree(n); };
  C_.lowerStmtCallback = [this](const ::bucle::ast::BaseASTNode* n) { lowerStatement(n); };
}

LoweringInterpreter::~LoweringInterpreter() {
  C_.lowerExprCallback = nullptr;
  C_.lowerStmtCallback = nullptr;
}

bool LoweringInterpreter::lower(const ::bucle::ast::BaseASTNode& root, std::string& err) {
  err_.clear();
  lowerStatement(&root);
  if (!err_.empty()) { err = err_; return false; }
  return true;
}

void LoweringInterpreter::lowerExprTree(const ::bucle::ast::BaseASTNode* root) {
  if (!root) return;
  auto nodes = collect_post_order(*root);
  for (const auto* n : nodes) {
    dispatchExpr(*n);
    if (!err_.empty()) return;
  }
}

void LoweringInterpreter::lowerStatement(const ::bucle::ast::BaseASTNode* stmt) {
  if (!stmt) return;
  if (block_has_terminator(C_.B.BB)) {
    if (!node_type_matches(*stmt, "LabelEntryPointASTNode")) return;
  }
  dispatchStmt(*stmt);
}

void LoweringInterpreter::dispatchExpr(const ::bucle::ast::BaseASTNode& node) {
  const LoweringNodeHook* hook = findHook(node);
  if (!hook || hook->mode != "expr") return;
  execHook(*hook, node);
}

void LoweringInterpreter::dispatchStmt(const ::bucle::ast::BaseASTNode& node) {
  const LoweringNodeHook* hook = findHook(node);
  if (!hook) return;
  execHook(*hook, node);
}

const LoweringNodeHook* LoweringInterpreter::findHook(const ::bucle::ast::BaseASTNode& node) const {
  std::string typeName;
  if (!::bucle::ast::ASTNodeFactory::tryGetTypeNameById(node.nodeTypeId(), typeName))
    return nullptr;
  auto it = pkg_.nodeHooks.find(typeName);
  if (it != pkg_.nodeHooks.end()) return &it->second;
  const auto pos = typeName.rfind("::");
  if (pos != std::string::npos) {
    it = pkg_.nodeHooks.find(typeName.substr(pos + 2));
    if (it != pkg_.nodeHooks.end()) return &it->second;
  }
  return nullptr;
}

void LoweringInterpreter::execHook(const LoweringNodeHook& hook, const ::bucle::ast::BaseASTNode& node) {
  if (!err_.empty()) return;
  for (const auto& step : hook.steps) {
    if (!execStep(step, node)) return;
  }
  if (!hook.hook.empty())
    err_ = "Lowering escape hook not available in shared interpreter: " + hook.hook;
}

bool LoweringInterpreter::execStep(const LoweringInstruction& step,
                                   const ::bucle::ast::BaseASTNode& node) {
  const auto& op   = step.op;
  const auto& args = step.args;

  // Each case extracts opcode-specific field names / literal values from the
  // JSON args at runtime, then delegates to the shared impl_* function that
  // both this interpreter and the compiled-in GeneratedLowerer call.

  namespace ops = ::bucle::lower::ops;

  if (op == "emit_const_cstr") {
    const auto& val_op = args.value("value", nlohmann::json::object());
    const std::string kind = val_op.value("kind", "");
    std::string text;
    if (kind == "scalar_field") {
      if (!resolve_string_operand(node, val_op, text, err_)) return false;
      ops::impl_emit_const_cstr(C_, node, val_op.value("name", ""), "");
    } else if (kind == "literal") {
      ops::impl_emit_const_cstr(C_, node, "", val_op.value("value", ""));
    }
    return true;
  }

  if (op == "emit_const_i1") {
    const auto& val_op = args.value("value", nlohmann::json::object());
    const std::string kind = val_op.value("kind", "");
    if (kind == "scalar_field")
      ops::impl_emit_const_i1(C_, node, val_op.value("name", ""), false);
    else if (kind == "literal")
      ops::impl_emit_const_i1(C_, node, "", val_op.value("value", false));
    return true;
  }

  if (op == "emit_number_const") {
    ops::impl_emit_number_const(C_, node, args.value("valueField", "value"));
    return true;
  }

  if (op == "load_symbol_value") {
    std::vector<std::pair<::bucle::sem::BuiltinKind, std::string>> inputFns;
    if (args.contains("inputFns"))
      for (const auto& [kn, fn] : args["inputFns"].items()) {
        const auto kind = parse_builtin_kind(kn);
        if (kind != ::bucle::sem::BuiltinKind::None)
          inputFns.push_back({kind, fn.get<std::string>()});
      }
    ops::impl_load_symbol_value(C_, node,
      args.value("roleField", "role"),
      args.value("addrRole",  "variable_assignment_lhs"),
      inputFns);
    return true;
  }

  if (op == "emit_unary_op") {
    ops::impl_emit_unary_op(C_, node,
      args.value("operField",    "oper"),
      args.value("operandField", "OPERAND"));
    return true;
  }

  if (op == "emit_binary_op") {
    ops::impl_emit_binary_op(C_, node,
      args.value("operField", "oper"),
      args.value("lhsField",  "LHS"),
      args.value("rhsField",  "RHS"));
    return true;
  }

  if (op == "emit_call") {
    ops::impl_emit_call(C_, node,
      args.value("calleeField",    "CALLEE"),
      args.value("argumentsField", "ARGUMENTS"));
    return true;
  }

  if (op == "lower_assign") {
    ops::impl_lower_assign(C_, node,
      args.value("lhsField", "LHS"),
      args.value("rhsField", "RHS"));
    return true;
  }

  if (op == "lower_sequence_stmts") {
    ops::impl_lower_sequence_stmts(C_, node,
      args.value("sequenceField", "STATEMENTS"));
    return true;
  }

  if (op == "lower_call_stmt") {
    std::vector<std::pair<std::string, std::string>> writeFns;
    if (args.contains("writeFns"))
      for (const auto& [tn, fn] : args["writeFns"].items())
        writeFns.push_back({tn, fn.get<std::string>()});
    std::vector<std::pair<std::string, std::string>> readFns;
    if (args.contains("readFns"))
      for (const auto& [tn, fn] : args["readFns"].items())
        readFns.push_back({tn, fn.get<std::string>()});
    ops::impl_lower_call_stmt(C_, node,
      args.value("calleeField",    "CALLEE"),
      args.value("argumentsField", "ARGUMENTS"),
      writeFns,
      args.value("newlineFn", ""),
      readFns);
    return true;
  }

  if (op == "alloca_decl_idents") {
    ops::impl_alloca_decl_idents(C_, node,
      args.value("identifiersField", "IDENTIFIERS"));
    return true;
  }

  if (op == "lower_if") {
    ops::impl_lower_if(C_, node,
      args.value("conditionField", "CONDITION"),
      args.value("thenField",      "THEN_BRANCH"),
      args.value("elseField",      "ELSE_BRANCH"));
    return true;
  }

  if (op == "lower_while") {
    ops::impl_lower_while(C_, node,
      args.value("conditionField", "CONDITION"),
      args.value("bodyField",      "BODY"));
    return true;
  }

  if (op == "lower_repeat") {
    ops::impl_lower_repeat(C_, node,
      args.value("bodyField",      "BODY"),
      args.value("conditionField", "CONDITION"));
    return true;
  }

  if (op == "lower_for") {
    ops::impl_lower_for(C_, node,
      args.value("varField",       "VARIABLE"),
      args.value("initField",      "INITIALIZATION"),
      args.value("conditionField", "CONDITION"),
      args.value("bodyField",      "BODY"),
      args.value("stepValueField", "STEP_VALUE"));
    return true;
  }

  if (op == "lower_loop_ctrl") {
    ops::impl_lower_loop_ctrl(C_, node, args.value("typeField", "type"));
    return true;
  }

  if (op == "lower_case") {
    ops::impl_lower_case(C_, node,
      args.value("valueField",     "VALUE"),
      args.value("caseItemsField", "CASE_ITEMS"),
      args.value("selectorsField", "SELECTORS"),
      args.value("statementField", "STATEMENT"),
      args.value("otherwiseField", "OTHERWISE"));
    return true;
  }

  if (op == "emit_goto") {
    ops::impl_emit_goto(C_, node, args.value("labelField", "LABEL"));
    return true;
  }

  if (op == "lower_label_entry") {
    ops::impl_lower_label_entry(C_, node,
      args.value("labelField",    "LABEL"),
      args.value("statementField","STATEMENT"));
    return true;
  }

  if (op == "lower_program") {
    ops::impl_lower_program(C_, node,
      args.value("declarationsField", "DECLARATIONS"),
      args.value("mainField",         "MAIN"));
    return true;
  }

  if (op == "lower_unit") {
    ops::impl_lower_unit(C_, node,
      args.value("nameField",  "NAME"),
      args.value("implField",  "IMPLEMENTATION"),
      args.value("initField",  "INITIALIZATION"),
      args.value("finalField", "FINALIZATION"));
    return true;
  }

  if (op == "lower_routine_decl") {
    ops::impl_lower_routine_decl(C_, node,
      args.value("routineKind",     "Procedure"),
      args.value("identField",      "IDENT"),
      args.value("parametersField", "PARAMETERS"),
      args.value("implField",       "IMPLEMENTATION"),
      args.value("returnTypeField", ""));
    return true;
  }

  if (op == "lower_array_access") {
    ops::impl_lower_array_access(C_, node,
      args.value("arrayVarField", "ARRAY_VAR"),
      args.value("indexField",    "INDEX"),
      args.value("roleField",     "role"));
    return true;
  }

  if (op == "lower_field_access") {
    ops::impl_lower_field_access(C_, node,
      args.value("recordVarField", "RECORD_VAR"),
      args.value("fieldNameField", "FIELD_NAME"),
      args.value("roleField",      "role"));
    return true;
  }

  if (op == "lower_deref") {
    ops::impl_lower_deref(C_, node,
      args.value("ptrField",  "POINTER"),
      args.value("roleField", "role"));
    return true;
  }

  if (op == "lower_address_of") {
    ops::impl_lower_address_of(C_, node,
      args.value("varField", "VARIABLE"));
    return true;
  }

  if (op == "lower_nil") {
    ops::impl_lower_nil(C_, node);
    return true;
  }

  if (op == "lower_new_stmt") {
    ops::impl_lower_new_stmt(C_, node,
      args.value("ptrVarField", "POINTER_VAR"));
    return true;
  }

  if (op == "lower_dispose_stmt") {
    ops::impl_lower_dispose_stmt(C_, node,
      args.value("ptrVarField", "POINTER_VAR"));
    return true;
  }

  if (op == "lower_set_literal") {
    ops::impl_lower_set_literal(C_, node,
      args.value("elementsField", "ELEMENTS"));
    return true;
  }

  if (op == "emit_raw_cstr") {
    ops::impl_emit_raw_cstr(C_, node, args.value("fieldName", "text"));
    return true;
  }

  // ---- f64-typed / BASIC opcodes ----

  if (op == "emit_f64_const") {
    ops::impl_emit_f64_const(C_, node, args.value("valueField", "value"));
    return true;
  }

  if (op == "emit_f64_unary") {
    ops::impl_emit_f64_unary(C_, node,
      args.value("operField",    "oper"),
      args.value("operandField", "OPERAND"));
    return true;
  }

  if (op == "emit_f64_binary") {
    ops::impl_emit_f64_binary(C_, node,
      args.value("operField", "oper"),
      args.value("lhsField",  "LHS"),
      args.value("rhsField",  "RHS"));
    return true;
  }

  if (op == "load_f64_var") {
    ops::impl_load_f64_var(C_, node,
      args.value("identField", "identifier"),
      args.value("roleField",  "role"),
      args.value("addrRole",   "assignment_target"));
    return true;
  }

  // ---- FOR / NEXT opcodes ----

  if (op == "lower_sm_for") {
    ops::impl_lower_sm_for(C_, node,
      args.value("varField",  "VARIABLE"),
      args.value("fromField", "FROM"),
      args.value("toField",   "TO"),
      args.value("stepField", "STEP"));
    return true;
  }

  if (op == "lower_sm_next") {
    ops::impl_lower_sm_next(C_, node, args.value("varField", "VARIABLE"));
    return true;
  }

  // ---- GOTO-style state-machine opcodes ----

  if (op == "lower_sm_program") {
    ops::impl_lower_sm_program(C_, node, args.value("linesField", "LINES"));
    return true;
  }

  if (op == "lower_sm_goto") {
    ops::impl_lower_sm_goto(C_, node, args.value("targetField", "TARGET"));
    return true;
  }

  if (op == "lower_sm_gosub") {
    ops::impl_lower_sm_gosub(C_, node, args.value("targetField", "TARGET"));
    return true;
  }

  if (op == "lower_sm_return") {
    ops::impl_lower_sm_return(C_, node);
    return true;
  }

  if (op == "lower_basic_if") {
    ops::impl_lower_basic_if(C_, node,
      args.value("conditionField", "CONDITION"),
      args.value("thenField",      "THEN_BRANCH"));
    return true;
  }

  if (op == "lower_f64_assign") {
    ops::impl_lower_f64_assign(C_, node,
      args.value("lhsField", "TARGET"),
      args.value("rhsField", "VALUE"));
    return true;
  }

  if (op == "lower_basic_stop") {
    ops::impl_lower_basic_stop(C_, node);
    return true;
  }

  if (op == "lower_basic_print") {
    ops::impl_lower_basic_print(C_, node,
      args.value("sequenceField", "SEQUENCE"),
      args.value("printNumFn",    "bubas_print_number"),
      args.value("printStrFn",    "bubas_print_string"),
      args.value("printNlFn",     "bubas_print_newline"),
      args.value("printTabFn",    "bubas_print_tab"));
    return true;
  }

  if (op == "lower_basic_program") {
    ops::impl_lower_basic_program(C_, node,
      args.value("linesField", "LINES"));
    return true;
  }

  if (op == "lower_bubas_dim") {
    ops::impl_lower_bubas_dim(C_, node,
      args.value("identField", "IDENT"),
      args.value("dimsField",  "DIMENSIONS"));
    return true;
  }

  if (op == "lower_bubas_array_access") {
    ops::impl_lower_bubas_array_access(C_, node,
      args.value("varField",   "ARRAY_VAR"),
      args.value("indexField", "INDEX"),
      args.value("roleField",  "role"));
    return true;
  }

  if (op == "lower_bubas_string_literal") {
    ops::impl_lower_bubas_string_literal(C_, node,
      args.value("valueField", "text"));
    return true;
  }

  if (op == "lower_bubas_identifier") {
    ops::impl_lower_bubas_identifier(C_, node,
      args.value("identField", "identifier"),
      args.value("roleField",  "role"));
    return true;
  }

  if (op == "lower_bubas_assign") {
    ops::impl_lower_bubas_assign(C_, node,
      args.value("targetField", "TARGET"),
      args.value("valueField",  "VALUE"));
    return true;
  }

  if (op == "lower_bubas_binary_op") {
    ops::impl_lower_bubas_binary_op(C_, node,
      args.value("opField",  "oper"),
      args.value("lhsField", "LHS"),
      args.value("rhsField", "RHS"));
    return true;
  }

  if (op == "lower_bubas_string_unary_fn") {
    ops::impl_lower_bubas_string_unary_fn(C_, node,
      args.value("nameField", "name"),
      args.value("argField",  "ARG"));
    return true;
  }

  if (op == "lower_bubas_string_arg_numeric_fn") {
    ops::impl_lower_bubas_string_arg_numeric_fn(C_, node,
      args.value("nameField", "name"),
      args.value("argField",  "ARG"));
    return true;
  }

  // ---- BIR-7: User-defined functions ----

  if (op == "lower_bubas_def_fn") {
    ops::impl_lower_bubas_def_fn(C_, node,
      args.value("nameField",   "NAME"),
      args.value("paramsField", "PARAMETERS"),
      args.value("bodyField",   "BODY"));
    return true;
  }

  if (op == "lower_bubas_fn_call") {
    ops::impl_lower_bubas_fn_call(C_, node,
      args.value("calleeField",    "CALLEE"),
      args.value("argumentsField", "ARGUMENTS"));
    return true;
  }

  // ---- BIR-8: INPUT, math functions, RND ----

  if (op == "lower_bubas_input") {
    ops::impl_lower_bubas_input(C_, node,
      args.value("targetField", "TARGET"));
    return true;
  }

  if (op == "lower_bubas_numeric_unary_fn") {
    ops::impl_lower_bubas_numeric_unary_fn(C_, node,
      args.value("nameField", "name"),
      args.value("argField",  "ARG"));
    return true;
  }

  if (op == "lower_bubas_rnd") {
    ops::impl_lower_bubas_rnd(C_, node);
    return true;
  }

  err_ = "Unimplemented lowering opcode: " + op;
  return false;
}

} // namespace bucle::lower
