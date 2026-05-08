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

// ============================================================
// Generic helpers — reflection-based, no language-specific types.
// ============================================================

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

static std::vector<const ::bucle::ast::BaseASTNode*>
collect_sequence_items(const ::bucle::ast::BaseASTNode* head) {
  std::vector<const ::bucle::ast::BaseASTNode*> items;
  std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
  const ::bucle::ast::BaseASTNode* cur = head;
  while (cur && seen.insert(cur).second) {
    const ::bucle::ast::BaseASTNode* item = nullptr;
    const ::bucle::ast::BaseASTNode* next = nullptr;
    (void)cur->getField("ITEM", item);
    (void)cur->getField("NEXT", next);
    if (item) items.push_back(item);
    cur = next;
  }
  return items;
}

static const ::bucle::ast::BaseASTNode*
child_field(const ::bucle::ast::BaseASTNode& node, const std::string& field) {
  if (field.empty()) return nullptr;
  const ::bucle::ast::BaseASTNode* child = nullptr;
  (void)node.getField(field, child);
  return child;
}

static bool block_has_terminator(const ::bucle::bir::BasicBlock* BB) {
  if (!BB || BB->insts.empty()) return false;
  const auto op = BB->insts.back().op;
  return op == Op::Ret || op == Op::Br || op == Op::CondBr;
}

static const ::bucle::sem::Type*
resolved_type(const LoweringContext& C, const ::bucle::ast::BaseASTNode* n) {
  if (!C.S || !n) return nullptr;
  auto it = C.S->resolvedType.find(n);
  return it != C.S->resolvedType.end() ? it->second : nullptr;
}

static const ::bucle::sem::Symbol*
resolved_symbol(const LoweringContext& C, const ::bucle::ast::BaseASTNode* n) {
  if (!C.S || !n) return nullptr;
  auto it = C.S->resolvedSymbol.find(n);
  return it != C.S->resolvedSymbol.end() ? it->second : nullptr;
}

static ValueId slot_for(const LoweringContext& C, const ::bucle::sem::Symbol* sym) {
  if (!sym) return kNoValue;
  auto it = C.slots.find(sym);
  return it != C.slots.end() ? it->second : kNoValue;
}

static Type* bir_type(LoweringContext& C, const ::bucle::sem::Type* ty) {
  if (!ty) return C.B.typeI64();
  switch (ty->kind) {
    case ::bucle::sem::TypeKind::Boolean: return C.B.typeI1();
    case ::bucle::sem::TypeKind::Real:    return C.B.typeF64();
    case ::bucle::sem::TypeKind::String:  return C.B.typePtr(C.B.typeI8());
    default:                              return C.B.typeI64();
  }
}

static void ensure_slot(LoweringContext& C, const ::bucle::sem::Symbol* sym) {
  if (!sym) return;
  if (slot_for(C, sym) != kNoValue) return;
  if (sym->kind != ::bucle::sem::SymbolKind::Variable &&
      sym->kind != ::bucle::sem::SymbolKind::Parameter) return;
  const auto* ty = sym->declaredType;
  if (ty && ty->kind == ::bucle::sem::TypeKind::Array && ty->elementType) {
    Type* elemTy = bir_type(C, ty->elementType);
    long long count = ty->highBound - ty->lowBound + 1;
    ValueId countVal = C.B.const_i64(count);
    C.slots[sym] = C.B.alloca_array(elemTy, countVal);
  } else {
    C.slots[sym] = C.B.alloca_ty(bir_type(C, ty));
  }
}

static std::string canon_op(std::string_view text) {
  return ::bucle::sem::canonicalize_name(text, /*case_sensitive=*/false);
}

static BasicBlock& label_block(LoweringContext& C, const std::string& name) {
  auto it = C.labelBlocks.find(name);
  if (it != C.labelBlocks.end()) return *it->second;
  auto* saved = C.B.BB;
  BasicBlock& bb = C.B.createBlock(*C.currentFn, name);
  C.labelBlocks[name] = &bb;
  C.B.positionAtEnd(saved);
  return bb;
}

static Function*
ensure_fn(LoweringContext& C, const std::string& name, Type* ret,
          std::initializer_list<Type*> params) {
  for (auto& f : C.M.funcs) if (f.name == name) return &f;
  return &C.B.createFunction(name, C.B.typeFn(ret, params));
}

static bool is_forward_or_external(const ::bucle::ast::BaseASTNode* impl) {
  if (!impl) return true;
  const ::bucle::ast::BaseASTNode* item = nullptr;
  if (!impl->getField("ITEM", item) || !item) return false;
  std::string text;
  if (!item->getFieldStr("text", text)) return false;
  return text == "forward" || text == "external";
}

static void lower_subroutine_body(
    LoweringContext& C,
    const ::bucle::ast::BaseASTNode* impl,
    Function& fn,
    const ::bucle::ast::BaseASTNode* paramsNode,
    const ::bucle::sem::Type* retType) {
  auto* savedBB      = C.B.BB;
  auto* savedF       = C.B.F;
  auto* savedFn      = C.currentFn;
  auto  savedLoops   = std::move(C.loopStack);
  auto  savedLabels  = std::move(C.labelBlocks);
  auto  savedResult  = C.resultSlot;
  const auto* savedRetTy = C.resultType;
  const unsigned savedCounter = C.blockCounter;

  C.loopStack.clear();
  C.labelBlocks.clear();
  C.resultSlot = kNoValue;
  C.resultType = retType;
  C.blockCounter = 0;

  BasicBlock& entry = C.B.createBlock(fn, "entry");
  C.B.positionAtEnd(&entry);
  C.currentFn = &fn;

  int paramIdx = 0;
  const ::bucle::ast::BaseASTNode* paramsSeqHead = nullptr;
  if (paramsNode) paramsNode->getField("PARAMETERS", paramsSeqHead);
  for (const auto* item : collect_sequence_items(paramsSeqHead)) {
    const ::bucle::ast::BaseASTNode* identsHead = nullptr;
    item->getField("IDENTIFIERS", identsHead);
    for (const auto* ident : collect_sequence_items(identsHead)) {
      const auto* sym = resolved_symbol(C, ident);
      if (!sym) { ++paramIdx; continue; }
      Type* paramTy = bir_type(C, sym->declaredType);
      ValueId argVal = C.B.arg(paramIdx++, paramTy);
      ValueId slot   = C.B.alloca_ty(paramTy);
      C.slots[sym]   = slot;
      C.B.store_ty(paramTy, slot, argVal);
    }
  }

  if (retType && retType->kind != ::bucle::sem::TypeKind::Void) {
    Type* rty = bir_type(C, retType);
    C.resultSlot = C.B.alloca_ty(rty);
  }

  for (const auto* stmt : collect_sequence_items(impl)) {
    if (C.lowerStmtCallback) C.lowerStmtCallback(stmt);
  }

  if (!block_has_terminator(C.B.BB)) {
    if (C.resultSlot != kNoValue && retType &&
        retType->kind != ::bucle::sem::TypeKind::Void) {
      Type* rty = bir_type(C, retType);
      C.B.ret_val(rty, C.B.load_ty(rty, C.resultSlot));
    } else {
      C.B.ret_void();
    }
  }

  C.B.BB         = savedBB;
  C.B.F          = savedF;
  C.currentFn    = savedFn;
  C.loopStack    = std::move(savedLoops);
  C.labelBlocks  = std::move(savedLabels);
  C.resultSlot   = savedResult;
  C.resultType   = savedRetTy;
  C.blockCounter = savedCounter;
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
  // hook.hook is empty for all F-3 nodes; retained for future escape-hook extension.
  if (!hook.hook.empty())
    err_ = "Lowering escape hook not available in shared interpreter: " + hook.hook;
}

bool LoweringInterpreter::execStep(const LoweringInstruction& step,
                                   const ::bucle::ast::BaseASTNode& node) {
  const auto& op   = step.op;
  const auto& args = step.args;

  // ---- Phase A/B declarative opcodes ----

  if (op == "emit_const_cstr") {
    std::string text;
    if (!resolve_string_operand(node, args.value("value", nlohmann::json::object()), text, err_))
      return false;
    C_.val[&node] = C_.B.const_cstr(text);
    return true;
  }

  if (op == "emit_const_i1") {
    bool val = false;
    if (!resolve_bool_operand(node, args.value("value", nlohmann::json::object()), val, err_))
      return false;
    C_.val[&node] = C_.B.const_i1(val);
    return true;
  }

  // ---- F-3 declarative opcodes ----

  if (op == "emit_number_const") {
    const std::string vf = args.value("valueField", "value");
    double d = 0.0;
    node.getField(vf, d);
    const auto* ty = resolved_type(C_, &node);
    if (ty && ty->kind == ::bucle::sem::TypeKind::Real)
      C_.val[&node] = C_.B.const_f64(d);
    else
      C_.val[&node] = C_.B.const_i64(static_cast<long long>(d));
    return true;
  }

  if (op == "load_symbol_value") {
    const std::string roleField = args.value("roleField", "role");
    const std::string addrRole  = args.value("addrRole",  "variable_assignment_lhs");
    const auto& inputFns = args.contains("inputFns")
                            ? args["inputFns"] : nlohmann::json::object();

    // ---- Builtin value identifiers (e.g. inputln) ----
    if (!inputFns.empty() && C_.S) {
      auto callIt = C_.S->resolvedCall.find(&node);
      if (callIt != C_.S->resolvedCall.end()) {
        std::string kindName;
        if (callIt->second.builtin == ::bucle::sem::BuiltinKind::InputLn)
          kindName = "InputLn";
        if (!kindName.empty() && inputFns.contains(kindName)) {
          std::string role;
          node.getFieldStr(roleField, role);
          if (role != "func_callee" && role != "procedure_callee") {
            const std::string fnName = inputFns[kindName].get<std::string>();
            const auto* retSemTy = resolved_type(C_, &node);
            Type* retBirTy = bir_type(C_, retSemTy);
            Function* fn = ensure_fn(C_, fnName, retBirTy, {});
            C_.val[&node] = C_.B.call_v(*fn, {}, retBirTy);
          }
          return true;
        }
      }
    }

    const auto* sym = resolved_symbol(C_, &node);
    if (!sym) return true;

    if (sym->kind == ::bucle::sem::SymbolKind::Function) {
      auto fnIt = C_.symToFn.find(sym);
      const bool isCurrentFn = (fnIt != C_.symToFn.end()
                                 && fnIt->second == C_.currentFn);
      if (isCurrentFn && C_.resultSlot != kNoValue) {
        // Inside own body — read or write the function result slot.
        std::string role;
        node.getFieldStr(roleField, role);
        if (role == addrRole)
          C_.addr[&node] = C_.resultSlot;
        else
          C_.val[&node] = C_.B.load_ty(bir_type(C_, C_.resultType), C_.resultSlot);
      } else if (!isCurrentFn && fnIt != C_.symToFn.end()) {
        // Call a different no-arg function — only when the identifier appears
        // in value position (role=variable_operand_rhs), not when it is a
        // callee node inside a FunctionCallASTNode (role=func_callee), where
        // emit_call handles the dispatch including all arguments.
        std::string role;
        node.getFieldStr(roleField, role);
        if (role != "func_callee" && role != "procedure_callee") {
          const auto* fty = sym->declaredType;
          Type* ret = (fty && fty->kind == ::bucle::sem::TypeKind::Function
                       && !fty->params.empty())
                      ? bir_type(C_, fty->params.front())
                      : C_.B.typeVoid();
          C_.val[&node] = C_.B.call_v(*fnIt->second, {}, ret);
        }
      }
      return true;
    }

    if (sym->kind == ::bucle::sem::SymbolKind::Constant) {
      if (C_.S) {
        auto it = C_.S->constValue.find(&node);
        if (it != C_.S->constValue.end() &&
            it->second.kind == ::bucle::sem::ConstValue::Kind::Int)
          C_.val[&node] = C_.B.const_i64(it->second.intValue);
      }
      return true;
    }

    ensure_slot(C_, sym);
    ValueId slot = slot_for(C_, sym);
    if (slot == kNoValue) return true;

    std::string role;
    node.getFieldStr(roleField, role);
    if (role == addrRole)
      C_.addr[&node] = slot;
    else if (role != "array_base")
      C_.val[&node] = C_.B.load_ty(bir_type(C_, sym->declaredType), slot);
    return true;
  }

  // ---- F-3 algorithmic opcodes ----

  if (op == "emit_unary_op") {
    const std::string operField    = args.value("operField",    "oper");
    const std::string operandField = args.value("operandField", "OPERAND");
    std::string oper;
    node.getFieldStr(operField, oper);
    oper = canon_op(oper);
    const auto* operandNode = child_field(node, operandField);
    ValueId v = operandNode ? C_.val[operandNode] : kNoValue;
    const auto* ty = resolved_type(C_, &node);

    if (oper == "+") { C_.val[&node] = v; return true; }
    if (oper == "-") {
      if (ty && ty->kind == ::bucle::sem::TypeKind::Real)
        C_.val[&node] = C_.B.sub_f64(C_.B.const_f64(0.0), v);
      else
        C_.val[&node] = C_.B.sub_i64(C_.B.const_i64(0), v);
      return true;
    }
    if (oper == "not") {
      if (ty && ty->kind == ::bucle::sem::TypeKind::Boolean)
        C_.val[&node] = C_.B.xor_i64(v, C_.B.const_i1(true));
      else
        C_.val[&node] = C_.B.not_i64(v);
      return true;
    }
    C_.val[&node] = v;
    return true;
  }

  if (op == "emit_binary_op") {
    const std::string operField = args.value("operField", "oper");
    const std::string lhsField  = args.value("lhsField",  "LHS");
    const std::string rhsField  = args.value("rhsField",  "RHS");
    std::string oper;
    node.getFieldStr(operField, oper);
    oper = canon_op(oper);
    const auto* lhsNode = child_field(node, lhsField);
    const auto* rhsNode = child_field(node, rhsField);
    ValueId L = lhsNode ? C_.val[lhsNode] : kNoValue;
    ValueId R = rhsNode ? C_.val[rhsNode] : kNoValue;
    const auto* nTy = resolved_type(C_, &node);
    const auto* lTy = resolved_type(C_, lhsNode);
    const bool fp    = nTy && nTy->kind == ::bucle::sem::TypeKind::Real;
    const bool fpCmp = lTy && lTy->kind == ::bucle::sem::TypeKind::Real;

    if (oper == "*")            { C_.val[&node] = fp ? C_.B.mul_f64(L,R)   : C_.B.mul_i64(L,R);   return true; }
    if (oper == "/")            { C_.val[&node] = fp ? C_.B.fdiv_f64(L,R)  : C_.B.sdiv_i64(L,R);  return true; }
    if (oper == "div")          { C_.val[&node] = C_.B.sdiv_i64(L,R);  return true; }
    if (oper == "mod")          { C_.val[&node] = C_.B.srem_i64(L,R);  return true; }
    if (oper == "and")          { C_.val[&node] = C_.B.and_i64(L,R);   return true; }
    if (oper == "shr" || oper == ">>") { C_.val[&node] = C_.B.lshr_i64(L,R); return true; }
    if (oper == "shl" || oper == "<<") { C_.val[&node] = C_.B.shl_i64(L,R);  return true; }
    if (oper == "+")            { C_.val[&node] = fp ? C_.B.add_f64(L,R)   : C_.B.add_i64(L,R);   return true; }
    if (oper == "-")            { C_.val[&node] = fp ? C_.B.sub_f64(L,R)   : C_.B.sub_i64(L,R);   return true; }
    if (oper == "or")           { C_.val[&node] = C_.B.or_i64(L,R);    return true; }
    if (oper == "xor")          { C_.val[&node] = C_.B.xor_i64(L,R);   return true; }
    if (fpCmp) {
      if (oper == "=")  { C_.val[&node] = C_.B.fcmp_f64(ICmpPred::EQ, L,R);  return true; }
      if (oper == "<>") { C_.val[&node] = C_.B.fcmp_f64(ICmpPred::NE, L,R);  return true; }
      if (oper == "<")  { C_.val[&node] = C_.B.fcmp_f64(ICmpPred::SLT,L,R);  return true; }
      if (oper == "<=") { C_.val[&node] = C_.B.fcmp_f64(ICmpPred::SLE,L,R);  return true; }
      if (oper == ">")  { C_.val[&node] = C_.B.fcmp_f64(ICmpPred::SGT,L,R);  return true; }
      if (oper == ">=") { C_.val[&node] = C_.B.fcmp_f64(ICmpPred::SGE,L,R);  return true; }
    } else {
      if (oper == "=")  { C_.val[&node] = C_.B.icmp_i64(ICmpPred::EQ, L,R);  return true; }
      if (oper == "<>") { C_.val[&node] = C_.B.icmp_i64(ICmpPred::NE, L,R);  return true; }
      if (oper == "<")  { C_.val[&node] = C_.B.icmp_i64(ICmpPred::SLT,L,R);  return true; }
      if (oper == "<=") { C_.val[&node] = C_.B.icmp_i64(ICmpPred::SLE,L,R);  return true; }
      if (oper == ">")  { C_.val[&node] = C_.B.icmp_i64(ICmpPred::SGT,L,R);  return true; }
      if (oper == ">=") { C_.val[&node] = C_.B.icmp_i64(ICmpPred::SGE,L,R);  return true; }
    }
    C_.val[&node] = L;
    return true;
  }

  if (op == "emit_call") {
    const std::string calleeField = args.value("calleeField",    "CALLEE");
    const std::string argsField   = args.value("argumentsField", "ARGUMENTS");
    const auto* calleeNode = child_field(node, calleeField);
    const auto* sym = resolved_symbol(C_, calleeNode);
    if (!sym) return true;
    auto fnIt = C_.symToFn.find(sym);
    if (fnIt == C_.symToFn.end()) return true;

    std::vector<ValueId> callArgs;
    const auto* argsHead = child_field(node, argsField);
    for (const auto* arg : collect_sequence_items(argsHead)) {
      auto vit = C_.val.find(arg);
      if (vit != C_.val.end()) callArgs.push_back(vit->second);
    }
    const auto* retSemTy = resolved_type(C_, &node);
    Type* retTy = bir_type(C_, retSemTy);
    C_.val[&node] = C_.B.call_v(*fnIt->second, callArgs, retTy);
    return true;
  }

  if (op == "lower_assign") {
    const std::string lhsField = args.value("lhsField", "LHS");
    const std::string rhsField = args.value("rhsField", "RHS");
    const auto* rhsNode = child_field(node, rhsField);
    const auto* lhsNode = child_field(node, lhsField);
    if (C_.lowerExprCallback) C_.lowerExprCallback(rhsNode);
    if (C_.lowerExprCallback) C_.lowerExprCallback(lhsNode);
    if (!lhsNode || !rhsNode) return true;

    ValueId addrV = (C_.addr.count(lhsNode)) ? C_.addr[lhsNode] : kNoValue;
    if (addrV == kNoValue) {
      const auto* sym = resolved_symbol(C_, lhsNode);
      ensure_slot(C_, sym);
      addrV = slot_for(C_, sym);
    }
    if (addrV == kNoValue) return true;

    ValueId rhsV = (C_.val.count(rhsNode)) ? C_.val[rhsNode] : kNoValue;
    if (rhsV == kNoValue) return true;

    const auto* sym = resolved_symbol(C_, lhsNode);
    const auto* storeSemTy = sym ? sym->declaredType : resolved_type(C_, lhsNode);
    C_.B.store_ty(bir_type(C_, storeSemTy), addrV, rhsV);
    return true;
  }

  if (op == "lower_sequence_stmts") {
    const std::string seqField = args.value("sequenceField", "STATEMENTS");
    const auto* seqHead = child_field(node, seqField);
    for (const auto* stmt : collect_sequence_items(seqHead)) {
      if (C_.lowerStmtCallback) C_.lowerStmtCallback(stmt);
    }
    return true;
  }

  if (op == "lower_call_stmt") {
    const std::string calleeField = args.value("calleeField",    "CALLEE");
    const std::string argsField   = args.value("argumentsField", "ARGUMENTS");
    const auto& writeFns  = args.contains("writeFns") ? args["writeFns"] : nlohmann::json::object();
    const std::string newlineFn  = args.value("newlineFn", "");

    const auto* argsHead = child_field(node, argsField);
    if (C_.lowerExprCallback) C_.lowerExprCallback(argsHead);

    ::bucle::sem::BuiltinKind builtin = ::bucle::sem::BuiltinKind::None;
    if (C_.S) {
      auto it = C_.S->resolvedCall.find(&node);
      if (it != C_.S->resolvedCall.end()) builtin = it->second.builtin;
    }
    if (builtin == ::bucle::sem::BuiltinKind::None) {
      const auto* calleeNode = child_field(node, calleeField);
      if (calleeNode) {
        std::string calleeName;
        calleeNode->getFieldStr("identifier", calleeName);
        const std::string key = canon_op(calleeName);
        if (key == "write")   builtin = ::bucle::sem::BuiltinKind::Write;
        if (key == "writeln") builtin = ::bucle::sem::BuiltinKind::WriteLn;
        if (key == "read")    builtin = ::bucle::sem::BuiltinKind::Read;
        if (key == "readln")  builtin = ::bucle::sem::BuiltinKind::ReadLn;
      }
    }

    const bool isWrite   = (builtin == ::bucle::sem::BuiltinKind::Write);
    const bool isWriteln = (builtin == ::bucle::sem::BuiltinKind::WriteLn);

    if (isWrite || isWriteln) {
      for (const auto* argNode : collect_sequence_items(argsHead)) {
        const auto* ty = resolved_type(C_, argNode);
        const std::string typeName = ty ? ty->name : "integer";
        std::string writeFnName;
        if (writeFns.is_object() && writeFns.contains(typeName))
          writeFnName = writeFns[typeName].get<std::string>();
        if (writeFnName.empty()) continue;
        Type* argBirTy = bir_type(C_, ty);
        Function* wfn = ensure_fn(C_, writeFnName, C_.B.typeVoid(), {argBirTy});
        ValueId argV = (C_.val.count(argNode)) ? C_.val[argNode] : kNoValue;
        if (argV == kNoValue) argV = C_.B.const_i64(0);
        (void)C_.B.call(*wfn, {argV}, C_.B.typeVoid());
      }
      if (isWriteln && !newlineFn.empty()) {
        Function* nlfn = ensure_fn(C_, newlineFn, C_.B.typeVoid(), {});
        (void)C_.B.call(*nlfn, {}, C_.B.typeVoid());
      }
      return true;
    }

    if (builtin == ::bucle::sem::BuiltinKind::Read ||
        builtin == ::bucle::sem::BuiltinKind::ReadLn)
      return true;

    const auto* calleeNode = child_field(node, calleeField);
    const auto* sym = resolved_symbol(C_, calleeNode);
    if (!sym) return true;
    auto fnIt = C_.symToFn.find(sym);
    if (fnIt == C_.symToFn.end()) return true;
    std::vector<ValueId> callArgs;
    for (const auto* arg : collect_sequence_items(argsHead)) {
      auto vit = C_.val.find(arg);
      if (vit != C_.val.end()) callArgs.push_back(vit->second);
    }
    (void)C_.B.call_v(*fnIt->second, callArgs, C_.B.typeVoid());
    return true;
  }

  if (op == "alloca_decl_idents") {
    const std::string identsField = args.value("identifiersField", "IDENTIFIERS");
    const auto* identsHead = child_field(node, identsField);
    for (const auto* ident : collect_sequence_items(identsHead)) {
      ensure_slot(C_, resolved_symbol(C_, ident));
    }
    return true;
  }

  if (op == "lower_if") {
    const std::string condField = args.value("conditionField", "CONDITION");
    const std::string thenField = args.value("thenField",      "THEN_BRANCH");
    const std::string elseField = args.value("elseField",      "ELSE_BRANCH");
    const auto* condNode = child_field(node, condField);
    if (C_.lowerExprCallback) C_.lowerExprCallback(condNode);
    ValueId cond = condNode && C_.val.count(condNode) ? C_.val[condNode] : kNoValue;
    if (cond == kNoValue) cond = C_.B.const_i1(false);

    auto* preBB    = C_.B.BB;
    auto& then_bb  = C_.B.createBlock(*C_.currentFn, C_.freshLabel("if.then"));
    auto& merge_bb = C_.B.createBlock(*C_.currentFn, C_.freshLabel("if.merge"));

    const auto* elseNode = child_field(node, elseField);
    BasicBlock* elseBBPtr = nullptr;
    if (elseNode) {
      auto& else_bb = C_.B.createBlock(*C_.currentFn, C_.freshLabel("if.else"));
      elseBBPtr = &else_bb;
    }
    C_.B.positionAtEnd(preBB);
    C_.B.cond_br(cond, then_bb.name, elseBBPtr ? elseBBPtr->name : merge_bb.name);

    C_.B.positionAtEnd(&then_bb);
    const auto* thenNode = child_field(node, thenField);
    if (thenNode && C_.lowerStmtCallback) C_.lowerStmtCallback(thenNode);
    if (!block_has_terminator(C_.B.BB)) C_.B.br(merge_bb.name);

    if (elseBBPtr && elseNode) {
      C_.B.positionAtEnd(elseBBPtr);
      if (C_.lowerStmtCallback) C_.lowerStmtCallback(elseNode);
      if (!block_has_terminator(C_.B.BB)) C_.B.br(merge_bb.name);
    }
    C_.B.positionAtEnd(&merge_bb);
    return true;
  }

  if (op == "lower_while") {
    const std::string condField = args.value("conditionField", "CONDITION");
    const std::string bodyField = args.value("bodyField",      "BODY");
    auto* preBB     = C_.B.BB;
    auto& header_bb = C_.B.createBlock(*C_.currentFn, C_.freshLabel("while.header"));
    auto& body_bb   = C_.B.createBlock(*C_.currentFn, C_.freshLabel("while.body"));
    auto& exit_bb   = C_.B.createBlock(*C_.currentFn, C_.freshLabel("while.exit"));

    C_.B.positionAtEnd(preBB);
    C_.B.br(header_bb.name);

    C_.B.positionAtEnd(&header_bb);
    const auto* condNode = child_field(node, condField);
    if (C_.lowerExprCallback) C_.lowerExprCallback(condNode);
    ValueId cond = condNode && C_.val.count(condNode) ? C_.val[condNode] : kNoValue;
    if (cond == kNoValue) cond = C_.B.const_i1(false);
    C_.B.cond_br(cond, body_bb.name, exit_bb.name);

    C_.B.positionAtEnd(&body_bb);
    C_.loopStack.push_back({&header_bb, &exit_bb});
    const auto* bodyNode = child_field(node, bodyField);
    if (bodyNode && C_.lowerStmtCallback) C_.lowerStmtCallback(bodyNode);
    C_.loopStack.pop_back();
    if (!block_has_terminator(C_.B.BB)) C_.B.br(header_bb.name);

    C_.B.positionAtEnd(&exit_bb);
    return true;
  }

  if (op == "lower_repeat") {
    const std::string bodyField = args.value("bodyField",      "BODY");
    const std::string condField = args.value("conditionField", "CONDITION");
    auto* preBB   = C_.B.BB;
    auto& body_bb = C_.B.createBlock(*C_.currentFn, C_.freshLabel("repeat.body"));
    auto& cond_bb = C_.B.createBlock(*C_.currentFn, C_.freshLabel("repeat.cond"));
    auto& exit_bb = C_.B.createBlock(*C_.currentFn, C_.freshLabel("repeat.exit"));

    C_.B.positionAtEnd(preBB);
    C_.B.br(body_bb.name);

    C_.B.positionAtEnd(&body_bb);
    C_.loopStack.push_back({&cond_bb, &exit_bb});
    const auto* bodyHead = child_field(node, bodyField);
    for (const auto* stmt : collect_sequence_items(bodyHead)) {
      if (C_.lowerStmtCallback) C_.lowerStmtCallback(stmt);
    }
    C_.loopStack.pop_back();
    if (!block_has_terminator(C_.B.BB)) C_.B.br(cond_bb.name);

    C_.B.positionAtEnd(&cond_bb);
    const auto* condNode = child_field(node, condField);
    if (C_.lowerExprCallback) C_.lowerExprCallback(condNode);
    ValueId cond = condNode && C_.val.count(condNode) ? C_.val[condNode] : kNoValue;
    if (cond == kNoValue) cond = C_.B.const_i1(true);
    C_.B.cond_br(cond, exit_bb.name, body_bb.name);

    C_.B.positionAtEnd(&exit_bb);
    return true;
  }

  if (op == "lower_for") {
    const std::string varField     = args.value("varField",       "VARIABLE");
    const std::string initField    = args.value("initField",      "INITIALIZATION");
    const std::string condField    = args.value("conditionField", "CONDITION");
    const std::string bodyField    = args.value("bodyField",      "BODY");
    const std::string stepValField = args.value("stepValueField", "STEP_VALUE");

    const auto* varNode = child_field(node, varField);
    const auto* sym = resolved_symbol(C_, varNode);
    ensure_slot(C_, sym);
    ValueId varSlot = slot_for(C_, sym);
    if (varSlot == kNoValue) return true;
    Type* varType = bir_type(C_, sym ? sym->declaredType : nullptr);

    const auto* stepNode = child_field(node, stepValField);
    double stepVal = 1.0;
    if (stepNode) stepNode->getField("value", stepVal);
    const long long step = (stepVal < 0.0) ? -1LL : 1LL;
    const ICmpPred forPred = (step > 0) ? ICmpPred::SLE : ICmpPred::SGE;

    const auto* initNode = child_field(node, initField);
    if (C_.lowerExprCallback) C_.lowerExprCallback(initNode);
    ValueId initVal = initNode && C_.val.count(initNode) ? C_.val[initNode] : kNoValue;
    if (initVal != kNoValue) C_.B.store_ty(varType, varSlot, initVal);

    auto* preBB     = C_.B.BB;
    auto& header_bb = C_.B.createBlock(*C_.currentFn, C_.freshLabel("for.header"));
    auto& body_bb   = C_.B.createBlock(*C_.currentFn, C_.freshLabel("for.body"));
    auto& step_bb   = C_.B.createBlock(*C_.currentFn, C_.freshLabel("for.step"));
    auto& exit_bb   = C_.B.createBlock(*C_.currentFn, C_.freshLabel("for.exit"));

    C_.B.positionAtEnd(preBB);
    C_.B.br(header_bb.name);

    C_.B.positionAtEnd(&header_bb);
    const auto* condNode = child_field(node, condField);
    if (C_.lowerExprCallback) C_.lowerExprCallback(condNode);
    ValueId boundVal = condNode && C_.val.count(condNode) ? C_.val[condNode] : kNoValue;
    ValueId currI    = C_.B.load_ty(varType, varSlot);
    ValueId cmp = (boundVal != kNoValue) ? C_.B.icmp_i64(forPred, currI, boundVal)
                                         : C_.B.const_i1(false);
    C_.B.cond_br(cmp, body_bb.name, exit_bb.name);

    C_.B.positionAtEnd(&body_bb);
    C_.loopStack.push_back({&step_bb, &exit_bb});
    const auto* bodyNode = child_field(node, bodyField);
    if (bodyNode && C_.lowerStmtCallback) C_.lowerStmtCallback(bodyNode);
    C_.loopStack.pop_back();
    if (!block_has_terminator(C_.B.BB)) C_.B.br(step_bb.name);

    C_.B.positionAtEnd(&step_bb);
    ValueId prevI = C_.B.load_ty(varType, varSlot);
    C_.B.store_ty(varType, varSlot, C_.B.add_i64(prevI, C_.B.const_i64(step)));
    C_.B.br(header_bb.name);

    C_.B.positionAtEnd(&exit_bb);
    return true;
  }

  if (op == "lower_loop_ctrl") {
    const std::string typeField = args.value("typeField", "type");
    if (C_.loopStack.empty()) return true;
    const auto& lctx = C_.loopStack.back();
    std::string ctrlType;
    node.getFieldStr(typeField, ctrlType);
    if (ctrlType == "break" && lctx.exit)
      C_.B.br(lctx.exit->name);
    else if (ctrlType == "continue" && lctx.header)
      C_.B.br(lctx.header->name);
    return true;
  }

  if (op == "lower_case") {
    const std::string valueField     = args.value("valueField",     "VALUE");
    const std::string itemsField     = args.value("caseItemsField", "CASE_ITEMS");
    const std::string selectorsField = args.value("selectorsField", "SELECTORS");
    const std::string stmtField      = args.value("statementField", "STATEMENT");
    const std::string otherwiseField = args.value("otherwiseField", "OTHERWISE");

    const auto* valueNode = child_field(node, valueField);
    if (C_.lowerExprCallback) C_.lowerExprCallback(valueNode);
    ValueId caseVal = valueNode && C_.val.count(valueNode) ? C_.val[valueNode] : kNoValue;
    if (caseVal == kNoValue) return true;

    auto* preBB    = C_.B.BB;
    auto& merge_bb = C_.B.createBlock(*C_.currentFn, C_.freshLabel("case.merge"));

    const auto* otherwiseNode = child_field(node, otherwiseField);
    BasicBlock* otherwiseBB = nullptr;
    if (otherwiseNode) {
      auto& ob = C_.B.createBlock(*C_.currentFn, C_.freshLabel("case.otherwise"));
      otherwiseBB = &ob;
    }
    BasicBlock* finalFT = otherwiseBB ? otherwiseBB : &merge_bb;

    struct ItemEntry { const ::bucle::ast::BaseASTNode* item; BasicBlock* body; };
    std::vector<ItemEntry> entries;
    const auto* caseItemsHead = child_field(node, itemsField);
    for (const auto* ci : collect_sequence_items(caseItemsHead)) {
      auto& bb = C_.B.createBlock(*C_.currentFn, C_.freshLabel("case.body"));
      entries.push_back({ci, &bb});
    }

    struct CheckEntry {
      BasicBlock* checkBB;
      const ::bucle::ast::BaseASTNode* selector;
      BasicBlock* bodyBB;
      BasicBlock* nextBB;
    };
    std::vector<CheckEntry> checks;
    for (const auto& e : entries) {
      const ::bucle::ast::BaseASTNode* selsHead = nullptr;
      e.item->getField(selectorsField, selsHead);
      for (const auto* sel : collect_sequence_items(selsHead)) {
        auto& chk = C_.B.createBlock(*C_.currentFn, C_.freshLabel("case.check"));
        checks.push_back({&chk, sel, e.body, nullptr});
      }
    }
    for (std::size_t i = 0; i < checks.size(); ++i)
      checks[i].nextBB = (i + 1 < checks.size()) ? checks[i + 1].checkBB : finalFT;

    C_.B.positionAtEnd(preBB);
    C_.B.br(checks.empty() ? finalFT->name : checks[0].checkBB->name);

    for (const auto& chk : checks) {
      C_.B.positionAtEnd(chk.checkBB);
      if (C_.lowerExprCallback) C_.lowerExprCallback(chk.selector);
      ValueId selVal = C_.val.count(chk.selector) ? C_.val[chk.selector] : kNoValue;
      if (selVal == kNoValue) { C_.B.br(chk.nextBB->name); continue; }
      C_.B.cond_br(C_.B.icmp_i64(ICmpPred::EQ, caseVal, selVal),
                   chk.bodyBB->name, chk.nextBB->name);
    }
    for (const auto& e : entries) {
      C_.B.positionAtEnd(e.body);
      const ::bucle::ast::BaseASTNode* stmtNode = nullptr;
      e.item->getField(stmtField, stmtNode);
      if (stmtNode && C_.lowerStmtCallback) C_.lowerStmtCallback(stmtNode);
      if (!block_has_terminator(C_.B.BB)) C_.B.br(merge_bb.name);
    }
    if (otherwiseBB && otherwiseNode) {
      C_.B.positionAtEnd(otherwiseBB);
      if (C_.lowerStmtCallback) C_.lowerStmtCallback(otherwiseNode);
      if (!block_has_terminator(C_.B.BB)) C_.B.br(merge_bb.name);
    }
    C_.B.positionAtEnd(&merge_bb);
    return true;
  }

  if (op == "emit_goto") {
    const std::string labelField = args.value("labelField", "LABEL");
    const auto* labelNode = child_field(node, labelField);
    if (!labelNode) return true;
    std::string ident;
    labelNode->getFieldStr("identifier", ident);
    BasicBlock& lbb = label_block(C_, "label." + ident);
    if (!block_has_terminator(C_.B.BB)) C_.B.br(lbb.name);
    return true;
  }

  if (op == "lower_label_entry") {
    const std::string labelField = args.value("labelField",    "LABEL");
    const std::string stmtField  = args.value("statementField","STATEMENT");
    const auto* labelNode = child_field(node, labelField);
    if (!labelNode) return true;
    std::string ident;
    labelNode->getFieldStr("identifier", ident);
    BasicBlock& lbb = label_block(C_, "label." + ident);
    if (!block_has_terminator(C_.B.BB)) C_.B.br(lbb.name);
    C_.B.positionAtEnd(&lbb);
    const auto* stmtNode = child_field(node, stmtField);
    if (stmtNode && C_.lowerStmtCallback) C_.lowerStmtCallback(stmtNode);
    return true;
  }

  // ---- F-3 composite opcodes ----

  if (op == "lower_program") {
    const std::string declsField = args.value("declarationsField", "DECLARATIONS");
    const std::string mainField  = args.value("mainField",         "MAIN");

    Function* mainFn = nullptr;
    for (auto& f : C_.M.funcs) if (f.name == "main") { mainFn = &f; break; }
    if (!mainFn) {
      auto* fnT = C_.B.typeFn(C_.B.typeI32(), {});
      mainFn = &C_.B.createFunction("main", fnT);
      BasicBlock& entry = C_.B.createBlock(*mainFn, "entry");
      C_.B.positionAtEnd(&entry);
      C_.currentFn = mainFn;
    }
    const auto* decls = child_field(node, declsField);
    for (const auto* decl : collect_sequence_items(decls)) {
      if (C_.lowerStmtCallback) C_.lowerStmtCallback(decl);
    }
    const auto* mainNode = child_field(node, mainField);
    if (mainNode && C_.lowerStmtCallback) C_.lowerStmtCallback(mainNode);
    if (!block_has_terminator(C_.B.BB))
      C_.B.ret_i32(C_.B.const_i64(0));
    return true;
  }

  if (op == "lower_routine_decl") {
    const std::string routineKind  = args.value("routineKind",     "Procedure");
    const std::string identField   = args.value("identField",      "IDENT");
    const std::string paramsField  = args.value("parametersField", "PARAMETERS");
    const std::string implField    = args.value("implField",       "IMPLEMENTATION");
    const std::string retTypeField = args.value("returnTypeField", "");
    const bool isFunction = (routineKind == "Function");

    const auto* identNode = child_field(node, identField);
    if (!identNode) return true;
    std::string fnName;
    identNode->getFieldStr("identifier", fnName);
    const auto* sym = resolved_symbol(C_, identNode);

    const ::bucle::sem::Type* retSemTy = nullptr;
    if (isFunction && !retTypeField.empty()) {
      const auto* retNode = child_field(node, retTypeField);
      retSemTy = resolved_type(C_, retNode);
    }
    Type* retBirTy = isFunction ? bir_type(C_, retSemTy) : C_.B.typeVoid();

    const auto* paramsNode = child_field(node, paramsField);
    std::vector<Type*> paramTypes;
    if (paramsNode) {
      const ::bucle::ast::BaseASTNode* paramsSeqHead = nullptr;
      paramsNode->getField("PARAMETERS", paramsSeqHead);
      for (const auto* item : collect_sequence_items(paramsSeqHead)) {
        const ::bucle::ast::BaseASTNode* identsHead = nullptr;
        item->getField("IDENTIFIERS", identsHead);
        for (const auto* ident : collect_sequence_items(identsHead)) {
          const auto* s = resolved_symbol(C_, ident);
          paramTypes.push_back(bir_type(C_, s ? s->declaredType : nullptr));
        }
      }
    }

    Type* fnTy = C_.B.typeFnV(retBirTy, paramTypes);
    Function* fn = nullptr;
    for (auto& f : C_.M.funcs) if (f.name == fnName) { fn = &f; break; }
    if (!fn) fn = &C_.B.createFunction(fnName, fnTy);
    if (sym) C_.symToFn[sym] = fn;

    const auto* impl = child_field(node, implField);
    if (!is_forward_or_external(impl) && fn->blocks.empty())
      lower_subroutine_body(C_, impl, *fn, paramsNode, retSemTy);
    return true;
  }

  // ---- Array element access (E-3) ----

  if (op == "lower_array_access") {
    const std::string varField   = args.value("arrayVarField", "ARRAY_VAR");
    const std::string indexField = args.value("indexField",    "INDEX");
    const std::string roleField  = args.value("roleField",     "role");

    const auto* varNode = child_field(node, varField);
    const auto* sym = varNode ? resolved_symbol(C_, varNode) : nullptr;
    const auto* arrTy = sym ? sym->declaredType : nullptr;

    if (!sym || !arrTy || arrTy->kind != ::bucle::sem::TypeKind::Array
        || !arrTy->elementType) {
      C_.val[&node] = C_.B.const_i64(0);
      return true;
    }

    ensure_slot(C_, sym);
    ValueId basePtr = slot_for(C_, sym);
    if (basePtr == kNoValue) { C_.val[&node] = C_.B.const_i64(0); return true; }

    const auto* indexNode = child_field(node, indexField);
    if (indexNode && C_.lowerExprCallback) C_.lowerExprCallback(indexNode);
    ValueId indexVal = (indexNode && C_.val.count(indexNode))
                       ? C_.val[indexNode] : C_.B.const_i64(0);

    long long low = arrTy->lowBound;
    ValueId offset = (low == 0) ? indexVal
                                 : C_.B.sub_i64(indexVal, C_.B.const_i64(low));

    Type* elemBirTy = bir_type(C_, arrTy->elementType);
    ValueId elemPtr = C_.B.gep(elemBirTy, basePtr, offset);

    std::string role;
    node.getFieldStr(roleField, role);
    if (role == "array_assignment_lhs")
      C_.addr[&node] = elemPtr;
    else
      C_.val[&node] = C_.B.load_ty(elemBirTy, elemPtr);
    return true;
  }

  err_ = "Unimplemented lowering opcode: " + op;
  return false;
}

} // namespace bucle::lower
