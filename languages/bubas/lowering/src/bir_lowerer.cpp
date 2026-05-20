// =============================================
// File: languages\bubas\lowering\src\bir_lowerer.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUBAS's Ultrasimple BUCLE Applied Syntax

#include <bucle/langs/bubas/lowering/bir_lowerer.hpp>
#include <bucle/langs/bubas/lowering/postorder.hpp>
#include <bucle/langs/bubas/ast/bubas_strings.hpp>
#include <bucle/compiler/bir/instruction.hpp>

#include <unordered_set>

using namespace ::bucle::bir;

namespace bucle::langs::bubas::lowering {

static bool blockHasTerminator(const BasicBlock* BB) {
  if (!BB || BB->insts.empty()) return false;
  const auto op = BB->insts.back().op;
  return op == Op::Ret || op == Op::Br || op == Op::CondBr;
}

// Converts an i1 BIR value to f64 0.0/1.0 via a conditional branch.
static ValueId f64FromBool(Context& C, ValueId cond) {
  if (!C.currentFn) return C.B.const_f64(0.0);
  auto* preBB  = C.B.BB;
  ValueId slot = C.B.alloca_ty(C.B.typeF64());
  C.B.store_ty(C.B.typeF64(), slot, C.B.const_f64(0.0));
  auto& trueBlk  = C.B.createBlock(*C.currentFn, C.freshLabel("boolconv.true"));
  auto& mergeBlk = C.B.createBlock(*C.currentFn, C.freshLabel("boolconv.merge"));
  C.B.positionAtEnd(preBB);
  C.B.cond_br(cond, trueBlk.name, mergeBlk.name);
  C.B.positionAtEnd(&trueBlk);
  C.B.store_ty(C.B.typeF64(), slot, C.B.const_f64(1.0));
  C.B.br(mergeBlk.name);
  C.B.positionAtEnd(&mergeBlk);
  return C.B.load_ty(C.B.typeF64(), slot);
}

// ---- Helpers ----

void BirLowererVisitor::forEachSequenceItem(
    const ::bucle::ast::BaseASTNode* chain,
    const std::function<void(const ::bucle::ast::BaseASTNode&)>& fn) {
  std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
  const ::bucle::ast::BaseASTNode* cur = chain;
  while (cur && seen.insert(cur).second) {
    const ::bucle::ast::BaseASTNode* item = nullptr;
    const ::bucle::ast::BaseASTNode* next = nullptr;
    (void)cur->getField("ITEM", item);
    (void)cur->getField("NEXT", next);
    if (item) fn(*item);
    cur = next;
  }
}

void BirLowererVisitor::lowerExprTree(const ::bucle::ast::BaseASTNode* expr) {
  if (!expr) return;
  auto order = collectPostOrder(*expr);
  for (const auto* nd : order)
    const_cast<::bucle::ast::BaseASTNode*>(nd)->accept(*this);
}

void BirLowererVisitor::lowerStatement(const ::bucle::ast::BaseASTNode* stmt) {
  if (!stmt) return;
  if (blockHasTerminator(C.B.BB)) return;
  const_cast<::bucle::ast::BaseASTNode*>(stmt)->accept(*this);
}

Function& BirLowererVisitor::ensureMain() {
  for (auto& f : C.M.funcs) if (f.name == "main") return f;
  auto* fnT = C.B.typeFn(C.B.typeI32(), {});
  Function& F = C.B.createFunction("main", fnT);
  BasicBlock& entry = C.B.createBlock(F, "entry");
  C.B.positionAtEnd(&entry);
  C.currentFn = &F;
  return F;
}

ValueId BirLowererVisitor::ensureVarSlot(const std::string& name) {
  auto it = C.namedSlots.find(name);
  if (it != C.namedSlots.end()) return it->second;
  ValueId slot = C.B.alloca_ty(C.B.typeF64());
  C.namedSlots[name] = slot;
  return slot;
}

// ---- Values ----

void BirLowererVisitor::visit(const ::bucle::langs::bubas::ast::NumberASTNode& n) {
  C.val[&n] = C.B.const_f64(n.get_value());
  C.isStr[&n] = false;
}

void BirLowererVisitor::visit(const ::bucle::langs::bubas::ast::StringASTNode& n) {
  C.val[&n] = C.B.const_cstr(n.get_text());
  C.isStr[&n] = true;
}

void BirLowererVisitor::visit(const ::bucle::langs::bubas::ast::IdentifierASTNode& n) {
  ValueId slot = ensureVarSlot(n.get_identifier());
  if (n.get_role() == "assignment_target") {
    C.addr[&n] = slot;
  } else {
    C.val[&n]  = C.B.load_ty(C.B.typeF64(), slot);
    C.isStr[&n] = false;
  }
}

// ---- Arithmetic ----

void BirLowererVisitor::visit(const ::bucle::langs::bubas::ast::UnaryOperatorASTNode& n) {
  const auto& op = n.get_oper();
  const auto* operand = n.get_OPERAND();
  ValueId v = (operand && C.val.count(operand)) ? C.val[operand] : C.B.const_f64(0.0);
  if (op == "-") {
    C.val[&n] = C.B.sub_f64(C.B.const_f64(0.0), v);
  } else if (op == "not") {
    C.val[&n] = f64FromBool(C, C.B.fcmp_f64(ICmpPred::EQ, v, C.B.const_f64(0.0)));
  } else {
    C.val[&n] = v; // '+': pass-through
  }
  C.isStr[&n] = false;
}

void BirLowererVisitor::visit(const ::bucle::langs::bubas::ast::BinaryOperatorASTNode& n) {
  const auto& op  = n.get_oper();
  ValueId L = n.get_LHS() && C.val.count(n.get_LHS()) ? C.val[n.get_LHS()] : C.B.const_f64(0.0);
  ValueId R = n.get_RHS() && C.val.count(n.get_RHS()) ? C.val[n.get_RHS()] : C.B.const_f64(0.0);
  if (op == "+") { C.val[&n] = C.B.add_f64(L, R); }
  else if (op == "-") { C.val[&n] = C.B.sub_f64(L, R); }
  else if (op == "*") { C.val[&n] = C.B.mul_f64(L, R); }
  else if (op == "/") { C.val[&n] = C.B.fdiv_f64(L, R); }
  else if (op == "^") {
    // Needs bubas_pow(double,double)->double in the runtime
    auto* powFnT = C.B.typeFn(C.B.typeF64(), {C.B.typeF64(), C.B.typeF64()});
    Function* pwFn = nullptr;
    for (auto& f : C.M.funcs) if (f.name == "bubas_pow") { pwFn = &f; break; }
    if (!pwFn) pwFn = &C.B.createFunction("bubas_pow", powFnT);
    C.val[&n] = C.B.call(*pwFn, {L, R}, C.B.typeF64());
  }
  else if (op == "=")  { C.val[&n] = f64FromBool(C, C.B.fcmp_f64(ICmpPred::EQ,  L, R)); }
  else if (op == "<>") { C.val[&n] = f64FromBool(C, C.B.fcmp_f64(ICmpPred::NE,  L, R)); }
  else if (op == "<")  { C.val[&n] = f64FromBool(C, C.B.fcmp_f64(ICmpPred::SLT, L, R)); }
  else if (op == "<=") { C.val[&n] = f64FromBool(C, C.B.fcmp_f64(ICmpPred::SLE, L, R)); }
  else if (op == ">")  { C.val[&n] = f64FromBool(C, C.B.fcmp_f64(ICmpPred::SGT, L, R)); }
  else if (op == ">=") { C.val[&n] = f64FromBool(C, C.B.fcmp_f64(ICmpPred::SGE, L, R)); }
  else if (op == "and") {
    ValueId li = C.B.fcmp_f64(ICmpPred::NE, L, C.B.const_f64(0.0));
    ValueId ri = C.B.fcmp_f64(ICmpPred::NE, R, C.B.const_f64(0.0));
    C.val[&n] = f64FromBool(C, C.B.and_i64(li, ri));
  } else if (op == "or") {
    ValueId li = C.B.fcmp_f64(ICmpPred::NE, L, C.B.const_f64(0.0));
    ValueId ri = C.B.fcmp_f64(ICmpPred::NE, R, C.B.const_f64(0.0));
    C.val[&n] = f64FromBool(C, C.B.or_i64(li, ri));
  } else {
    C.val[&n] = C.B.const_f64(0.0);
  }
  C.isStr[&n] = false;
}

// ---- Statements ----

void BirLowererVisitor::visit(const ::bucle::langs::bubas::ast::AssignmentASTNode& n) {
  lowerExprTree(n.get_VALUE());
  lowerExprTree(n.get_TARGET());
  ValueId addr = C.addr.count(n.get_TARGET()) ? C.addr[n.get_TARGET()] : kNoValue;
  if (addr == kNoValue) return;
  ValueId rhs  = n.get_VALUE() && C.val.count(n.get_VALUE()) ? C.val[n.get_VALUE()] : kNoValue;
  if (rhs == kNoValue) return;
  C.B.store_ty(C.B.typeF64(), addr, rhs);
}

void BirLowererVisitor::visit(const ::bucle::langs::bubas::ast::PrintStatementASTNode& n) {
  auto* fnNum = C.hooks.ensure_print_number(C.B);
  auto* fnStr = C.hooks.ensure_print_string(C.B);
  auto* fnNl  = C.hooks.ensure_print_newline(C.B);
  auto* fnTab = C.hooks.ensure_print_tab(C.B);
  auto* voidTy = C.B.typeVoid();

  bool lastWasSep = false;
  forEachSequenceItem(n.get_SEQUENCE(), [&](const ::bucle::ast::BaseASTNode& item) {
    // PrintExpressionItemASTNode has EXPRESSION child; PrintSeparatorItemASTNode has separator scalar
    const ::bucle::ast::BaseASTNode* exprChild = nullptr;
    if (item.getField("EXPRESSION", exprChild) && exprChild) {
      lowerExprTree(exprChild);
      ValueId val = C.val.count(exprChild) ? C.val[exprChild] : kNoValue;
      bool isStr = C.isStr.count(exprChild) && C.isStr[exprChild];
      if (isStr) {
        if (val == kNoValue) val = C.B.const_cstr("");
        (void)C.B.call(*fnStr, {val}, voidTy);
      } else {
        if (val == kNoValue) val = C.B.const_f64(0.0);
        (void)C.B.call(*fnNum, {val}, voidTy);
      }
      lastWasSep = false;
    } else {
      std::string sep;
      item.getFieldStr("separator", sep);
      if (sep == "comma") (void)C.B.call(*fnTab, {}, voidTy);
      // "semicolon": silent
      lastWasSep = true;
    }
  });

  if (!lastWasSep) (void)C.B.call(*fnNl, {}, voidTy);
}

void BirLowererVisitor::visit(const ::bucle::langs::bubas::ast::IfStatementASTNode& n) {
  if (!C.currentFn) return;
  lowerExprTree(n.get_CONDITION());
  ValueId condF64 = n.get_CONDITION() && C.val.count(n.get_CONDITION())
                  ? C.val[n.get_CONDITION()] : C.B.const_f64(0.0);
  ValueId cond_i1 = C.B.fcmp_f64(ICmpPred::NE, condF64, C.B.const_f64(0.0));
  auto* preBB    = C.B.BB;
  auto& then_bb  = C.B.createBlock(*C.currentFn, C.freshLabel("if.then"));
  auto& merge_bb = C.B.createBlock(*C.currentFn, C.freshLabel("if.merge"));
  C.B.positionAtEnd(preBB);
  C.B.cond_br(cond_i1, then_bb.name, merge_bb.name);
  C.B.positionAtEnd(&then_bb);
  forEachSequenceItem(n.get_THEN_BRANCH(), [&](const ::bucle::ast::BaseASTNode& stmt) {
    lowerStatement(&stmt);
  });
  if (!blockHasTerminator(C.B.BB)) C.B.br(merge_bb.name);
  C.B.positionAtEnd(&merge_bb);
}

void BirLowererVisitor::visit(const ::bucle::langs::bubas::ast::StopStatementASTNode& n) {
  (void)n;
  if (!blockHasTerminator(C.B.BB))
    C.B.ret_i32(C.B.const_i64(0));
}

void BirLowererVisitor::visit(const ::bucle::langs::bubas::ast::ProgramLineASTNode& n) {
  forEachSequenceItem(n.get_STATEMENTS(), [&](const ::bucle::ast::BaseASTNode& stmt) {
    lowerStatement(&stmt);
  });
}

void BirLowererVisitor::visit(const ::bucle::langs::bubas::ast::ProgramBlockASTNode& n) {
  ensureMain();
  forEachSequenceItem(n.get_LINES(), [&](const ::bucle::ast::BaseASTNode& line) {
    lowerStatement(&line);
  });
  if (!blockHasTerminator(C.B.BB))
    C.B.ret_i32(C.B.const_i64(0));
}

} // namespace bucle::langs::bubas::lowering
