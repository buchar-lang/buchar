// =============================================
// File: languages\bubas\lowering\src\bubas_lower_ops.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUBAS's Ultrasimple BUCLE Applied Syntax

#include <bucle/langs/bubas/lowering/bubas_lower_ops.hpp>

#include <bucle/langs/bubas/ast/bubas_values.hpp>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/ast_node_factory.hpp>
#include <bucle/compiler/bir/instruction.hpp>
#include <bucle/compiler/bir/module.hpp>
#include <bucle/compiler/lowering/context.hpp>

#include <algorithm>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>

using namespace bucle::bir;

namespace bucle::langs::bubas::lowering::ops {
namespace {

// ============================================================
// Private helpers — mirrors of the helpers in lower_ops.cpp
// ============================================================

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

static bool block_has_terminator(const BasicBlock* BB) {
  if (!BB || BB->insts.empty()) return false;
  const auto op = BB->insts.back().op;
  return op == Op::Ret || op == Op::Br || op == Op::CondBr;
}

static Function* ensure_fn(::bucle::lower::LoweringContext& C, const std::string& name,
                            Type* ret, std::initializer_list<Type*> params) {
  for (auto& f : C.M.funcs) if (f.name == name) return &f;
  return &C.B.createFunction(name, C.B.typeFn(ret, params));
}

// Converts an i1 BIR value to a f64 0.0/1.0 via a conditional branch.
// Hoist alloca to entry block so LLVM mem2reg can promote it — same pattern
// as impl_load_f64_var; prevents unbounded stack growth in loop bodies.
static ValueId f64_from_bool(Context& C, ValueId cond) {
  if (!C.currentFn) return C.B.const_f64(0.0);
  auto* preBB   = C.B.BB;
  auto* savedBB = C.B.BB;
  if (C.allocaBlock) C.B.positionAtEnd(C.allocaBlock);
  ValueId slot = C.B.alloca_ty(C.B.typeF64());
  if (C.allocaBlock) C.B.positionAtEnd(savedBB);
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

static void for_vacuity_branch(Context& C,
                               ValueId fromVal, ValueId toVal, ValueId stepVal,
                               long long postLine) {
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

} // namespace

// ============================================================
// FOR / NEXT state-machine opcodes
// ============================================================

void impl_lower_sm_for(Context& C,
                        const ::bucle::ast::BaseASTNode& node,
                        const std::string& varField,
                        const std::string& fromField,
                        const std::string& toField,
                        const std::string& stepField) {
  if (!C.currentFn || C.pcSlot == kNoValue) return;
  const auto* varNd = child_field(node, varField);
  if (!varNd) return;
  std::string varName; varNd->getFieldStr("identifier", varName);
  auto it = C.forLoops.find(varName);
  if (it == C.forLoops.end()) return;
  const auto& rec = it->second;

  auto eval = [&](const std::string& field) -> ValueId {
    const auto* nd = child_field(node, field);
    if (!nd) return kNoValue;
    if (C.lowerExprCallback) C.lowerExprCallback(nd);
    return C.val.count(nd) ? C.val[nd] : kNoValue;
  };
  ValueId fromVal = eval(fromField);
  if (fromVal == kNoValue) fromVal = C.B.const_f64(0.0);
  ValueId toVal   = eval(toField);
  if (toVal   == kNoValue) toVal   = C.B.const_f64(0.0);
  ValueId stepVal = eval(stepField);
  if (stepVal == kNoValue) stepVal = C.B.const_f64(1.0);

  ValueId varSlot = kNoValue;
  {
    auto vi = C.namedSlots.find(varName);
    if (vi != C.namedSlots.end()) {
      varSlot = vi->second;
    } else {
      auto* savedBB = C.B.BB;
      if (C.allocaBlock) C.B.positionAtEnd(C.allocaBlock);
      varSlot = C.B.alloca_ty(C.B.typeF64());
      C.namedSlots[varName] = varSlot;
      if (C.allocaBlock) C.B.positionAtEnd(savedBB);
    }
  }
  C.B.store_ty(C.B.typeF64(), varSlot,       fromVal);
  C.B.store_ty(C.B.typeF64(), rec.limitSlot, toVal);
  C.B.store_ty(C.B.typeF64(), rec.stepSlot,  stepVal);

  if (rec.postLine >= 0)
    for_vacuity_branch(C, fromVal, toVal, stepVal, rec.postLine);
}

void impl_lower_sm_next(Context& C,
                         const ::bucle::ast::BaseASTNode& node,
                         const std::string& varField) {
  if (!C.currentFn || C.pcSlot == kNoValue) return;
  const auto* varNd = child_field(node, varField);
  if (!varNd) return;
  std::string varName; varNd->getFieldStr("identifier", varName);
  auto it = C.forLoops.find(varName);
  if (it == C.forLoops.end()) {
    if (!block_has_terminator(C.B.BB)) {
      Function* errFn = ensure_fn(C, "bubas_error", C.B.typeVoid(), {C.B.typeI64()});
      (void)C.B.call(*errFn, {C.B.const_i64(1)}, C.B.typeVoid());
      C.B.ret_i32(C.B.const_i64(1));
    }
    return;
  }
  const auto& rec = it->second;
  auto vi = C.namedSlots.find(varName);
  if (vi == C.namedSlots.end()) return;
  ValueId varSlot = vi->second;

  ValueId cur  = C.B.load_ty(C.B.typeF64(), varSlot);
  ValueId stp  = C.B.load_ty(C.B.typeF64(), rec.stepSlot);
  ValueId nxt  = C.B.add_f64(cur, stp);
  C.B.store_ty(C.B.typeF64(), varSlot, nxt);

  ValueId lim      = C.B.load_ty(C.B.typeF64(), rec.limitSlot);
  ValueId spos     = C.B.fcmp_f64(ICmpPred::SGE, stp, C.B.const_f64(0.0));
  ValueId nle      = C.B.fcmp_f64(ICmpPred::SLE, nxt, lim);
  ValueId sneg     = C.B.fcmp_f64(ICmpPred::SLT, stp, C.B.const_f64(0.0));
  ValueId nge      = C.B.fcmp_f64(ICmpPred::SGE, nxt, lim);
  ValueId cont     = C.B.or_i64(C.B.and_i64(spos, nle), C.B.and_i64(sneg, nge));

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

// ============================================================
// GOTO-style state-machine opcodes
// ============================================================

void impl_lower_sm_program(Context& C,
                            const ::bucle::ast::BaseASTNode& node,
                            const std::string& linesField) {
  struct LI { long long num; const ::bucle::ast::BaseASTNode* nd; };
  std::vector<LI> lines;
  const auto* linesHead = child_field(node, linesField);
  for (const auto* lineNd : collect_sequence_items(linesHead)) {
    const auto* lnNd = child_field(*lineNd, "LINE_NUMBER");
    double d = 0.0;
    if (lnNd) lnNd->getField("value", d);
    lines.push_back({static_cast<long long>(d), lineNd});
  }
  if (lines.empty()) return;

  Function* mainFn = nullptr;
  for (auto& f : C.M.funcs) if (f.name == "main") { mainFn = &f; break; }
  if (!mainFn) {
    auto* fnT = C.B.typeFn(C.B.typeI32(), {});
    mainFn = &C.B.createFunction("main", fnT);
    BasicBlock& entry = C.B.createBlock(*mainFn, "entry");
    C.B.positionAtEnd(&entry);
    C.currentFn = mainFn;
  }
  auto* entryBB = C.B.BB;

  C.pcSlot   = C.B.alloca_ty(C.B.typeI64());
  C.gosubStk = C.B.alloca_array(C.B.typeI64(), C.B.const_i64(256));
  C.gosubSp  = C.B.alloca_ty(C.B.typeI64());
  C.B.store_ty(C.B.typeI64(), C.pcSlot,  C.B.const_i64(lines[0].num));
  C.B.store_ty(C.B.typeI64(), C.gosubSp, C.B.const_i64(0));
  {
    Function* rngFn = ensure_fn(C, "bubas_rng_init", C.B.typeVoid(), {});
    (void)C.B.call(*rngFn, {}, C.B.typeVoid());
  }

  // FOR/NEXT pre-scan — allocas land in entry block.
  {
    struct ForPre { long long bodyLine; };
    std::unordered_map<std::string, ForPre> pending;
    for (std::size_t i = 0; i < lines.size(); ++i) {
      const auto* stmts = child_field(*lines[i].nd, "STATEMENTS");
      for (const auto* stmt : collect_sequence_items(stmts)) {
        const auto* varNd = child_field(*stmt, "VARIABLE");
        if (!varNd) continue;
        std::string vn; varNd->getFieldStr("identifier", vn);
        if (vn.empty()) continue;
        if (child_field(*stmt, "FROM")) {
          long long bodyLine = (i + 1 < lines.size()) ? lines[i+1].num : -1LL;
          pending[vn] = {bodyLine};
        } else {
          auto pit = pending.find(vn);
          if (pit == pending.end()) continue;
          long long postLine = (i + 1 < lines.size()) ? lines[i+1].num : -1LL;
          Context::ForLoopRecord rec;
          rec.limitSlot = C.B.alloca_ty(C.B.typeF64());
          rec.stepSlot  = C.B.alloca_ty(C.B.typeF64());
          rec.bodyLine  = pit->second.bodyLine;
          rec.postLine  = postLine;
          C.forLoops[vn] = rec;
          pending.erase(pit);
        }
      }
    }
  }

  auto& dispatchBB = C.B.createBlock(*mainFn, "sm_dispatch");
  C.smDispatch = dispatchBB.name;

  std::vector<BasicBlock*> checkBBs;
  for (std::size_t i = 1; i < lines.size(); ++i)
    checkBBs.push_back(&C.B.createBlock(*mainFn,
        "sm_check" + std::to_string(lines[i].num)));

  auto& doneBB = C.B.createBlock(*mainFn, "sm_done");

  std::vector<BasicBlock*> lineBBs;
  for (const auto& li : lines)
    lineBBs.push_back(&C.B.createBlock(*mainFn,
        "sm_line" + std::to_string(li.num)));

  C.allocaBlock = entryBB;

  C.B.positionAtEnd(&dispatchBB);
  {
    ValueId pcV = C.B.load_ty(C.B.typeI64(), C.pcSlot);
    ValueId cmp = C.B.icmp_i64(ICmpPred::EQ, pcV, C.B.const_i64(lines[0].num));
    const std::string& nxt = checkBBs.empty() ? doneBB.name : checkBBs[0]->name;
    C.B.cond_br(cmp, lineBBs[0]->name, nxt);
  }

  for (std::size_t i = 0; i < checkBBs.size(); ++i) {
    C.B.positionAtEnd(checkBBs[i]);
    ValueId pcV = C.B.load_ty(C.B.typeI64(), C.pcSlot);
    ValueId cmp = C.B.icmp_i64(ICmpPred::EQ, pcV, C.B.const_i64(lines[i+1].num));
    const std::string& nxt = (i + 1 < checkBBs.size())
                           ? checkBBs[i+1]->name : doneBB.name;
    C.B.cond_br(cmp, lineBBs[i+1]->name, nxt);
  }

  C.B.positionAtEnd(&doneBB);
  if (!block_has_terminator(C.B.BB))
    C.B.ret_i32(C.B.const_i64(0));

  for (std::size_t i = 0; i < lines.size(); ++i) {
    C.B.positionAtEnd(lineBBs[i]);
    const long long nextPc = (i + 1 < lines.size()) ? lines[i+1].num : -1LL;
    C.smNextLine = nextPc;
    if (C.lowerStmtCallback) C.lowerStmtCallback(lines[i].nd);
    if (!block_has_terminator(C.B.BB)) {
      if (nextPc >= 0) {
        C.B.store_ty(C.B.typeI64(), C.pcSlot, C.B.const_i64(nextPc));
        C.B.br(dispatchBB.name);
      } else {
        C.B.ret_i32(C.B.const_i64(0));
      }
    }
  }

  C.B.positionAtEnd(entryBB);
  C.B.br(dispatchBB.name);
  C.allocaBlock = nullptr;
}

void impl_lower_sm_goto(Context& C,
                         const ::bucle::ast::BaseASTNode& node,
                         const std::string& targetField) {
  if (C.pcSlot == kNoValue || C.smDispatch.empty()) return;
  const auto* targetNd = child_field(node, targetField);
  if (!targetNd || block_has_terminator(C.B.BB)) return;
  double d = 0.0; targetNd->getField("value", d);
  C.B.store_ty(C.B.typeI64(), C.pcSlot, C.B.const_i64(static_cast<long long>(d)));
  C.B.br(C.smDispatch);
}

void impl_lower_sm_gosub(Context& C,
                          const ::bucle::ast::BaseASTNode& node,
                          const std::string& targetField) {
  if (C.pcSlot == kNoValue || C.smDispatch.empty()) return;
  const auto* targetNd = child_field(node, targetField);
  if (!targetNd || block_has_terminator(C.B.BB)) return;
  double d = 0.0; targetNd->getField("value", d);
  long long target = static_cast<long long>(d);
  ValueId sp     = C.B.load_ty(C.B.typeI64(), C.gosubSp);
  ValueId stkPtr = C.B.gep(C.B.typeI64(), C.gosubStk, sp);
  C.B.store_ty(C.B.typeI64(), stkPtr, C.B.const_i64(C.smNextLine));
  C.B.store_ty(C.B.typeI64(), C.gosubSp, C.B.add_i64(sp, C.B.const_i64(1)));
  C.B.store_ty(C.B.typeI64(), C.pcSlot, C.B.const_i64(target));
  C.B.br(C.smDispatch);
}

void impl_lower_sm_return(Context& C,
                           const ::bucle::ast::BaseASTNode& node) {
  (void)node;
  if (!C.currentFn || C.pcSlot == kNoValue || C.smDispatch.empty() || block_has_terminator(C.B.BB)) return;
  ValueId sp0         = C.B.load_ty(C.B.typeI64(), C.gosubSp);
  ValueId isUnderflow = C.B.icmp_i64(ICmpPred::EQ, sp0, C.B.const_i64(0));
  auto*   preBB2      = C.B.BB;
  auto&   errBB       = C.B.createBlock(*C.currentFn, C.freshLabel("return.underflow"));
  auto&   popBB       = C.B.createBlock(*C.currentFn, C.freshLabel("return.pop"));
  C.B.positionAtEnd(preBB2);
  C.B.cond_br(isUnderflow, errBB.name, popBB.name);

  C.B.positionAtEnd(&errBB);
  Function* errFn = ensure_fn(C, "bubas_error", C.B.typeVoid(), {C.B.typeI64()});
  (void)C.B.call(*errFn, {C.B.const_i64(7)}, C.B.typeVoid());
  C.B.ret_i32(C.B.const_i64(1));

  C.B.positionAtEnd(&popBB);
  ValueId sp     = C.B.load_ty(C.B.typeI64(), C.gosubSp);
  ValueId sp1    = C.B.sub_i64(sp, C.B.const_i64(1));
  C.B.store_ty(C.B.typeI64(), C.gosubSp, sp1);
  ValueId stkPtr = C.B.gep(C.B.typeI64(), C.gosubStk, sp1);
  ValueId retPc  = C.B.load_ty(C.B.typeI64(), stkPtr);
  C.B.store_ty(C.B.typeI64(), C.pcSlot, retPc);
  C.B.br(C.smDispatch);
}

// ============================================================
// BASIC control flow
// ============================================================

void impl_lower_basic_if(Context& C,
                          const ::bucle::ast::BaseASTNode& node,
                          const std::string& conditionField,
                          const std::string& thenField) {
  if (!C.currentFn) return;
  const auto* condNode = child_field(node, conditionField);
  if (!condNode) return;
  if (C.lowerExprCallback) C.lowerExprCallback(condNode);
  ValueId condF64 = C.val.count(condNode) ? C.val[condNode] : C.B.const_f64(0.0);
  ValueId cond_i1 = C.B.fcmp_f64(ICmpPred::NE, condF64, C.B.const_f64(0.0));
  auto* preBB    = C.B.BB;
  auto& then_bb  = C.B.createBlock(*C.currentFn, C.freshLabel("if.then"));
  auto& merge_bb = C.B.createBlock(*C.currentFn, C.freshLabel("if.merge"));
  C.B.positionAtEnd(preBB);
  C.B.cond_br(cond_i1, then_bb.name, merge_bb.name);
  C.B.positionAtEnd(&then_bb);
  const auto* thenSeq = child_field(node, thenField);
  for (const auto* stmt : collect_sequence_items(thenSeq))
    if (C.lowerStmtCallback) C.lowerStmtCallback(stmt);
  if (!block_has_terminator(C.B.BB)) C.B.br(merge_bb.name);
  C.B.positionAtEnd(&merge_bb);
}

// ============================================================
// Raw string / f64 expression opcodes
// ============================================================

void impl_emit_raw_cstr(Context& C,
                         const ::bucle::ast::BaseASTNode& node,
                         const std::string& fieldName) {
  std::string text;
  if (!fieldName.empty()) node.getFieldStr(fieldName, text);
  C.val[&node] = C.B.const_cstr(text);
}

void impl_emit_f64_const(Context& C,
                          const ::bucle::ast::BaseASTNode& node,
                          const std::string& valueField) {
  double d = 0.0;
  node.getField(valueField, d);
  C.val[&node] = C.B.const_f64(d);
}

void impl_emit_f64_unary(Context& C,
                          const ::bucle::ast::BaseASTNode& node,
                          const std::string& operField,
                          const std::string& operandField) {
  std::string oper;
  node.getFieldStr(operField, oper);
  const auto* operand = child_field(node, operandField);
  ValueId v = (operand && C.val.count(operand)) ? C.val[operand] : C.B.const_f64(0.0);
  if (oper == "-") {
    C.val[&node] = C.B.sub_f64(C.B.const_f64(-0.0), v);  // IEEE negation
  } else if (oper == "not") {
    ValueId cond = C.B.fcmp_f64(ICmpPred::EQ, v, C.B.const_f64(0.0));
    C.val[&node] = f64_from_bool(C, cond);
  } else {
    C.val[&node] = v;
  }
}

void impl_emit_f64_binary(Context& C,
                           const ::bucle::ast::BaseASTNode& node,
                           const std::string& operField,
                           const std::string& lhsField,
                           const std::string& rhsField) {
  std::string oper;
  node.getFieldStr(operField, oper);
  const auto* lhsNode = child_field(node, lhsField);
  const auto* rhsNode = child_field(node, rhsField);
  ValueId L = (lhsNode && C.val.count(lhsNode)) ? C.val[lhsNode] : C.B.const_f64(0.0);
  ValueId R = (rhsNode && C.val.count(rhsNode)) ? C.val[rhsNode] : C.B.const_f64(0.0);
  if (oper == "+") { C.val[&node] = C.B.add_f64(L, R); return; }
  if (oper == "-") { C.val[&node] = C.B.sub_f64(L, R); return; }
  if (oper == "*") { C.val[&node] = C.B.mul_f64(L, R); return; }
  if (oper == "/") { C.val[&node] = C.B.fdiv_f64(L, R); return; }
  if (oper == "^") {
    Function* powFn = ensure_fn(C, "bubas_pow", C.B.typeF64(),
                                {C.B.typeF64(), C.B.typeF64()});
    C.val[&node] = C.B.call(*powFn, {L, R}, C.B.typeF64());
    return;
  }
  if (oper == "=")  { C.val[&node] = f64_from_bool(C, C.B.fcmp_f64(ICmpPred::EQ,  L, R)); return; }
  if (oper == "<>") { C.val[&node] = f64_from_bool(C, C.B.fcmp_f64(ICmpPred::NE,  L, R)); return; }
  if (oper == "<")  { C.val[&node] = f64_from_bool(C, C.B.fcmp_f64(ICmpPred::SLT, L, R)); return; }
  if (oper == "<=") { C.val[&node] = f64_from_bool(C, C.B.fcmp_f64(ICmpPred::SLE, L, R)); return; }
  if (oper == ">")  { C.val[&node] = f64_from_bool(C, C.B.fcmp_f64(ICmpPred::SGT, L, R)); return; }
  if (oper == ">=") { C.val[&node] = f64_from_bool(C, C.B.fcmp_f64(ICmpPred::SGE, L, R)); return; }
  if (oper == "and") {
    ValueId li = C.B.fcmp_f64(ICmpPred::NE, L, C.B.const_f64(0.0));
    ValueId ri = C.B.fcmp_f64(ICmpPred::NE, R, C.B.const_f64(0.0));
    C.val[&node] = f64_from_bool(C, C.B.and_i64(li, ri));
    return;
  }
  if (oper == "or") {
    ValueId li = C.B.fcmp_f64(ICmpPred::NE, L, C.B.const_f64(0.0));
    ValueId ri = C.B.fcmp_f64(ICmpPred::NE, R, C.B.const_f64(0.0));
    C.val[&node] = f64_from_bool(C, C.B.or_i64(li, ri));
    return;
  }
  C.val[&node] = C.B.const_f64(0.0);
}

void impl_load_f64_var(Context& C,
                        const ::bucle::ast::BaseASTNode& node,
                        const std::string& identField,
                        const std::string& roleField,
                        const std::string& addrRole) {
  std::string name;
  node.getFieldStr(identField, name);
  if (name.empty()) return;
  ValueId slot = kNoValue;
  auto it = C.namedSlots.find(name);
  if (it != C.namedSlots.end()) {
    slot = it->second;
  } else {
    auto* savedBB = C.B.BB;
    if (C.allocaBlock) C.B.positionAtEnd(C.allocaBlock);
    slot = C.B.alloca_ty(C.B.typeF64());
    C.namedSlots[name] = slot;
    if (C.allocaBlock) C.B.positionAtEnd(savedBB);
  }
  std::string role;
  node.getFieldStr(roleField, role);
  if (role == addrRole)
    C.addr[&node] = slot;
  else
    C.val[&node] = C.B.load_ty(C.B.typeF64(), slot);
}

void impl_lower_f64_assign(Context& C,
                            const ::bucle::ast::BaseASTNode& node,
                            const std::string& lhsField,
                            const std::string& rhsField) {
  const auto* rhsNode = child_field(node, rhsField);
  const auto* lhsNode = child_field(node, lhsField);
  if (!lhsNode || !rhsNode) return;
  if (C.lowerExprCallback) C.lowerExprCallback(rhsNode);
  if (C.lowerExprCallback) C.lowerExprCallback(lhsNode);
  ValueId addrV = C.addr.count(lhsNode) ? C.addr[lhsNode] : kNoValue;
  if (addrV == kNoValue) return;
  ValueId rhsV = C.val.count(rhsNode) ? C.val[rhsNode] : kNoValue;
  if (rhsV == kNoValue) return;
  C.B.store_ty(C.B.typeF64(), addrV, rhsV);
}

// ============================================================
// BASIC statement opcodes
// ============================================================

void impl_lower_basic_stop(Context& C,
                            const ::bucle::ast::BaseASTNode& node) {
  (void)node;
  if (!block_has_terminator(C.B.BB))
    C.B.ret_i32(C.B.const_i64(0));
}

void impl_lower_basic_print(Context& C,
                             const ::bucle::ast::BaseASTNode& node,
                             const std::string& sequenceField,
                             const std::string& printNumFn,
                             const std::string& printStrFn,
                             const std::string& printNlFn,
                             const std::string& printTabFn) {
  auto* f64Ty  = C.B.typeF64();
  auto* i8Ptr  = C.B.typePtr(C.B.typeI8());
  auto* voidTy = C.B.typeVoid();
  Function* fnNum = ensure_fn(C, printNumFn, voidTy, {f64Ty});
  Function* fnStr = ensure_fn(C, printStrFn, voidTy, {i8Ptr});
  Function* fnNl  = ensure_fn(C, printNlFn,  voidTy, {});
  Function* fnTab = ensure_fn(C, printTabFn, voidTy, {});
  const auto* seqHead = child_field(node, sequenceField);
  const auto  items   = collect_sequence_items(seqHead);
  bool lastWasSep = false;
  for (const auto* item : items) {
    const ::bucle::ast::BaseASTNode* exprChild = nullptr;
    if (item->getField("EXPRESSION", exprChild) && exprChild) {
      if (C.lowerExprCallback) C.lowerExprCallback(exprChild);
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
      item->getFieldStr("separator", sep);
      if (sep == "comma")
        (void)C.B.call(*fnTab, {}, voidTy);
      lastWasSep = true;
    }
  }
  if (!lastWasSep)
    (void)C.B.call(*fnNl, {}, voidTy);
}

void impl_lower_basic_program(Context& C,
                               const ::bucle::ast::BaseASTNode& node,
                               const std::string& linesField) {
  Function* mainFn = nullptr;
  for (auto& f : C.M.funcs) if (f.name == "main") { mainFn = &f; break; }
  if (!mainFn) {
    auto* fnT = C.B.typeFn(C.B.typeI32(), {});
    mainFn = &C.B.createFunction("main", fnT);
    BasicBlock& entry = C.B.createBlock(*mainFn, "entry");
    C.B.positionAtEnd(&entry);
    C.currentFn = mainFn;
  }
  const auto* linesHead = child_field(node, linesField);
  for (const auto* line : collect_sequence_items(linesHead))
    if (C.lowerStmtCallback) C.lowerStmtCallback(line);
  if (!block_has_terminator(C.B.BB))
    C.B.ret_i32(C.B.const_i64(0));
}

// ============================================================
// BUBAS array opcodes
// ============================================================

void impl_lower_bubas_dim(Context& C,
                           const ::bucle::ast::BaseASTNode& node,
                           const std::string& identField,
                           const std::string& dimsField) {
  const auto* identNd = child_field(node, identField);
  if (!identNd) return;
  std::string name;
  if (!identNd->getFieldStr("identifier", name)) return;

  std::vector<long long> dims;
  const auto* dimsHead = child_field(node, dimsField);
  for (const auto* item : collect_sequence_items(dimsHead)) {
    std::string vStr;
    long long d = 1;
    if (item && item->getFieldStr("value", vStr)) {
      try { d = static_cast<long long>(std::stod(vStr)); } catch (...) {}
    }
    dims.push_back(d > 0 ? d : 1LL);
  }
  if (dims.empty()) dims.push_back(1LL);

  long long total = 1;
  for (long long d : dims) total *= d;

  auto* savedBB = C.B.BB;
  if (C.allocaBlock) C.B.positionAtEnd(C.allocaBlock);
  ValueId base = C.B.alloca_array(C.B.typeF64(), C.B.const_i64(total));
  if (C.allocaBlock) C.B.positionAtEnd(savedBB);

  C.arraySlots[name] = base;
  C.arrayDims [name] = std::move(dims);
}

void impl_lower_bubas_array_access(Context& C,
                                    const ::bucle::ast::BaseASTNode& node,
                                    const std::string& varField,
                                    const std::string& indexField,
                                    const std::string& roleField) {
  const auto* varNd = child_field(node, varField);
  if (!varNd) return;
  std::string name;
  if (!varNd->getFieldStr("identifier", name)) return;

  auto sit = C.arraySlots.find(name);
  auto dit = C.arrayDims .find(name);
  if (sit == C.arraySlots.end() || dit == C.arrayDims.end()) return;

  ValueId base             = sit->second;
  const auto& dims         = dit->second;
  const std::size_t ndims  = dims.size();

  const auto* indexHead = child_field(node, indexField);
  if (indexHead && C.lowerExprCallback) C.lowerExprCallback(indexHead);

  std::vector<ValueId> idxVals;
  for (const auto* item : collect_sequence_items(indexHead)) {
    ValueId v = C.val.count(item) ? C.val[item] : C.B.const_f64(1.0);
    idxVals.push_back(v);
  }

  ValueId flat = C.B.const_i64(0);
  for (std::size_t k = 0; k < ndims; ++k) {
    long long stride = 1;
    for (std::size_t j = k + 1; j < ndims; ++j) stride *= dims[j];

    ValueId idx_f64 = (k < idxVals.size()) ? idxVals[k] : C.B.const_f64(1.0);
    ValueId idx_i64 = C.B.fptosi(idx_f64);
    // PASCALLI/ARRAY-BOUNDS: each axis through BUCLE's bounds check, whose
    // first index is BUBAS's 1. Before, `A(9)` of a `DIM A(5)` was a bare
    // offset that read and wrote past the array.
    auto* i64Ty     = C.B.typeI64();
    Function* check = ensure_fn(C, "bucle_array_index", i64Ty,
                                {i64Ty, i64Ty, i64Ty});
    ValueId adj     = C.B.call(*check,
        {idx_i64, C.B.const_i64(1), C.B.const_i64(dims[k])}, i64Ty);
    ValueId contrib = (stride == 1) ? adj : C.B.mul_i64(adj, C.B.const_i64(stride));
    flat = C.B.add_i64(flat, contrib);
  }

  ValueId elemPtr = C.B.gep(C.B.typeF64(), base, flat);
  C.addr[&node] = elemPtr;

  std::string role;
  node.getFieldStr(roleField, role);
  if (role != "assignment_target") {
    C.val[&node] = C.B.load_ty(C.B.typeF64(), elemPtr);
  }
}

// ============================================================
// BUBAS string opcodes
// ============================================================

void impl_lower_bubas_string_literal(Context& C,
                                      const ::bucle::ast::BaseASTNode& node,
                                      const std::string& valueField) {
  std::string text;
  node.getFieldStr(valueField, text);
  auto* ptrI8 = C.B.typePtr(C.B.typeI8());
  Function* fn = ensure_fn(C, "bubas_string_from_cstr", ptrI8, {ptrI8, C.B.typeI64()});
  ValueId cstr = C.B.const_cstr(text);
  ValueId len  = C.B.const_i64(static_cast<long long>(text.size()));
  C.val[&node]   = C.B.call(*fn, {cstr, len}, ptrI8);
  C.isStr[&node] = true;
}

void impl_lower_bubas_identifier(Context& C,
                                  const ::bucle::ast::BaseASTNode& node,
                                  const std::string& identField,
                                  const std::string& roleField) {
  std::string name;
  node.getFieldStr(identField, name);
  if (name.empty()) return;

  std::string role;
  node.getFieldStr(roleField, role);
  if (role == "function_callee") return;

  if (C.arraySlots.count(name)) {
    C.val[&node] = kNoValue;
    return;
  }

  const bool isAssignTarget = (role == "assignment_target");

  const auto* typeChild = child_field(node, "type");
  const bool isStrVar = typeChild &&
      typeChild->nodeTypeId() ==
          ::bucle::langs::bubas::ast::StringTypeASTNode::staticTypeId();

  if (isStrVar) {
    ValueId slot = kNoValue;
    auto it = C.strSlots.find(name);
    if (it != C.strSlots.end()) {
      slot = it->second;
    } else {
      auto* ptrI8   = C.B.typePtr(C.B.typeI8());
      auto* savedBB = C.B.BB;
      if (C.allocaBlock) C.B.positionAtEnd(C.allocaBlock);
      slot = C.B.alloca_ty(ptrI8);
      C.B.store_ty(ptrI8, slot, C.B.ptr_null(ptrI8));
      if (C.allocaBlock) C.B.positionAtEnd(savedBB);
      C.strSlots[name] = slot;
    }
    if (isAssignTarget) {
      C.addr[&node]  = slot;
      C.isStr[&node] = true;
    } else {
      C.val[&node]   = C.B.load_ty(C.B.typePtr(C.B.typeI8()), slot);
      C.isStr[&node] = true;
    }
  } else {
    ValueId slot = kNoValue;
    auto it = C.namedSlots.find(name);
    if (it != C.namedSlots.end()) {
      slot = it->second;
    } else {
      auto* savedBB = C.B.BB;
      if (C.allocaBlock) C.B.positionAtEnd(C.allocaBlock);
      slot = C.B.alloca_ty(C.B.typeF64());
      C.namedSlots[name] = slot;
      if (C.allocaBlock) C.B.positionAtEnd(savedBB);
    }
    if (isAssignTarget) {
      C.addr[&node]  = slot;
      C.isStr[&node] = false;
    } else {
      C.val[&node]   = C.B.load_ty(C.B.typeF64(), slot);
      C.isStr[&node] = false;
    }
  }
}

void impl_lower_bubas_assign(Context& C,
                              const ::bucle::ast::BaseASTNode& node,
                              const std::string& targetField,
                              const std::string& valueField) {
  const auto* rhsNode = child_field(node, valueField);
  const auto* lhsNode = child_field(node, targetField);
  if (!lhsNode || !rhsNode) return;
  if (C.lowerExprCallback) C.lowerExprCallback(rhsNode);
  if (C.lowerExprCallback) C.lowerExprCallback(lhsNode);
  ValueId addrV = C.addr.count(lhsNode) ? C.addr[lhsNode] : kNoValue;
  if (addrV == kNoValue) return;
  ValueId rhsV = C.val.count(rhsNode) ? C.val[rhsNode] : kNoValue;
  if (rhsV == kNoValue) return;
  bool isStrTarget = C.isStr.count(lhsNode) && C.isStr[lhsNode];
  if (isStrTarget) {
    auto* ptrI8 = C.B.typePtr(C.B.typeI8());
    ValueId oldV = C.B.load_ty(ptrI8, addrV);
    C.B.arc_release(oldV);
    C.B.store_ty(ptrI8, addrV, rhsV);
  } else {
    C.B.store_ty(C.B.typeF64(), addrV, rhsV);
  }
}

void impl_lower_bubas_binary_op(Context& C,
                                 const ::bucle::ast::BaseASTNode& node,
                                 const std::string& opField,
                                 const std::string& lhsField,
                                 const std::string& rhsField) {
  const auto* lhsNode = child_field(node, lhsField);
  const auto* rhsNode = child_field(node, rhsField);
  if (lhsNode && C.lowerExprCallback) C.lowerExprCallback(lhsNode);
  if (rhsNode && C.lowerExprCallback) C.lowerExprCallback(rhsNode);
  std::string op;
  node.getFieldStr(opField, op);
  auto* ptrI8 = C.B.typePtr(C.B.typeI8());
  auto* f64Ty = C.B.typeF64();
  bool lStr = lhsNode && C.isStr.count(lhsNode) && C.isStr[lhsNode];
  bool rStr = rhsNode && C.isStr.count(rhsNode) && C.isStr[rhsNode];
  if (lStr || rStr) {
    ValueId L = (lhsNode && C.val.count(lhsNode)) ? C.val[lhsNode] : C.B.const_cstr("");
    ValueId R = (rhsNode && C.val.count(rhsNode)) ? C.val[rhsNode] : C.B.const_cstr("");
    if (op == "+") {
      Function* fn = ensure_fn(C, "bubas_string_concat", ptrI8, {ptrI8, ptrI8});
      C.val[&node]   = C.B.call(*fn, {L, R}, ptrI8);
      C.isStr[&node] = true;
    } else {
      Function* fn   = ensure_fn(C, "bubas_string_cmp", f64Ty, {ptrI8, ptrI8});
      ValueId cmpRes = C.B.call(*fn, {L, R}, f64Ty);
      ValueId zero   = C.B.const_f64(0.0);
      ValueId result;
      if      (op == "=")  result = f64_from_bool(C, C.B.fcmp_f64(ICmpPred::EQ,  cmpRes, zero));
      else if (op == "<>") result = f64_from_bool(C, C.B.fcmp_f64(ICmpPred::NE,  cmpRes, zero));
      else if (op == "<")  result = f64_from_bool(C, C.B.fcmp_f64(ICmpPred::SLT, cmpRes, zero));
      else if (op == "<=") result = f64_from_bool(C, C.B.fcmp_f64(ICmpPred::SLE, cmpRes, zero));
      else if (op == ">")  result = f64_from_bool(C, C.B.fcmp_f64(ICmpPred::SGT, cmpRes, zero));
      else if (op == ">=") result = f64_from_bool(C, C.B.fcmp_f64(ICmpPred::SGE, cmpRes, zero));
      else                 result = C.B.const_f64(0.0);
      C.val[&node]   = result;
      C.isStr[&node] = false;
    }
    return;
  }
  ValueId L = (lhsNode && C.val.count(lhsNode)) ? C.val[lhsNode] : C.B.const_f64(0.0);
  ValueId R = (rhsNode && C.val.count(rhsNode)) ? C.val[rhsNode] : C.B.const_f64(0.0);
  if (op == "+") { C.val[&node] = C.B.add_f64(L, R); }
  else if (op == "-") { C.val[&node] = C.B.sub_f64(L, R); }
  else if (op == "*") { C.val[&node] = C.B.mul_f64(L, R); }
  else if (op == "/") { C.val[&node] = C.B.fdiv_f64(L, R); }
  else if (op == "^") {
    Function* fn = ensure_fn(C, "bubas_pow", f64Ty, {f64Ty, f64Ty});
    C.val[&node] = C.B.call(*fn, {L, R}, f64Ty);
  }
  else if (op == "=")  { C.val[&node] = f64_from_bool(C, C.B.fcmp_f64(ICmpPred::EQ,  L, R)); }
  else if (op == "<>") { C.val[&node] = f64_from_bool(C, C.B.fcmp_f64(ICmpPred::NE,  L, R)); }
  else if (op == "<")  { C.val[&node] = f64_from_bool(C, C.B.fcmp_f64(ICmpPred::SLT, L, R)); }
  else if (op == "<=") { C.val[&node] = f64_from_bool(C, C.B.fcmp_f64(ICmpPred::SLE, L, R)); }
  else if (op == ">")  { C.val[&node] = f64_from_bool(C, C.B.fcmp_f64(ICmpPred::SGT, L, R)); }
  else if (op == ">=") { C.val[&node] = f64_from_bool(C, C.B.fcmp_f64(ICmpPred::SGE, L, R)); }
  else if (op == "and") {
    ValueId li = C.B.fcmp_f64(ICmpPred::NE, L, C.B.const_f64(0.0));
    ValueId ri = C.B.fcmp_f64(ICmpPred::NE, R, C.B.const_f64(0.0));
    C.val[&node] = f64_from_bool(C, C.B.and_i64(li, ri));
  } else if (op == "or") {
    ValueId li = C.B.fcmp_f64(ICmpPred::NE, L, C.B.const_f64(0.0));
    ValueId ri = C.B.fcmp_f64(ICmpPred::NE, R, C.B.const_f64(0.0));
    C.val[&node] = f64_from_bool(C, C.B.or_i64(li, ri));
  } else {
    C.val[&node] = C.B.const_f64(0.0);
  }
  C.isStr[&node] = false;
}

void impl_lower_bubas_string_unary_fn(Context& C,
                                       const ::bucle::ast::BaseASTNode& node,
                                       const std::string& nameField,
                                       const std::string& argField) {
  std::string name;
  node.getFieldStr(nameField, name);
  const auto* argNode = child_field(node, argField);
  if (argNode && C.lowerExprCallback) C.lowerExprCallback(argNode);
  ValueId argV = (argNode && C.val.count(argNode)) ? C.val[argNode] : C.B.const_f64(0.0);
  auto* ptrI8 = C.B.typePtr(C.B.typeI8());
  if (name == "CHR") {
    Function* fn = ensure_fn(C, "bubas_chr", ptrI8, {C.B.typeF64()});
    C.val[&node] = C.B.call(*fn, {argV}, ptrI8);
  } else if (name == "STR") {
    Function* fn = ensure_fn(C, "bubas_str_fn", ptrI8, {C.B.typeF64()});
    C.val[&node] = C.B.call(*fn, {argV}, ptrI8);
  } else if (name == "COMMAND") {
    // BUCLE/CMDLN-ARGS-1. The index truncates toward zero, as CHR$'s code
    // does. Not pure: every read allocates a fresh string.
    Function* fn = ensure_fn(C, "bucle_args_get", ptrI8, {C.B.typeI64()});
    C.val[&node] = C.B.call(*fn, {C.B.fptosi(argV)}, ptrI8);
  } else {
    C.val[&node] = C.B.const_cstr("");
  }
  C.isStr[&node] = true;
}

void impl_lower_bubas_string_arg_numeric_fn(Context& C,
                                             const ::bucle::ast::BaseASTNode& node,
                                             const std::string& nameField,
                                             const std::string& argField) {
  std::string name;
  node.getFieldStr(nameField, name);
  const auto* argNode = child_field(node, argField);
  if (argNode && C.lowerExprCallback) C.lowerExprCallback(argNode);
  ValueId argV = (argNode && C.val.count(argNode)) ? C.val[argNode] : C.B.const_cstr("");
  auto* ptrI8 = C.B.typePtr(C.B.typeI8());
  auto* f64Ty = C.B.typeF64();
  if (name == "CODE") {
    Function* fn = ensure_fn(C, "bubas_code", f64Ty, {ptrI8});
    C.val[&node] = C.B.call(*fn, {argV}, f64Ty);
  } else if (name == "VAL") {
    Function* fn = ensure_fn(C, "bubas_val", f64Ty, {ptrI8});
    C.val[&node] = C.B.call(*fn, {argV}, f64Ty);
  } else {
    C.val[&node] = C.B.const_f64(0.0);
  }
  C.isStr[&node] = false;
}

// ============================================================
// BUBAS user-defined functions
// ============================================================

void impl_lower_bubas_def_fn(Context& C,
                              const ::bucle::ast::BaseASTNode& node,
                              const std::string& nameField,
                              const std::string& paramsField,
                              const std::string& bodyField) {
  const auto* nameNd = child_field(node, nameField);
  if (!nameNd) return;
  std::string fnName;
  nameNd->getFieldStr("identifier", fnName);
  if (fnName.empty()) return;

  const auto* typeChild = child_field(*nameNd, "TYPE");
  const bool isStrFn = typeChild &&
      typeChild->nodeTypeId() ==
          ::bucle::langs::bubas::ast::StringTypeASTNode::staticTypeId();
  auto* f64Ty = C.B.typeF64();
  auto* ptrI8 = C.B.typePtr(C.B.typeI8());
  auto* retTy = isStrFn ? ptrI8 : f64Ty;

  const std::string birName = "bubas_fn_" + fnName;

  for (auto& f : C.M.funcs)
    if (f.name == birName && !f.blocks.empty()) return;

  std::vector<std::string> paramNames;
  {
    const auto* cur = child_field(node, paramsField);
    std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
    while (cur && seen.insert(cur).second) {
      const ::bucle::ast::BaseASTNode* item = nullptr;
      const ::bucle::ast::BaseASTNode* next = nullptr;
      (void)cur->getField("ITEM", item);
      (void)cur->getField("NEXT", next);
      if (item) {
        std::string pn;
        if (item->getFieldStr("identifier", pn) && !pn.empty())
          paramNames.push_back(pn);
      }
      cur = next;
    }
  }

  std::vector<Type*> paramTys(paramNames.size(), f64Ty);
  auto* fnTy = C.B.typeFnV(retTy, paramTys);

  auto*    savedFn         = C.currentFn;
  auto*    savedBB         = C.B.BB;
  auto*    savedAllocaBk   = C.allocaBlock;
  auto     savedNamedSlots = C.namedSlots;
  auto     savedStrSlots   = C.strSlots;

  Function* fnPtr = nullptr;
  for (auto& f : C.M.funcs)
    if (f.name == birName) { fnPtr = &f; break; }
  if (!fnPtr) fnPtr = &C.B.createFunction(birName, fnTy);
  Function& F = *fnPtr;

  BasicBlock& entry = C.B.createBlock(F, "entry");

  C.currentFn   = &F;
  C.B.positionAtEnd(&entry);
  C.allocaBlock = &entry;

  for (int i = 0; i < static_cast<int>(paramNames.size()); ++i) {
    ValueId slot = C.B.alloca_ty(f64Ty);
    ValueId argV = C.B.arg(i, f64Ty);
    C.B.store_ty(f64Ty, slot, argV);
    C.namedSlots[paramNames[i]] = slot;
  }

  const auto* bodyNd = child_field(node, bodyField);
  if (bodyNd && C.lowerExprCallback) C.lowerExprCallback(bodyNd);

  ValueId retVal = (bodyNd && C.val.count(bodyNd)) ? C.val[bodyNd]
                 : (isStrFn ? C.B.ptr_null(ptrI8) : C.B.const_f64(0.0));
  if (!F.blocks.empty() && !F.blocks.back().insts.empty()) {
    const auto op = F.blocks.back().insts.back().op;
    if (op != Op::Ret) C.B.ret_val(retTy, retVal);
  } else {
    C.B.ret_val(retTy, retVal);
  }

  C.currentFn   = savedFn;
  C.B.BB        = savedBB;
  C.allocaBlock = savedAllocaBk;
  C.namedSlots  = std::move(savedNamedSlots);
  C.strSlots    = std::move(savedStrSlots);
}

void impl_lower_bubas_fn_call(Context& C,
                               const ::bucle::ast::BaseASTNode& node,
                               const std::string& calleeField,
                               const std::string& argumentsField) {
  const auto* calleeNd = child_field(node, calleeField);
  if (!calleeNd) return;
  std::string fnName;
  calleeNd->getFieldStr("identifier", fnName);
  if (fnName.empty()) return;

  const auto* typeChild = child_field(*calleeNd, "TYPE");
  std::string typeKind;
  const bool isStrResult = typeChild &&
      typeChild->getFieldStr("kind", typeKind) && typeKind == "string";
  auto* f64Ty = C.B.typeF64();
  auto* ptrI8 = C.B.typePtr(C.B.typeI8());
  auto* retTy = isStrResult ? ptrI8 : f64Ty;

  const std::string birName = "bubas_fn_" + fnName;

  Function* fn = nullptr;
  for (auto& f : C.M.funcs)
    if (f.name == birName) { fn = &f; break; }
  if (!fn)
    fn = &C.B.createFunction(birName, C.B.typeFnV(retTy, {}));

  std::vector<ValueId> argVals;
  {
    const auto* cur = child_field(node, argumentsField);
    std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
    while (cur && seen.insert(cur).second) {
      const ::bucle::ast::BaseASTNode* item = nullptr;
      const ::bucle::ast::BaseASTNode* next = nullptr;
      (void)cur->getField("ITEM", item);
      (void)cur->getField("NEXT", next);
      if (item) {
        ValueId v = C.val.count(item) ? C.val[item] : C.B.const_f64(0.0);
        argVals.push_back(v);
      }
      cur = next;
    }
  }

  C.val[&node]   = C.B.call_v(*fn, argVals, retTy);
  C.isStr[&node] = isStrResult;
}

// ============================================================
// BIR-8: INPUT, numeric unary math functions, RND
// ============================================================

void impl_lower_bubas_input(Context& C,
                             const ::bucle::ast::BaseASTNode& node,
                             const std::string& targetField) {
  if (!C.currentFn) return;
  const auto* targetNd = child_field(node, targetField);
  if (!targetNd) return;
  std::string varName;
  targetNd->getFieldStr("identifier", varName);
  if (varName.empty()) return;
  if (C.lowerExprCallback) C.lowerExprCallback(targetNd);
  const bool isStr = C.isStr.count(targetNd) && C.isStr[targetNd];
  auto* ptrI8 = C.B.typePtr(C.B.typeI8());
  auto* f64Ty = C.B.typeF64();
  if (isStr) {
    auto it = C.strSlots.find(varName);
    if (it == C.strSlots.end()) return;
    ValueId slot = it->second;
    ValueId oldV = C.B.load_ty(ptrI8, slot);
    C.B.arc_release(oldV);
    Function* rdFn = ensure_fn(C, "bubas_read_string", ptrI8, {});
    ValueId newV = C.B.call(*rdFn, {}, ptrI8);
    C.B.store_ty(ptrI8, slot, newV);
  } else {
    auto it = C.namedSlots.find(varName);
    if (it == C.namedSlots.end()) return;
    ValueId slot = it->second;
    Function* inFn = ensure_fn(C, "bubas_input_number", f64Ty, {});
    ValueId val = C.B.call(*inFn, {}, f64Ty);
    C.B.store_ty(f64Ty, slot, val);
  }
}

void impl_lower_bubas_numeric_unary_fn(Context& C,
                                        const ::bucle::ast::BaseASTNode& node,
                                        const std::string& nameField,
                                        const std::string& argField) {
  std::string name;
  node.getFieldStr(nameField, name);
  const auto* argNode = child_field(node, argField);
  if (argNode && C.lowerExprCallback) C.lowerExprCallback(argNode);
  ValueId argV = (argNode && C.val.count(argNode)) ? C.val[argNode] : C.B.const_f64(0.0);
  auto* f64Ty = C.B.typeF64();
  // BUCLE/RUNTIME-7 (7-I). These eleven used to be the bare libm names - fabs,
  // acos, sin - which this op emitted as external calls into the user's own
  // module: they reached no fragment, no ABI description and no audit, and they
  // put eleven unowned symbols and a whole CRT DLL into every BASIC program
  // that used one. BUCHAR's builtin table had the same defect, so the eighteen
  // shared leaves became one BUCLE fragment (bucle_math_rt.c) that both
  // languages name; BUBAS defines none of them and gains no symbol of its own.
  //
  // bubas_sgn stays BUBAS's, and it is the boundary rather than an exception:
  // SGN is a language's own three-way answer, not a libm leaf. bubas_pow is the
  // same case, and INT is the one name here where BASIC's spelling and the
  // shared symbol disagree - INT(x) is a floor and not a truncation.
  std::string rtName;
  if      (name == "ABS") rtName = "bucle_math_abs_f64";
  else if (name == "ACS") rtName = "bucle_math_acos";
  else if (name == "ASN") rtName = "bucle_math_asin";
  else if (name == "ATN") rtName = "bucle_math_atan";
  else if (name == "COS") rtName = "bucle_math_cos";
  else if (name == "EXP") rtName = "bucle_math_exp";
  else if (name == "INT") rtName = "bucle_math_floor";
  else if (name == "LN")  rtName = "bucle_math_log";
  else if (name == "SIN") rtName = "bucle_math_sin";
  else if (name == "SQR") rtName = "bucle_math_sqrt";
  else if (name == "TAN") rtName = "bucle_math_tan";
  else if (name == "SGN") rtName = "bubas_sgn";
  if (rtName.empty()) {
    C.val[&node]   = C.B.const_f64(0.0);
    C.isStr[&node] = false;
    return;
  }
  Function* fn   = ensure_fn(C, rtName, f64Ty, {f64Ty});
  C.val[&node]   = C.B.call(*fn, {argV}, f64Ty);
  C.isStr[&node] = false;
}

void impl_lower_bubas_rnd(Context& C,
                           const ::bucle::ast::BaseASTNode& node) {
  auto* f64Ty = C.B.typeF64();
  Function* fn   = ensure_fn(C, "bubas_rnd", f64Ty, {});
  C.val[&node]   = C.B.call(*fn, {}, f64Ty);
  C.isStr[&node] = false;
}

// Clock reads are deliberately impure. A pure nullary call may be merged with
// another read under optimization, turning an elapsed-time expression into
// constant zero. Keep all three on ensure_fn.
void impl_lower_bubas_timer(Context& C,
                            const ::bucle::ast::BaseASTNode& node) {
  auto* f64Ty = C.B.typeF64();
  Function* fn = ensure_fn(C, "bucle_time_monotonic_seconds", f64Ty, {});
  C.val[&node] = C.B.call(*fn, {}, f64Ty);
  C.isStr[&node] = false;
}

void impl_lower_bubas_ticks(Context& C,
                            const ::bucle::ast::BaseASTNode& node) {
  auto* i64Ty = C.B.typeI64();
  Function* fn = ensure_fn(C, "bucle_time_cycles", i64Ty, {});
  C.val[&node] = C.B.sitofp(C.B.call(*fn, {}, i64Ty));
  C.isStr[&node] = false;
}

void impl_lower_bubas_msec(Context& C,
                           const ::bucle::ast::BaseASTNode& node) {
  auto* i64Ty = C.B.typeI64();
  Function* fn = ensure_fn(C, "bucle_time_unix_ms", i64Ty, {});
  C.val[&node] = C.B.sitofp(C.B.call(*fn, {}, i64Ty));
  C.isStr[&node] = false;
}

// BUCLE/CMDLN-ARGS-1. The runtime ABI's i64 count, widened to BUBAS's f64 as
// TICKS and MSEC widen theirs.
void impl_lower_bubas_command_count(Context& C,
                                    const ::bucle::ast::BaseASTNode& node) {
  auto* i64Ty = C.B.typeI64();
  Function* fn = ensure_fn(C, "bucle_args_count", i64Ty, {});
  C.val[&node] = C.B.sitofp(C.B.call(*fn, {}, i64Ty));
  C.isStr[&node] = false;
}

// BUCHAR/1-43 - SHELL(path$, arg$, ...) over BUCLE/SYSTEM's frozen fragment.
//
// A Tier-C op rather than a share of the Tier-B arm core emits for BUCHAR and
// PASCALLI, and the reason is the frontend rather than the mechanism: that arm
// is reached through a resolvedCall carrying a BuiltinKind, and BUBAS runs no
// semantic passes at all, so nothing here ever binds one. The call it emits is
// the same call, down to the argument vector, because both read the one place
// the shape is stated - bucle_abi.json's `proc` domain.
//
// BUBAS GETS THE CONSOLE-INHERITING FORM AND NOT THE CAPTURING ONE (DG-1-43-A
// as this language can express it). run_process answers a record, and BUBAS has
// no record type - not a missing feature of this surface but of the language,
// which has numbers, strings and arrays of them and nothing that could carry
// four values at once. Splitting the answer across several calls would start
// several children, so the honest surface here is the one whose answer is a
// single number.
//
// THE -1 IS BUBAS'S OWN POLICY, stated in the language guide. BUCLE/SYSTEM
// keeps "could not be started" and "exited with this code" apart in its
// category (DG-SYS-C) and this surface has nowhere to put the category, so a
// child that never ran answers -1 and a child that genuinely exited -1 is
// indistinguishable from it here. BUCHAR and PASCALLI can tell them apart
// because their capturing form carries the status.
void impl_lower_bubas_shell(Context& C,
                            const ::bucle::ast::BaseASTNode& node,
                            const std::string& argumentsField) {
  C.isStr[&node] = false;
  if (!C.currentFn || C.currentFn->blocks.empty()) {
    C.val[&node] = C.B.const_f64(0.0);
    return;
  }

  const auto args = collect_sequence_items(child_field(node, argumentsField));
  if (args.empty()) {
    // BUBAS has no semantic pass to report this in, so the empty call answers
    // the same -1 a child that could not be started does. It is the one shape
    // of wrong call the grammar admits: SHELL() parses, and every other misuse
    // is a parse error.
    C.val[&node] = C.B.const_f64(-1.0);
    return;
  }

  auto* ptrTy    = C.B.typePtr(C.B.typeI8());
  auto* ptrPtrTy = C.B.typePtr(ptrTy);
  auto* i32Ty    = C.B.typeI32();
  auto* i64Ty    = C.B.typeI64();
  auto* i32PtrTy = C.B.typePtr(i32Ty);
  auto* entryBB  = &C.currentFn->blocks.front();

  // Every operand's bytes through the shared adapter, which is what lets this
  // op know no BUBAS string layout: bucle_string_arc_data is the same door
  // core's own arm uses for a BUCHAR or PASCALLI string.
  Function* dataFn = ensure_fn(C, "bucle_string_arc_data", ptrTy, {ptrTy});
  const auto bytesOf = [&](const ::bucle::ast::BaseASTNode* n) -> ValueId {
    if (n && C.lowerExprCallback) C.lowerExprCallback(n);
    auto it = (n ? C.val.find(n) : C.val.end());
    if (it == C.val.end() || it->second == kNoValue)
      return C.B.const_cstr("");
    return C.B.call(*dataFn, {it->second}, ptrTy);
  };

  ValueId path = bytesOf(args[0]);
  const std::size_t argc = args.size() - 1;
  ValueId argv = C.B.alloca_array_const(
      ptrTy, static_cast<long long>(argc == 0 ? 1 : argc), entryBB,
      C.allocaInsertIdx);
  for (std::size_t i = 0; i < argc; ++i)
    C.B.store_ty(ptrTy,
                 C.B.gep(ptrTy, argv, C.B.const_i64(static_cast<long long>(i))),
                 bytesOf(args[i + 1]));

  ValueId exitSlot = C.B.alloca_ty_hoisted(i32Ty, entryBB, C.allocaInsertIdx);
  ValueId osSlot   = C.B.alloca_ty_hoisted(i32Ty, entryBB, C.allocaInsertIdx);
  ValueId codeSlot = C.B.alloca_ty_hoisted(i64Ty, entryBB, C.allocaInsertIdx);
  C.B.store_ty(i64Ty, codeSlot, C.B.const_i64(-1));

  Function* runFn = ensure_fn(C, "bucle_proc_run", i32Ty,
                              {ptrTy, ptrPtrTy, i64Ty, i32PtrTy, i32PtrTy});
  ValueId category = C.B.call_v(
      *runFn,
      std::vector<ValueId>{path, argv,
                           C.B.const_i64(static_cast<long long>(argc)),
                           exitSlot, osSlot},
      i32Ty);

  auto* preBB = C.B.BB;
  auto& okBB   = C.B.createBlock(*C.currentFn, C.freshLabel("shell.code"));
  auto& joinBB = C.B.createBlock(*C.currentFn, C.freshLabel("shell.join"));
  C.B.positionAtEnd(preBB);
  C.B.cond_br(C.B.icmp_i64(ICmpPred::EQ,
                           C.B.widen_int(category, /*isUnsigned=*/false),
                           C.B.const_i64(0)),
              okBB.name, joinBB.name);
  C.B.positionAtEnd(&okBB);
  C.B.store_ty(i64Ty, codeSlot,
               C.B.widen_int(C.B.load_ty(i32Ty, exitSlot),
                             /*isUnsigned=*/false));
  C.B.br(joinBB.name);
  C.B.positionAtEnd(&joinBB);

  // Widened to f64 as TICKS, MSEC and COMMANDCOUNT widen theirs: BUBAS has one
  // numeric type and an exit code is a number in it.
  C.val[&node] = C.B.sitofp(C.B.load_ty(i64Ty, codeSlot));
}

} // namespace bucle::langs::bubas::lowering::ops
