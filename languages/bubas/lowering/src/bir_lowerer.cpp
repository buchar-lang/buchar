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
  // Emit alloca in the allocaBlock (entry block) so it dominates all uses.
  auto* savedBB = C.B.BB;
  if (C.allocaBlock) C.B.positionAtEnd(C.allocaBlock);
  ValueId slot = C.B.alloca_ty(C.B.typeF64());
  C.namedSlots[name] = slot;
  if (C.allocaBlock) C.B.positionAtEnd(savedBB);
  return slot;
}

ValueId BirLowererVisitor::ensureStrVarSlot(const std::string& name) {
  auto it = C.strSlots.find(name);
  if (it != C.strSlots.end()) return it->second;
  auto* ptrI8   = C.B.typePtr(C.B.typeI8());
  auto* savedBB = C.B.BB;
  if (C.allocaBlock) C.B.positionAtEnd(C.allocaBlock);
  ValueId slot = C.B.alloca_ty(ptrI8);
  C.B.store_ty(ptrI8, slot, C.B.ptr_null(ptrI8));
  if (C.allocaBlock) C.B.positionAtEnd(savedBB);
  C.strSlots[name] = slot;
  return slot;
}

// ---- Values ----

void BirLowererVisitor::visit(const ::bucle::langs::bubas::ast::NumberASTNode& n) {
  C.val[&n] = C.B.const_f64(n.get_value());
  C.isStr[&n] = false;
}

void BirLowererVisitor::visit(const ::bucle::langs::bubas::ast::StringASTNode& n) {
  auto* ptrI8      = C.B.typePtr(C.B.typeI8());
  auto* fromCstrFn = C.hooks.ensure_string_from_cstr(C.B);
  const std::string& text = n.get_text();
  ValueId cstr  = C.B.const_cstr(text);
  ValueId len   = C.B.const_i64(static_cast<long long>(text.size()));
  C.val[&n]     = C.B.call(*fromCstrFn, {cstr, len}, ptrI8);
  C.isStr[&n]   = true;
}

void BirLowererVisitor::visit(const ::bucle::langs::bubas::ast::IdentifierASTNode& n) {
  // Callee of a user-defined FN call: not a variable; handled by visit(FunctionCallASTNode).
  if (n.get_role() == "function_callee") return;

  const std::string& id = n.get_identifier();

  if (C.arraySlots.count(id)) {
    C.val[&n] = ::bucle::bir::kNoValue;
    return;
  }

  const auto* typeChild = n.get_TYPE();
  std::string typeKind;
  bool isStrVar = typeChild && typeChild->getFieldStr("kind", typeKind) && typeKind == "string";
  if (isStrVar) {
    ValueId slot = ensureStrVarSlot(id);
    if (n.get_role() == "assignment_target") {
      C.addr[&n]  = slot;
      C.isStr[&n] = true;
    } else {
      C.val[&n]   = C.B.load_ty(C.B.typePtr(C.B.typeI8()), slot);
      C.isStr[&n] = true;
    }
  } else {
    ValueId slot = ensureVarSlot(id);
    if (n.get_role() == "assignment_target") {
      C.addr[&n]  = slot;
      C.isStr[&n] = false;
    } else {
      C.val[&n]   = C.B.load_ty(C.B.typeF64(), slot);
      C.isStr[&n] = false;
    }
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
  const auto& op = n.get_oper();
  bool lStr = n.get_LHS() && C.isStr.count(n.get_LHS()) && C.isStr[n.get_LHS()];
  bool rStr = n.get_RHS() && C.isStr.count(n.get_RHS()) && C.isStr[n.get_RHS()];
  if (lStr || rStr) {
    auto* ptrI8 = C.B.typePtr(C.B.typeI8());
    ValueId L = n.get_LHS() && C.val.count(n.get_LHS()) ? C.val[n.get_LHS()] : C.B.const_cstr("");
    ValueId R = n.get_RHS() && C.val.count(n.get_RHS()) ? C.val[n.get_RHS()] : C.B.const_cstr("");
    if (op == "+") {
      auto* concatFn = C.hooks.ensure_string_concat(C.B);
      C.val[&n]   = C.B.call(*concatFn, {L, R}, ptrI8);
      C.isStr[&n] = true;
    } else {
      auto* cmpFn    = C.hooks.ensure_string_cmp(C.B);
      ValueId cmpRes = C.B.call(*cmpFn, {L, R}, C.B.typeF64());
      ValueId zero   = C.B.const_f64(0.0);
      ValueId result;
      if      (op == "=")  result = f64FromBool(C, C.B.fcmp_f64(ICmpPred::EQ,  cmpRes, zero));
      else if (op == "<>") result = f64FromBool(C, C.B.fcmp_f64(ICmpPred::NE,  cmpRes, zero));
      else if (op == "<")  result = f64FromBool(C, C.B.fcmp_f64(ICmpPred::SLT, cmpRes, zero));
      else if (op == "<=") result = f64FromBool(C, C.B.fcmp_f64(ICmpPred::SLE, cmpRes, zero));
      else if (op == ">")  result = f64FromBool(C, C.B.fcmp_f64(ICmpPred::SGT, cmpRes, zero));
      else if (op == ">=") result = f64FromBool(C, C.B.fcmp_f64(ICmpPred::SGE, cmpRes, zero));
      else                 result = C.B.const_f64(0.0);
      C.val[&n]   = result;
      C.isStr[&n] = false;
    }
    return;
  }
  // Numeric path.
  ValueId L = n.get_LHS() && C.val.count(n.get_LHS()) ? C.val[n.get_LHS()] : C.B.const_f64(0.0);
  ValueId R = n.get_RHS() && C.val.count(n.get_RHS()) ? C.val[n.get_RHS()] : C.B.const_f64(0.0);
  if (op == "+") { C.val[&n] = C.B.add_f64(L, R); }
  else if (op == "-") { C.val[&n] = C.B.sub_f64(L, R); }
  else if (op == "*") { C.val[&n] = C.B.mul_f64(L, R); }
  else if (op == "/") { C.val[&n] = C.B.fdiv_f64(L, R); }
  else if (op == "^") {
    Function* pwFn = nullptr;
    for (auto& f : C.M.funcs) if (f.name == "bubas_pow") { pwFn = &f; break; }
    if (!pwFn) pwFn = &C.B.createFunction("bubas_pow", C.B.typeFn(C.B.typeF64(), {C.B.typeF64(), C.B.typeF64()}));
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
  ValueId rhs = n.get_VALUE() && C.val.count(n.get_VALUE()) ? C.val[n.get_VALUE()] : kNoValue;
  if (rhs == kNoValue) return;
  bool isStrTarget = C.isStr.count(n.get_TARGET()) && C.isStr[n.get_TARGET()];
  if (isStrTarget) {
    auto* ptrI8 = C.B.typePtr(C.B.typeI8());
    ValueId oldV = C.B.load_ty(ptrI8, addr);
    C.B.arc_release(oldV);
    C.B.store_ty(ptrI8, addr, rhs);
  } else {
    C.B.store_ty(C.B.typeF64(), addr, rhs);
  }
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
  // Used by the dynamic path (lower_sequence_stmts on ProgramLineASTNode).
  // The hardcoded path handles lines directly inside ProgramBlockASTNode.
  forEachSequenceItem(n.get_STATEMENTS(), [&](const ::bucle::ast::BaseASTNode& stmt) {
    lowerStatement(&stmt);
  });
}

void BirLowererVisitor::visit(const ::bucle::langs::bubas::ast::ProgramBlockASTNode& n) {
  using namespace ::bucle::langs::bubas::ast;

  // Phase 1: collect lines in program order.
  struct LI { long long num; const ProgramLineASTNode* nd; };
  std::vector<LI> lines;
  forEachSequenceItem(n.get_LINES(), [&](const ::bucle::ast::BaseASTNode& item) {
    const auto* line  = dynamic_cast<const ProgramLineASTNode*>(&item);
    const auto* lnNd  = line ? dynamic_cast<const LineNumberASTNode*>(line->get_LINE_NUMBER()) : nullptr;
    if (line && lnNd)
      lines.push_back({static_cast<long long>(lnNd->get_value()), line});
  });
  if (lines.empty()) return;

  // Phase 2: create main() and record entry block.
  Function& F      = ensureMain();
  auto*     entryBB = C.B.BB;

  // Phase 3: state-machine variables in entry.
  C.pcSlot   = C.B.alloca_ty(C.B.typeI64());
  C.gosubStk = C.B.alloca_array(C.B.typeI64(), C.B.const_i64(256));
  C.gosubSp  = C.B.alloca_ty(C.B.typeI64());
  C.B.store_ty(C.B.typeI64(), C.pcSlot,  C.B.const_i64(lines[0].num));
  C.B.store_ty(C.B.typeI64(), C.gosubSp, C.B.const_i64(0));

  // Phase 3.5: FOR/NEXT pre-scan — builder is still at entryBB.
  {
    using namespace ::bucle::langs::bubas::ast;
    struct ForPre { long long bodyLine; };
    std::unordered_map<std::string, ForPre> pending;
    for (size_t i = 0; i < lines.size(); ++i) {
      forEachSequenceItem(lines[i].nd->get_STATEMENTS(),
        [&](const ::bucle::ast::BaseASTNode& stmt) {
          const auto* forNd  = dynamic_cast<const ForStatementASTNode*>(&stmt);
          const auto* nextNd = dynamic_cast<const NextStatementASTNode*>(&stmt);
          if (forNd) {
            const auto* vn = dynamic_cast<const IdentifierASTNode*>(forNd->get_VARIABLE());
            if (!vn) return;
            long long bodyLine = (i + 1 < lines.size()) ? lines[i+1].num : -1LL;
            pending[vn->get_identifier()] = {bodyLine};
          } else if (nextNd) {
            const auto* vn = dynamic_cast<const IdentifierASTNode*>(nextNd->get_VARIABLE());
            if (!vn) return;
            auto pit = pending.find(vn->get_identifier());
            if (pit == pending.end()) return;
            long long postLine = (i + 1 < lines.size()) ? lines[i+1].num : -1LL;
            ::bucle::lower::LoweringContext::ForLoopRecord rec;
            rec.limitSlot = C.B.alloca_ty(C.B.typeF64());
            rec.stepSlot  = C.B.alloca_ty(C.B.typeF64());
            rec.bodyLine  = pit->second.bodyLine;
            rec.postLine  = postLine;
            C.forLoops[vn->get_identifier()] = rec;
            pending.erase(pit);
          }
        });
    }
  }

  // Phase 4: pre-create all blocks.
  auto& dispatchBB = C.B.createBlock(F, "sm_dispatch");
  C.smDispatch = dispatchBB.name;

  std::vector<BasicBlock*> checkBBs;
  for (size_t i = 1; i < lines.size(); ++i)
    checkBBs.push_back(&C.B.createBlock(F, "sm_check" + std::to_string(lines[i].num)));

  auto& doneBB = C.B.createBlock(F, "sm_done");

  std::vector<BasicBlock*> lineBBs;
  for (const auto& li : lines)
    lineBBs.push_back(&C.B.createBlock(F, "sm_line" + std::to_string(li.num)));

  // Phase 5: mark entry as alloca insertion point; branch added after phase 9.
  C.allocaBlock = entryBB;

  // Phase 6: fill dispatch block.
  C.B.positionAtEnd(&dispatchBB);
  {
    ValueId pcV = C.B.load_ty(C.B.typeI64(), C.pcSlot);
    ValueId cmp = C.B.icmp_i64(ICmpPred::EQ, pcV, C.B.const_i64(lines[0].num));
    C.B.cond_br(cmp, lineBBs[0]->name,
                checkBBs.empty() ? doneBB.name : checkBBs[0]->name);
  }

  // Phase 7: fill check blocks.
  for (size_t i = 0; i < checkBBs.size(); ++i) {
    C.B.positionAtEnd(checkBBs[i]);
    ValueId pcV = C.B.load_ty(C.B.typeI64(), C.pcSlot);
    ValueId cmp = C.B.icmp_i64(ICmpPred::EQ, pcV, C.B.const_i64(lines[i+1].num));
    C.B.cond_br(cmp, lineBBs[i+1]->name,
                (i + 1 < checkBBs.size()) ? checkBBs[i+1]->name : doneBB.name);
  }

  // Phase 8: done block.
  C.B.positionAtEnd(&doneBB);
  C.B.ret_i32(C.B.const_i64(0));

  // Phase 9: per-line blocks.
  for (size_t i = 0; i < lines.size(); ++i) {
    C.B.positionAtEnd(lineBBs[i]);
    const long long nextPc = (i + 1 < lines.size()) ? lines[i+1].num : -1LL;
    C.smNextLine = nextPc;
    forEachSequenceItem(lines[i].nd->get_STATEMENTS(), [&](const ::bucle::ast::BaseASTNode& stmt) {
      lowerStatement(&stmt);
    });
    if (!blockHasTerminator(C.B.BB)) {
      if (nextPc >= 0) {
        C.B.store_ty(C.B.typeI64(), C.pcSlot, C.B.const_i64(nextPc));
        C.B.br(dispatchBB.name);
      } else {
        C.B.ret_i32(C.B.const_i64(0));
      }
    }
  }

  // Phase 10: terminate entry block now that all variable allocas have been emitted.
  C.B.positionAtEnd(entryBB);
  C.B.br(dispatchBB.name);
  C.allocaBlock = nullptr;
}

// ---- FOR / NEXT ----

static void birForVacuityBranch(Context& C,
                                ValueId fromVal, ValueId toVal, ValueId stepVal,
                                long long postLine) {
  // Compute comparisons FIRST (builder still in line block), then create target blocks.
  ValueId spos  = C.B.fcmp_f64(ICmpPred::SGT, stepVal, C.B.const_f64(0.0));
  ValueId fgt   = C.B.fcmp_f64(ICmpPred::SGT, fromVal, toVal);
  ValueId sneg  = C.B.fcmp_f64(ICmpPred::SLT, stepVal, C.B.const_f64(0.0));
  ValueId flt   = C.B.fcmp_f64(ICmpPred::SLT, fromVal, toVal);
  ValueId vac   = C.B.or_i64(C.B.and_i64(spos, fgt), C.B.and_i64(sneg, flt));
  auto* preBB   = C.B.BB;
  auto& skipBlk = C.B.createBlock(*C.currentFn, C.freshLabel("for.skip"));
  auto& bodyBlk = C.B.createBlock(*C.currentFn, C.freshLabel("for.body"));
  C.B.positionAtEnd(preBB);
  C.B.cond_br(vac, skipBlk.name, bodyBlk.name);
  C.B.positionAtEnd(&skipBlk);
  C.B.store_ty(C.B.typeI64(), C.pcSlot, C.B.const_i64(postLine));
  C.B.br(C.smDispatch);
  C.B.positionAtEnd(&bodyBlk);
}

void BirLowererVisitor::visit(const ::bucle::langs::bubas::ast::ForStatementASTNode& n) {
  if (!C.currentFn || C.pcSlot == kNoValue) return;
  const auto* varNd = dynamic_cast<const ::bucle::langs::bubas::ast::IdentifierASTNode*>(n.get_VARIABLE());
  if (!varNd) return;
  const std::string& vn = varNd->get_identifier();
  auto it = C.forLoops.find(vn);
  if (it == C.forLoops.end()) return;
  const auto& rec = it->second;

  // Evaluate FROM, TO, STEP.
  lowerExprTree(n.get_FROM());
  ValueId fromVal = n.get_FROM() && C.val.count(n.get_FROM()) ? C.val[n.get_FROM()] : C.B.const_f64(0.0);
  lowerExprTree(n.get_TO());
  ValueId toVal   = n.get_TO()   && C.val.count(n.get_TO())   ? C.val[n.get_TO()]   : C.B.const_f64(0.0);
  ValueId stepVal = C.B.const_f64(1.0);
  if (n.get_STEP()) {
    lowerExprTree(n.get_STEP());
    if (C.val.count(n.get_STEP())) stepVal = C.val[n.get_STEP()];
  }

  // Initialise variable.
  ValueId varSlot = ensureVarSlot(vn);
  C.B.store_ty(C.B.typeF64(), varSlot,       fromVal);
  C.B.store_ty(C.B.typeF64(), rec.limitSlot, toVal);
  C.B.store_ty(C.B.typeF64(), rec.stepSlot,  stepVal);

  if (rec.postLine >= 0)
    birForVacuityBranch(C, fromVal, toVal, stepVal, rec.postLine);
}

void BirLowererVisitor::visit(const ::bucle::langs::bubas::ast::NextStatementASTNode& n) {
  if (!C.currentFn || C.pcSlot == kNoValue) return;
  const auto* varNd = dynamic_cast<const ::bucle::langs::bubas::ast::IdentifierASTNode*>(n.get_VARIABLE());
  if (!varNd) return;
  auto it = C.forLoops.find(varNd->get_identifier());
  if (it == C.forLoops.end()) return;
  const auto& rec  = it->second;
  ValueId varSlot  = ensureVarSlot(varNd->get_identifier());

  // Step the variable.
  ValueId cur  = C.B.load_ty(C.B.typeF64(), varSlot);
  ValueId stp  = C.B.load_ty(C.B.typeF64(), rec.stepSlot);
  ValueId nxt  = C.B.add_f64(cur, stp);
  C.B.store_ty(C.B.typeF64(), varSlot, nxt);

  // Limit check: (step>=0 AND new<=limit) OR (step<0 AND new>=limit).
  ValueId lim  = C.B.load_ty(C.B.typeF64(), rec.limitSlot);
  ValueId spos = C.B.fcmp_f64(ICmpPred::SGE, stp, C.B.const_f64(0.0));
  ValueId nle  = C.B.fcmp_f64(ICmpPred::SLE, nxt, lim);
  ValueId sneg = C.B.fcmp_f64(ICmpPred::SLT, stp, C.B.const_f64(0.0));
  ValueId nge  = C.B.fcmp_f64(ICmpPred::SGE, nxt, lim);
  ValueId cont = C.B.or_i64(C.B.and_i64(spos, nle), C.B.and_i64(sneg, nge));

  auto* preBB   = C.B.BB;
  auto& loopBlk = C.B.createBlock(*C.currentFn, C.freshLabel("next.loop"));
  auto& exitBlk = C.B.createBlock(*C.currentFn, C.freshLabel("next.exit"));
  C.B.positionAtEnd(preBB);
  C.B.cond_br(cont, loopBlk.name, exitBlk.name);
  C.B.positionAtEnd(&loopBlk);
  C.B.store_ty(C.B.typeI64(), C.pcSlot, C.B.const_i64(rec.bodyLine));
  C.B.br(C.smDispatch);
  C.B.positionAtEnd(&exitBlk);
}

void BirLowererVisitor::visit(const ::bucle::langs::bubas::ast::GotoStatementASTNode& n) {
  if (C.pcSlot == kNoValue || C.smDispatch.empty() || blockHasTerminator(C.B.BB)) return;
  const auto* tgt = dynamic_cast<const ::bucle::langs::bubas::ast::LineNumberASTNode*>(n.get_TARGET());
  if (!tgt) return;
  C.B.store_ty(C.B.typeI64(), C.pcSlot,
               C.B.const_i64(static_cast<long long>(tgt->get_value())));
  C.B.br(C.smDispatch);
}

void BirLowererVisitor::visit(const ::bucle::langs::bubas::ast::GosubStatementASTNode& n) {
  if (C.pcSlot == kNoValue || C.smDispatch.empty() || blockHasTerminator(C.B.BB)) return;
  const auto* tgt = dynamic_cast<const ::bucle::langs::bubas::ast::LineNumberASTNode*>(n.get_TARGET());
  if (!tgt) return;
  long long target = static_cast<long long>(tgt->get_value());
  // Push return line onto gosub stack.
  ValueId sp     = C.B.load_ty(C.B.typeI64(), C.gosubSp);
  ValueId stkPtr = C.B.gep(C.B.typeI64(), C.gosubStk, sp);
  C.B.store_ty(C.B.typeI64(), stkPtr, C.B.const_i64(C.smNextLine));
  C.B.store_ty(C.B.typeI64(), C.gosubSp, C.B.add_i64(sp, C.B.const_i64(1)));
  // Jump to target.
  C.B.store_ty(C.B.typeI64(), C.pcSlot, C.B.const_i64(target));
  C.B.br(C.smDispatch);
}

void BirLowererVisitor::visit(const ::bucle::langs::bubas::ast::ReturnStatementASTNode& n) {
  (void)n;
  if (C.pcSlot == kNoValue || C.smDispatch.empty() || blockHasTerminator(C.B.BB)) return;
  // Pop gosub stack.
  ValueId sp     = C.B.load_ty(C.B.typeI64(), C.gosubSp);
  ValueId sp1    = C.B.sub_i64(sp, C.B.const_i64(1));
  C.B.store_ty(C.B.typeI64(), C.gosubSp, sp1);
  ValueId stkPtr = C.B.gep(C.B.typeI64(), C.gosubStk, sp1);
  ValueId retPc  = C.B.load_ty(C.B.typeI64(), stkPtr);
  C.B.store_ty(C.B.typeI64(), C.pcSlot, retPc);
  C.B.br(C.smDispatch);
}

// ---- BIR-5: Arrays ----

void BirLowererVisitor::visit(const ::bucle::langs::bubas::ast::DimStatementASTNode& n) {
  // Resolve array name.
  const auto* identNode =
    dynamic_cast<const ::bucle::langs::bubas::ast::IdentifierASTNode*>(n.get_IDENT());
  if (!identNode) return;
  const std::string& name = identNode->get_identifier();

  // Collect compile-time dimension sizes from the DIMENSIONS chain.
  std::vector<long long> dims;
  forEachSequenceItem(n.get_DIMENSIONS(), [&](const ::bucle::ast::BaseASTNode& item) {
    const auto* numNd = dynamic_cast<const ::bucle::langs::bubas::ast::NumberASTNode*>(&item);
    dims.push_back(numNd ? static_cast<long long>(numNd->get_value()) : 1LL);
  });
  if (dims.empty()) dims.push_back(1LL);

  // Total element count: product of all dimension sizes (1-based, so d1 slots used).
  long long total = 1;
  for (long long d : dims) total *= d;

  // Emit alloca in the entry block so it dominates all uses.
  auto* savedBB = C.B.BB;
  if (C.allocaBlock) C.B.positionAtEnd(C.allocaBlock);
  ValueId base = C.B.alloca_array(C.B.typeF64(), C.B.const_i64(total));
  if (C.allocaBlock) C.B.positionAtEnd(savedBB);

  C.arraySlots[name] = base;
  C.arrayDims [name] = dims;
}

void BirLowererVisitor::visit(const ::bucle::langs::bubas::ast::ArrayAccessASTNode& n) {
  // Get array name from ARRAY_VAR child.
  const auto* varNd =
    dynamic_cast<const ::bucle::langs::bubas::ast::IdentifierASTNode*>(n.get_ARRAY_VAR());
  if (!varNd) return;
  const std::string& name = varNd->get_identifier();

  auto sit = C.arraySlots.find(name);
  auto dit = C.arrayDims .find(name);
  if (sit == C.arraySlots.end() || dit == C.arrayDims.end()) return;

  ValueId base             = sit->second;
  const auto& dims         = dit->second;
  const std::size_t ndims  = dims.size();

  // Collect index values from the INDEX chain (already lowered by post-order).
  std::vector<ValueId> idxVals;
  forEachSequenceItem(n.get_INDEX(), [&](const ::bucle::ast::BaseASTNode& item) {
    ValueId v = C.val.count(&item) ? C.val[&item] : C.B.const_f64(1.0);
    idxVals.push_back(v);
  });

  // Row-major flat index with 1-based → 0-based adjustment.
  // flat = (i0-1)*d1*d2*...*d(N-1) + (i1-1)*d2*...*d(N-1) + ... + (iN-1 - 1)
  ValueId flat = C.B.const_i64(0);
  for (std::size_t k = 0; k < ndims; ++k) {
    // Stride = product of remaining dimension sizes.
    long long stride = 1;
    for (std::size_t j = k + 1; j < ndims; ++j) stride *= dims[j];

    ValueId idx_f64 = (k < idxVals.size()) ? idxVals[k] : C.B.const_f64(1.0);
    // Convert f64 index to i64, adjust to 0-base, multiply by stride.
    ValueId idx_i64 = C.B.fptosi(idx_f64);
    ValueId adj     = C.B.sub_i64(idx_i64, C.B.const_i64(1));
    ValueId contrib = (stride == 1) ? adj : C.B.mul_i64(adj, C.B.const_i64(stride));
    flat = C.B.add_i64(flat, contrib);
  }

  // GEP to the element.
  ValueId elemPtr = C.B.gep(C.B.typeF64(), base, flat);

  // For an assignment target: record the address; the AssignmentASTNode stores into it.
  // For a value: load the f64.
  const std::string& role = n.get_role();
  if (role == "assignment_target") {
    C.addr[&n] = elemPtr;
  } else {
    C.val[&n]   = C.B.load_ty(C.B.typeF64(), elemPtr);
    C.isStr[&n] = false;
  }
}

// ---- BUBAS-5b stubs — real lowering deferred to BIR-6 ----

void BirLowererVisitor::visit(const ::bucle::langs::bubas::ast::StringTypeASTNode&) {
  // Type marker node; no BIR value produced. Inspected via getField("TYPE") at parent.
}

void BirLowererVisitor::visit(const ::bucle::langs::bubas::ast::NumericTypeASTNode&) {
  // Type marker node; no BIR value produced.
}

void BirLowererVisitor::visit(const ::bucle::langs::bubas::ast::StringUnaryFunctionASTNode& n) {
  lowerExprTree(n.get_ARG());
  auto* ptrI8 = C.B.typePtr(C.B.typeI8());
  ValueId argV = n.get_ARG() && C.val.count(n.get_ARG()) ? C.val[n.get_ARG()] : C.B.const_f64(0.0);
  const std::string& name = n.get_name();
  if (name == "CHR") {
    auto* fn = C.hooks.ensure_chr(C.B);
    C.val[&n] = C.B.call(*fn, {argV}, ptrI8);
  } else if (name == "STR") {
    auto* fn = C.hooks.ensure_str_fn(C.B);
    C.val[&n] = C.B.call(*fn, {argV}, ptrI8);
  } else {
    C.val[&n] = C.B.const_cstr("");
  }
  C.isStr[&n] = true;
}

void BirLowererVisitor::visit(const ::bucle::langs::bubas::ast::StringArgNumericFunctionASTNode& n) {
  lowerExprTree(n.get_ARG());
  auto* ptrI8 = C.B.typePtr(C.B.typeI8());
  auto* f64Ty = C.B.typeF64();
  ValueId argV = n.get_ARG() && C.val.count(n.get_ARG()) ? C.val[n.get_ARG()] : C.B.const_cstr("");
  const std::string& name = n.get_name();
  if (name == "CODE") {
    auto* fn = C.hooks.ensure_code(C.B);
    C.val[&n] = C.B.call(*fn, {argV}, f64Ty);
  } else if (name == "VAL") {
    auto* fn = C.hooks.ensure_val(C.B);
    C.val[&n] = C.B.call(*fn, {argV}, f64Ty);
  } else {
    C.val[&n] = C.B.const_f64(0.0);
  }
  C.isStr[&n] = false;
  (void)ptrI8;
}

void BirLowererVisitor::visit(const ::bucle::langs::bubas::ast::StringSliceASTNode& n) {
  // String slice operator. Lowered in BIR-6.
  (void)n;
  C.val[&n]   = C.B.const_cstr("");
  C.isStr[&n] = true;
}

// ---- BIR-7: User-defined functions ----

void BirLowererVisitor::visit(const ::bucle::langs::bubas::ast::FunctionDeclarationASTNode& n) {
  using namespace ::bucle::bir;

  const auto* nameNd = n.get_NAME();
  if (!nameNd) return;
  std::string fnName;
  nameNd->getFieldStr("identifier", fnName);
  if (fnName.empty()) return;

  // Return type from TYPE child of NAME.
  const ::bucle::ast::BaseASTNode* typeChild = nullptr;
  nameNd->getField("TYPE", typeChild);
  std::string typeKind;
  const bool isStrFn = typeChild && typeChild->getFieldStr("kind", typeKind) && typeKind == "string";
  auto* f64Ty = C.B.typeF64();
  auto* ptrI8 = C.B.typePtr(C.B.typeI8());
  auto* retTy = isStrFn ? ptrI8 : f64Ty;

  const std::string birName = "bubas_fn_" + fnName;

  // Idempotent: skip if body already defined.
  for (auto& f : C.M.funcs)
    if (f.name == birName && !f.blocks.empty()) return;

  // Save outer context BEFORE any createBlock/createFunction calls,
  // because createBlock mutates C.B.BB and C.B.F.
  auto*    savedFn         = C.currentFn;
  auto*    savedBB         = C.B.BB;
  auto*    savedAllocaBk   = C.allocaBlock;
  auto     savedNamedSlots = C.namedSlots;
  auto     savedStrSlots   = C.strSlots;

  // Collect parameter names.
  std::vector<std::string> paramNames;
  forEachSequenceItem(n.get_PARAMETERS(), [&](const ::bucle::ast::BaseASTNode& item) {
    std::string pn;
    if (item.getFieldStr("identifier", pn) && !pn.empty())
      paramNames.push_back(pn);
  });

  // Build BIR function type (all parameters are f64).
  std::vector<Type*> paramTys(paramNames.size(), f64Ty);
  auto* fnTy = C.B.typeFnV(retTy, paramTys);

  // Find or create the function.
  Function* fnPtr = nullptr;
  for (auto& f : C.M.funcs)
    if (f.name == birName) { fnPtr = &f; break; }
  if (!fnPtr) fnPtr = &C.B.createFunction(birName, fnTy);
  Function& F = *fnPtr;
  BasicBlock& entry = C.B.createBlock(F, "entry");

  // Enter the new function.
  C.currentFn   = &F;
  C.B.positionAtEnd(&entry);
  C.allocaBlock = &entry;

  // Emit parameter alloca slots; outer variable slots remain visible (copy was taken).
  for (int i = 0; i < static_cast<int>(paramNames.size()); ++i) {
    ValueId slot = C.B.alloca_ty(f64Ty);
    ValueId argV = C.B.arg(i, f64Ty);
    C.B.store_ty(f64Ty, slot, argV);
    C.namedSlots[paramNames[i]] = slot;
  }

  // Lower the body expression post-order.
  lowerExprTree(n.get_BODY());

  ValueId retVal = (n.get_BODY() && C.val.count(n.get_BODY()))
                 ? C.val[n.get_BODY()]
                 : (isStrFn ? C.B.ptr_null(ptrI8) : C.B.const_f64(0.0));

  if (!blockHasTerminator(C.B.BB))
    C.B.ret_val(retTy, retVal);

  // Restore outer context.
  C.currentFn   = savedFn;
  C.B.BB        = savedBB;
  C.allocaBlock = savedAllocaBk;
  C.namedSlots  = std::move(savedNamedSlots);
  C.strSlots    = std::move(savedStrSlots);
}

void BirLowererVisitor::visit(const ::bucle::langs::bubas::ast::FunctionCallASTNode& n) {
  using namespace ::bucle::bir;

  const auto* calleeNd = n.get_CALLEE();
  if (!calleeNd) return;
  std::string fnName;
  calleeNd->getFieldStr("identifier", fnName);
  if (fnName.empty()) return;

  // Return type from TYPE child of CALLEE.
  const ::bucle::ast::BaseASTNode* typeChild = nullptr;
  calleeNd->getField("TYPE", typeChild);
  std::string typeKind;
  const bool isStrResult = typeChild && typeChild->getFieldStr("kind", typeKind) && typeKind == "string";
  auto* retTy = isStrResult
              ? static_cast<Type*>(C.B.typePtr(C.B.typeI8()))
              : static_cast<Type*>(C.B.typeF64());

  const std::string birName = "bubas_fn_" + fnName;

  // Find or forward-declare the BIR function.
  Function* fn = nullptr;
  for (auto& f : C.M.funcs)
    if (f.name == birName) { fn = &f; break; }
  if (!fn) {
    fn = &C.B.createFunction(birName, C.B.typeFnV(retTy, {}));
  }

  // Collect argument values (expressions already evaluated in post-order).
  std::vector<ValueId> argVals;
  forEachSequenceItem(n.get_ARGUMENTS(), [&](const ::bucle::ast::BaseASTNode& item) {
    ValueId v = C.val.count(&item) ? C.val[&item] : C.B.const_f64(0.0);
    argVals.push_back(v);
  });

  C.val[&n]   = C.B.call_v(*fn, argVals, retTy);
  C.isStr[&n] = isStrResult;
}

} // namespace bucle::langs::bubas::lowering
