// =============================================
// File: src/compiler/dyn-lower/interpreter.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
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

#include <functional>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>

using namespace bucle::bir;

namespace bucle::lower {

namespace {

using LangDispatcherFn = std::function<bool(const std::string&,
                                             LoweringContext&,
                                             const ::bucle::ast::BaseASTNode&,
                                             const LoweringInstruction&)>;

std::unordered_map<std::string, LangDispatcherFn>& lang_dispatchers() {
  static std::unordered_map<std::string, LangDispatcherFn> s;
  return s;
}

} // namespace

void registerLangOpcodeDispatcher(const std::string& lang, LangDispatcherFn dispatcher) {
  lang_dispatchers()[lang] = std::move(dispatcher);
}
namespace {

// ---- Dispatch-level helpers (not shared with the hardcoded path) ----

// BUCHAR/1-96 (DG-1-96-A): a short-circuit right operand is left out of the
// list; its binary op lowers it inside the operand's own block. Mirrors the
// generated engine's walk (P6).
static void collect_post_order_impl(
    LoweringContext& C,
    const ::bucle::ast::BaseASTNode* node,
    std::vector<const ::bucle::ast::BaseASTNode*>& result,
    std::unordered_set<const ::bucle::ast::BaseASTNode*>& seen) {
  if (!node || !seen.insert(node).second) return;
  const ::bucle::ast::BaseASTNode* deferred =
      ::bucle::lower::ops::defer_logical_operand(C, *node);
  for (const auto& fd : node->getFieldDescriptors()) {
    ::bucle::ast::FieldRole role = fd.role;
    if (role == ::bucle::ast::FieldRole::Auto && fd.getterAny)
      role = ::bucle::ast::FieldRole::Child;
    if (role != ::bucle::ast::FieldRole::Child || !fd.getterAny) continue;
    void* raw = nullptr;
    if (!fd.getterAny(const_cast<::bucle::ast::BaseASTNode*>(node), raw) || !raw) continue;
    const auto* child = static_cast<const ::bucle::ast::BaseASTNode*>(raw);
    if (child == deferred) continue;
    collect_post_order_impl(C, child, result, seen);
  }
  result.push_back(node);
}

static std::vector<const ::bucle::ast::BaseASTNode*>
collect_post_order(LoweringContext& C, const ::bucle::ast::BaseASTNode& root) {
  std::vector<const ::bucle::ast::BaseASTNode*> result;
  std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
  collect_post_order_impl(C, &root, result, seen);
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
// The `inputFns` key of load_symbol_value, from its JSON spelling.
//
// P3, and the asymmetry that makes this list load-bearing: the generated
// hardcoded engine emits `BuiltinKind::<key>` straight into C++, so any key that
// names an enumerator compiles, while the dynamic engine has to recognize the
// spelling HERE. A name this function does not know is not an error - it is
// dropped, and the builtin then lowers to nothing in dynamic mode only, which is
// a parity defect that no diagnostic and no hardcoded run can reveal. That is
// exactly how BUCLE/RUNTIME-10's three clocks first behaved.
static ::bucle::sem::BuiltinKind parse_builtin_kind(const std::string& name) {
  if (name == "InputLn") return ::bucle::sem::BuiltinKind::InputLn;
  // BUCLE/RUNTIME-10. A language whose grammar has no empty argument list
  // spells a clock read as a bare identifier, so its clocks arrive here rather
  // than through the call table.
  if (name == "MonotonicSeconds")
    return ::bucle::sem::BuiltinKind::MonotonicSeconds;
  if (name == "CycleCount") return ::bucle::sem::BuiltinKind::CycleCount;
  if (name == "UnixMilliseconds")
    return ::bucle::sem::BuiltinKind::UnixMilliseconds;
  // BUCLE/CMDLN-ARGS-1: a bare-identifier argument count, for the same reason.
  if (name == "ArgumentCount") return ::bucle::sem::BuiltinKind::ArgumentCount;
  return ::bucle::sem::BuiltinKind::None;
}

} // namespace

// ============================================================
// LoweringInterpreter implementation
// ============================================================

LoweringInterpreter::LoweringInterpreter(LoweringContext& C, const LoweringPackage& pkg)
    : C_(C), pkg_(pkg) {
  C_.unsignedIntegers = pkg_.unsignedIntegers;   // BUCHAR/1-52
  C_.logicalShiftRight = pkg_.logicalShiftRight; // BUCHAR/1-60
  C_.shortCircuitNode = pkg_.shortCircuitNode;   // BUCHAR/1-96
  C_.shortCircuitOperField = pkg_.shortCircuitOperField;
  C_.shortCircuitRhsField = pkg_.shortCircuitRhsField;
  C_.bigIntFromI64Fn = pkg_.bigIntFromI64Fn;     // BUCHAR/5-38
  C_.bigIntFromU64Fn = pkg_.bigIntFromU64Fn;
  C_.bigIntFromDecimalFn = pkg_.bigIntFromDecimalFn;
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

// BUCHAR/1-11 R1: an outermost expression tree opens its own ARC-temporary frame
// only when the caller marked it a CONTROL-FLOW TEST, and then drains it into the
// block that produced it, before any branch is emitted. Every other root leaves
// its temporaries in the statement frame, so a statement op can still withdraw
// what it takes ownership of. Mirrors the generated engine so the two pipelines
// release the same temporaries at the same points (P6).
void LoweringInterpreter::lowerExprTree(const ::bucle::ast::BaseASTNode* root) {
  if (!root) return;
  const bool isRoot = (exprDepth_++ == 0);
  const bool ownFrame = isRoot && C_.consumeReleaseExprRootTemps();
  if (ownFrame) C_.pushArcTempFrame();
  auto nodes = collect_post_order(C_, *root);
  for (const auto* n : nodes) {
    dispatchExpr(*n);
    if (!err_.empty()) break;   // still drain the frame: the stack stays balanced
  }
  if (ownFrame) ::bucle::lower::ops::emit_arc_temp_frame_release(C_);
  --exprDepth_;
}

void LoweringInterpreter::lowerStatement(const ::bucle::ast::BaseASTNode* stmt) {
  if (!stmt) return;
  if (block_has_terminator(C_.B.BB)) {
    if (!node_type_matches(*stmt, "LabelEntryPointASTNode")) return;
  }
  // The statement frame is the reparent target for a value a construct borrows
  // across its own control flow (the `match` subject, a for-in collection).
  C_.pushArcTempFrame();
  dispatchStmt(*stmt);
  ::bucle::lower::ops::emit_arc_temp_frame_release(C_);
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
    if (!C_.lowerError.empty()) { err_ = C_.lowerError; return; }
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
    const std::string fromLiteralFn = args.value("stringFromLiteralFn", "");
    const bool arcOwned = args.value("arcOwned", false);
    std::string text;
    if (kind == "scalar_field") {
      if (!resolve_string_operand(node, val_op, text, err_)) return false;
      ops::impl_emit_const_cstr(C_, node, val_op.value("name", ""), "", fromLiteralFn,
                                arcOwned);
    } else if (kind == "literal") {
      ops::impl_emit_const_cstr(C_, node, "", val_op.value("value", ""), fromLiteralFn,
                                arcOwned);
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

  if (op == "emit_const_char") {
    const auto& val_op = args.value("value", nlohmann::json::object());
    ops::impl_emit_const_char(C_, node, val_op.value("name", "text"),
                              args.value("escapes", std::string("none")));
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
      inputFns,
      args.value("stringFromLiteralFn", std::string{}),
      args.value("arcOwnedResults", false));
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
      args.value("operField",       "oper"),
      args.value("lhsField",        "LHS"),
      args.value("rhsField",        "RHS"),
      args.value("stringConcatFn",  ""),
      args.value("stringEqFn",      ""),
      args.value("intToStrFn", ""),
      args.value("floatToStrFn", ""),
      args.value("preferStringViews", true),
      args.value("arcOwnedStrings", false));
    return true;
  }

  if (op == "emit_call") {
    std::vector<std::pair<std::string, std::string>> builtinFns;
    if (args.contains("builtinFns"))
      for (const auto& [k, v] : args["builtinFns"].items())
        builtinFns.push_back({k, v.get<std::string>()});
    std::vector<std::string> pureFns;
    if (args.contains("pureFns"))
      for (const auto& fn : args["pureFns"])
        if (fn.is_string()) pureFns.push_back(fn.get<std::string>());
    ops::impl_emit_call(C_, node,
      args.value("calleeField",    "CALLEE"),
      args.value("argumentsField", "ARGUMENTS"),
      builtinFns,
      pureFns,
      args.value("preferStringViews", true),
      args.value("addressInlineAggregateArgs", false),
      args.value("arcOwnedResults", false));
    return true;
  }

  if (op == "lower_assign") {
    std::vector<std::pair<std::string, std::string>> collectionCloneFns;
    if (args.contains("collectionCloneFns"))
      for (const auto& [k, fn] : args["collectionCloneFns"].items())
        collectionCloneFns.push_back({k, fn.get<std::string>()});
    // BUCLE/STR-APPEND-1: absent, the spec names no shape and nothing appends.
    ops::StringAppendSpec stringAppend;
    if (args.contains("stringAppend")) {
      const auto& sa = args["stringAppend"];
      stringAppend.intToStrFn     = sa.value("intToStrFn",     "");
      stringAppend.floatToStrFn   = sa.value("floatToStrFn",   "");
      stringAppend.identifierNode = sa.value("identifierNode", "IdentifierASTNode");
      stringAppend.binaryNode     = sa.value("binaryNode",     "");
      stringAppend.operField      = sa.value("operField",      "");
      stringAppend.lhsField       = sa.value("lhsField",       "LHS");
      stringAppend.rhsField       = sa.value("rhsField",       "RHS");
      stringAppend.callArgsField  = sa.value("callArgsField",  "");
    }
    ops::impl_lower_assign(C_, node,
      args.value("lhsField",       "LHS"),
      args.value("rhsField",       "RHS"),
      args.value("setFillRangeFn", ""),
      collectionCloneFns,
      stringAppend);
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
    std::vector<std::pair<std::string, std::string>> builtinFns;
    if (args.contains("builtinFns"))
      for (const auto& [k, v] : args["builtinFns"].items())
        builtinFns.push_back({k, v.get<std::string>()});
    ops::impl_lower_call_stmt(C_, node,
      args.value("calleeField",    "CALLEE"),
      args.value("argumentsField", "ARGUMENTS"),
      writeFns,
      args.value("newlineFn", ""),
      readFns,
      builtinFns,
      args.value("preferStringViews", true));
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

  if (op == "lower_for_range") {
    ops::impl_lower_for_range(C_, node,
      args.value("varField",   "NAME"),
      args.value("rangeField", "RANGE"),
      args.value("bodyField",  "BODY"));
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
    std::vector<std::string> runtimeInitFns;
    if (args.contains("runtimeInitFns"))
      for (const auto& fn : args["runtimeInitFns"])
        runtimeInitFns.push_back(fn.get<std::string>());
    std::vector<std::string> routineDeclNodeTypes;
    if (args.contains("routineDeclNodeTypes"))
      for (const auto& n : args["routineDeclNodeTypes"])
        routineDeclNodeTypes.push_back(n.get<std::string>());
    ops::impl_lower_program(C_, node,
      args.value("declarationsField", "DECLARATIONS"),
      args.value("mainField",         "MAIN"),
      runtimeInitFns, routineDeclNodeTypes);
    return true;
  }

  if (op == "lower_unit") {
    std::vector<std::string> runtimeInitFns;
    if (args.contains("runtimeInitFns"))
      for (const auto& fn : args["runtimeInitFns"])
        runtimeInitFns.push_back(fn.get<std::string>());
    std::vector<std::string> routineDeclNodeTypes;
    if (args.contains("routineDeclNodeTypes"))
      for (const auto& n : args["routineDeclNodeTypes"])
        routineDeclNodeTypes.push_back(n.get<std::string>());
    ops::impl_lower_unit(C_, node,
      args.value("nameField",  "NAME"),
      args.value("implField",  "IMPLEMENTATION"),
      args.value("initField",  "INITIALIZATION"),
      args.value("finalField", "FINALIZATION"),
      runtimeInitFns, routineDeclNodeTypes);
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
      args.value("roleField",     "role"),
      args.value("stringIndexBase", 0LL));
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

  // BUCLE/VARIANT-1: the alternative is semantics', the error runtime the
  // language's; neither is a core name.
  if (op == "lower_tagged_union_is") {
    ops::impl_lower_tagged_union_is(C_, node,
      args.value("valueField", "VALUE"));
    return true;
  }

  if (op == "lower_tagged_union_as") {
    ops::impl_lower_tagged_union_as(C_, node,
      args.value("valueField",  "VALUE"),
      args.value("typeErrorFn", ""));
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
      args.value("elementsField",  "ELEMENTS"),
      args.value("setFillRangeFn", ""));
    return true;
  }

  // Try the language-specific dispatcher registered via registerLangOpcodeDispatcher.
  {
    const auto& dispatchers = lang_dispatchers();
    auto it = dispatchers.find(pkg_.language);
    if (it != dispatchers.end() && it->second(op, C_, node, step))
      return true;
  }

  err_ = "Unimplemented lowering opcode: " + op;
  return false;
}

} // namespace bucle::lower
