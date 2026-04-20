// =============================================
// File: languages\pascalli\lowering\src\bir_lowerer.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/lowering/bir_lowerer.hpp>
#include <bucle/langs/pascalli/lowering/postorder.hpp>
#include <bucle/langs/pascalli/ast/pascalli_values.hpp>
#include <bucle/langs/pascalli/ast/pascalli_arithmetic.hpp>
#include <bucle/langs/pascalli/ast/pascalli_procedures.hpp>
#include <bucle/langs/pascalli/ast/pascalli_statements.hpp>
#include <bucle/langs/pascalli/ast/pascalli_declarations.hpp>
#include <bucle/bir/instruction.hpp>

using namespace bucle::langs::pascalli::ast;
using namespace bucle::bir;

namespace bucle::langs::pascalli::lowering {

static bool blockHasTerminator(const BasicBlock* BB) {
  if (!BB || BB->insts.empty()) return false;
  const auto op = BB->insts.back().op;
  return op == Op::Ret || op == Op::Br || op == Op::CondBr;
}

static bool is_writeln_call(const Context& C,
                            const ::bucle::langs::pascalli::ast::ProcedureCallStatementASTNode& n) {
  if (C.S) {
    auto it = C.S->resolvedCall.find(&n);
    if (it != C.S->resolvedCall.end()) {
      return it->second.builtin == ::bucle::sem::BuiltinKind::WriteLn;
    }
  }

  const auto* id =
      dynamic_cast<const ::bucle::langs::pascalli::ast::IdentifierASTNode*>(n.get_CALLEE());
  return id && id->get_identifier() == "writeln";
}

Function* BirLowererVisitor::ensureMain() {
  for (auto& f : C.M.funcs) if (f.name == "main") return &f;
  auto* i32 = C.B.typeI32();
  auto* fnT = C.B.typeFn(i32, {});
  Function& F = C.B.createFunction("main", fnT);
  BasicBlock& entry = C.B.createBlock(F, "entry");
  C.B.positionAtEnd(&entry);
  return &F;
}

// -------- Values --------
void BirLowererVisitor::visit(const ::bucle::langs::pascalli::ast::NumberASTNode& n) {
  C.val[&n] = C.B.const_i64(static_cast<long long>(n.get_value()));
}

// Unary: '+', '-', 'not'
void BirLowererVisitor::visit(const UnaryOperatorASTNode& n) {
  auto op = n.get_oper();
  auto* e = n.get_OPERAND();
  auto v = e ? C.val[e] : kNoValue;

  if (op == "+") { 
    C.val[&n] = v; return; 
  }

  if (op == "-") {
    auto zero = C.B.const_i64(0);
    C.val[&n] = C.B.sub_i64(zero, v);
    return;
  }

  if (op == "not") {
    // For now: bitwise NOT on i64. (Once types land: if i1, xor with 1.)
    C.val[&n] = C.B.not_i64(v);
    return;
  }

  // Fallback
  C.val[&n] = v;
}

// Binary: full Pascal operator set (integer-only for this stage)
void BirLowererVisitor::visit(const BinaryOperatorASTNode& n) {
  auto L = n.get_LHS() ? C.val[n.get_LHS()] : kNoValue;
  auto R = n.get_RHS() ? C.val[n.get_RHS()] : kNoValue;
  const std::string& op = n.get_oper();

  // Tier 1: *, /, div, mod, and, shr, shl, <<, >>
  if (op == "*")       { C.val[&n] = C.B.mul_i64(L, R); return; }
  if (op == "/")       { C.val[&n] = C.B.sdiv_i64(L, R); return; } // NOTE: real '/' later with types
  if (op == "div")     { C.val[&n] = C.B.sdiv_i64(L, R); return; } // integer division
  if (op == "mod")     { C.val[&n] = C.B.srem_i64(L, R); return; } // signed remainder
  if (op == "and")     { C.val[&n] = C.B.and_i64(L, R); return; }
  if (op == "shr" || op == ">>") { C.val[&n] = C.B.lshr_i64(L, R); return; } // Pascal shr is logical
  if (op == "shl" || op == "<<") { C.val[&n] = C.B.shl_i64 (L, R); return; }

  // Tier 2: +, -, or, xor
  if (op == "+")       { C.val[&n] = C.B.add_i64(L, R); return; }
  if (op == "-")       { C.val[&n] = C.B.sub_i64(L, R); return; }
  if (op == "or")      { C.val[&n] = C.B.or_i64 (L, R); return; }
  if (op == "xor")     { C.val[&n] = C.B.xor_i64(L, R); return; }

  // Tier 3: =, <>, <, <=, >, >=   → i1
  if (op == "=")       { C.val[&n] = C.B.icmp_i64(ICmpPred::EQ,  L, R); return; }
  if (op == "<>")      { C.val[&n] = C.B.icmp_i64(ICmpPred::NE,  L, R); return; }
  if (op == "<")       { C.val[&n] = C.B.icmp_i64(ICmpPred::SLT, L, R); return; }
  if (op == "<=")      { C.val[&n] = C.B.icmp_i64(ICmpPred::SLE, L, R); return; }
  if (op == ">")       { C.val[&n] = C.B.icmp_i64(ICmpPred::SGT, L, R); return; }
  if (op == ">=")      { C.val[&n] = C.B.icmp_i64(ICmpPred::SGE, L, R); return; }

  // Unknown op: pass through left (keeps pipeline alive for now)
  C.val[&n] = L;
}

// -------- Statements / structure --------
void BirLowererVisitor::visit(const ::bucle::langs::pascalli::ast::ProcedureCallStatementASTNode& n) {
  auto* args   = n.get_ARGUMENTS();

  // (demo) handle writeln(value), preferring semantic builtin classification when available
  if (is_writeln_call(C, n)) {
    auto* W = C.hooks.ensure_writeln_i64(C.B);
    ValueId argV = kNoValue;

    // flatten first arg from SequenceItem
    const ::bucle::langs::pascalli::ast::SequenceItemASTNode* head = dynamic_cast<const ::bucle::langs::pascalli::ast::SequenceItemASTNode*>(args);
    if (head && head->get_ITEM()) argV = C.val[head->get_ITEM()];
    if (argV == kNoValue) argV = C.B.const_i64(0);
    (void)C.B.call(*W, {argV}, C.B.typeVoid());
    return;
  }

  // TODO: general calls
}

void BirLowererVisitor::visit(const ::bucle::langs::pascalli::ast::CompoundStatementASTNode& n) {
  // nothing to do here; statements already visited in post-order and emit into current block
  (void)n;
}

// -------- ProgramDeclaration orchestrates lowering --------
void BirLowererVisitor::visit(const ProgramDeclarationASTNode& n) {
  // 0) Ensure main exists and the builder is positioned
  auto* F = ensureMain();
  (void)F;

  // 1) Predeclare/prepare: visit top-level declarations in source order.
  //    Most visit methods are no-ops for now, but this is the natural place.
  if (const auto* decls = n.get_DECLARATIONS()) {
    forEachSequenceItem(decls, [&](const ::bucle::ast::BaseASTNode& node) {
      const_cast<::bucle::ast::BaseASTNode&>(node).accept(*this);
    });
  }

  // 2) Lower MAIN body in post-order so expr values are in C.val before stmt emission.
  if (const auto* mainNode = n.get_MAIN()) {
    auto order = collectPostOrder(*mainNode);
    for (const auto* nd : order) {
      const_cast<::bucle::ast::BaseASTNode*>(nd)->accept(*this);
    }
  }

  // 3) If current block has no terminator, append "ret i32 0"
  if (!blockHasTerminator(C.B.BB)) {
    auto z = C.B.const_i64(0);     // we return i32; your Builder casts in LLVM lowering
    C.B.ret_i32(z);
  }
}

void BirLowererVisitor::visit(const ::bucle::langs::pascalli::ast::SequenceItemASTNode& n) {
  // no emission; items lowered individually; the chain is traversed by post-order collector
  (void)n;
}

} // namespace
