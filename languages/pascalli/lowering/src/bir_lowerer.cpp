// =============================================
// File: languages\pascalli\lowering\src\bir_lowerer.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/lowering/bir_lowerer.hpp>
#include <bucle/langs/pascalli/lowering/postorder.hpp>
#include <bucle/langs/pascalli/ast/pascalli_values.hpp>
#include <bucle/langs/pascalli/ast/pascalli_arithmetic.hpp>
#include <bucle/langs/pascalli/ast/pascalli_procedures.hpp>
#include <bucle/langs/pascalli/ast/pascalli_statements.hpp>
#include <bucle/langs/pascalli/ast/pascalli_declarations.hpp>
#include <bucle/compiler/bir/instruction.hpp>
#include <bucle/compiler/lowering/ops/lower_ops.hpp>
#include <bucle/compiler/sem/builtin.hpp>
#include <bucle/compiler/sem/names.hpp>
#include <bucle/compiler/sem/helpers.hpp>
#include <bucle/compiler/sem/symbol.hpp>
#include <bucle/compiler/sem/type.hpp>

#include <vector>

using namespace bucle::langs::pascalli::ast;
using namespace bucle::bir;

namespace bucle::langs::pascalli::lowering {

static std::string canonical_identifier(std::string_view text, const Context& C) {
  return ::bucle::sem::canonicalize_name(text, C.identifiersCaseSensitive());
}

static std::string canonical_operator(std::string_view text) {
  return ::bucle::sem::canonicalize_name(text, /*case_sensitive=*/false);
}

static bool isForwardOrExternal(const ::bucle::ast::BaseASTNode* impl) {
  if (!impl) return true;
  using SI = ::bucle::langs::pascalli::ast::SequenceItemASTNode;
  using SA = ::bucle::langs::pascalli::ast::StringASTNode;
  const auto* seq = dynamic_cast<const SI*>(impl);
  if (!seq) return false;
  const auto* str = dynamic_cast<const SA*>(seq->get_ITEM());
  return str && (str->get_text() == "forward" || str->get_text() == "external");
}

static bool blockHasTerminator(const BasicBlock* BB) {
  if (!BB || BB->insts.empty()) return false;
  const auto op = BB->insts.back().op;
  return op == Op::Ret || op == Op::Br || op == Op::CondBr;
}

static Type* lower_scalar_bir_type(Context& C, const ::bucle::sem::Type* ty) {
  if (!ty) return C.B.typeI64();

  switch (ty->kind) {
    case ::bucle::sem::TypeKind::Integer:
      return C.B.typeI64();
    case ::bucle::sem::TypeKind::Boolean:
      return C.B.typeI1();
    case ::bucle::sem::TypeKind::Real:
      return C.B.typeF64();
    case ::bucle::sem::TypeKind::String:
      return C.B.typePtr(C.B.typeI8());
    default:
      return C.B.typeI64();
  }
}

static const ::bucle::sem::Type* resolved_type(const Context& C, const ::bucle::ast::BaseASTNode* n) {
  if (!C.S || !n) return nullptr;
  auto it = C.S->resolvedType.find(n);
  if (it == C.S->resolvedType.end()) return nullptr;
  return it->second;
}

static const ::bucle::sem::Symbol* resolved_symbol(const Context& C,
                                                   const ::bucle::langs::pascalli::ast::IdentifierASTNode& n) {
  if (!C.S) return nullptr;
  auto it = C.S->resolvedSymbol.find(&n);
  if (it == C.S->resolvedSymbol.end()) return nullptr;
  return it->second;
}

static ValueId slot_for_symbol(const Context& C, const ::bucle::sem::Symbol* symbol) {
  auto it = C.slots.find(symbol);
  if (it == C.slots.end()) return kNoValue;
  return it->second;
}

static void ensure_symbol_slot(Context& C, const ::bucle::sem::Symbol* symbol) {
  if (!symbol) return;
  if (slot_for_symbol(C, symbol) != kNoValue) return;
  if (symbol->kind != ::bucle::sem::SymbolKind::Variable &&
      symbol->kind != ::bucle::sem::SymbolKind::Parameter) {
    return;
  }

  Type* slotTy = lower_scalar_bir_type(C, symbol->declaredType);
  C.slots[symbol] = C.B.alloca_ty(slotTy);
}

static bool is_read_or_readln_call(const Context& C,
                                   const ::bucle::langs::pascalli::ast::ProcedureCallStatementASTNode& n) {
  if (C.S) {
    auto it = C.S->resolvedCall.find(&n);
    if (it != C.S->resolvedCall.end()) {
      auto bk = it->second.builtin;
      return bk == ::bucle::sem::BuiltinKind::Read || bk == ::bucle::sem::BuiltinKind::ReadLn;
    }
  }
  const auto* id =
      dynamic_cast<const ::bucle::langs::pascalli::ast::IdentifierASTNode*>(n.get_CALLEE());
  if (!id) return false;
  const auto name = canonical_identifier(id->get_identifier(), C);
  return name == canonical_identifier("read", C) || name == canonical_identifier("readln", C);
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
  return id && canonical_identifier(id->get_identifier(), C) == canonical_identifier("writeln", C);
}

static bool is_write_call(const Context& C,
                          const ::bucle::langs::pascalli::ast::ProcedureCallStatementASTNode& n) {
  if (C.S) {
    auto it = C.S->resolvedCall.find(&n);
    if (it != C.S->resolvedCall.end()) {
      return it->second.builtin == ::bucle::sem::BuiltinKind::Write;
    }
  }

  const auto* id =
      dynamic_cast<const ::bucle::langs::pascalli::ast::IdentifierASTNode*>(n.get_CALLEE());
  return id && canonical_identifier(id->get_identifier(), C) == canonical_identifier("write", C);
}

static void emit_write_value(Context& C, const ::bucle::ast::BaseASTNode& node) {
  ValueId argV = C.val[&node];
  const ::bucle::sem::Type* ty = resolved_type(C, &node);

  if (!ty) {
    if (argV == kNoValue) argV = C.B.const_i64(0);
    auto* fn = C.hooks.ensure_write_i64(C.B);
    (void)C.B.call(*fn, {argV}, C.B.typeVoid());
    return;
  }

  switch (ty->kind) {
    case ::bucle::sem::TypeKind::Integer: {
      if (argV == kNoValue) argV = C.B.const_i64(0);
      auto* fn = C.hooks.ensure_write_i64(C.B);
      (void)C.B.call(*fn, {argV}, C.B.typeVoid());
      return;
    }
    case ::bucle::sem::TypeKind::Boolean: {
      if (argV == kNoValue) argV = C.B.const_i1(false);
      auto* fn = C.hooks.ensure_write_bool(C.B);
      (void)C.B.call(*fn, {argV}, C.B.typeVoid());
      return;
    }
    case ::bucle::sem::TypeKind::Real: {
      if (argV == kNoValue) argV = C.B.const_f64(0.0);
      auto* fn = C.hooks.ensure_write_f64(C.B);
      (void)C.B.call(*fn, {argV}, C.B.typeVoid());
      return;
    }
    case ::bucle::sem::TypeKind::String: {
      if (argV == kNoValue) argV = C.B.const_cstr("");
      auto* fn = C.hooks.ensure_write_cstr(C.B);
      (void)C.B.call(*fn, {argV}, C.B.typeVoid());
      return;
    }
    default: {
      if (argV == kNoValue) argV = C.B.const_i64(0);
      auto* fn = C.hooks.ensure_write_i64(C.B);
      (void)C.B.call(*fn, {argV}, C.B.typeVoid());
      return;
    }
  }
}

static void read_value_into(Context& C, const ::bucle::ast::BaseASTNode& node) {
  const auto* ident = dynamic_cast<const IdentifierASTNode*>(&node);
  if (!ident) return;

  const ::bucle::sem::Symbol* sym = resolved_symbol(C, *ident);
  if (!sym) return;
  ensure_symbol_slot(C, sym);
  ValueId slot = slot_for_symbol(C, sym);
  if (slot == kNoValue) return;

  const ::bucle::sem::Type* ty = sym->declaredType;

  if (!ty || ty->kind == ::bucle::sem::TypeKind::Integer) {
    ValueId v = C.B.call(*C.hooks.ensure_read_i64(C.B), {}, C.B.typeI64());
    C.B.store_ty(C.B.typeI64(), slot, v);
  } else if (ty->kind == ::bucle::sem::TypeKind::Real) {
    ValueId v = C.B.call(*C.hooks.ensure_read_f64(C.B), {}, C.B.typeF64());
    C.B.store_ty(C.B.typeF64(), slot, v);
  } else if (ty->kind == ::bucle::sem::TypeKind::String) {
    ValueId v = C.B.call(*C.hooks.ensure_read_cstr(C.B), {}, C.B.typePtr(C.B.typeI8()));
    C.B.store_ty(C.B.typePtr(C.B.typeI8()), slot, v);
  } else if (ty->kind == ::bucle::sem::TypeKind::Boolean) {
    ValueId v = C.B.call(*C.hooks.ensure_read_i64(C.B), {}, C.B.typeI64());
    ValueId b = C.B.icmp_i64(ICmpPred::NE, v, C.B.const_i64(0));
    C.B.store_ty(C.B.typeI1(), slot, b);
  }
}

Function* BirLowererVisitor::ensureMain() {
  for (auto& f : C.M.funcs) if (f.name == "main") return &f;
  auto* i32 = C.B.typeI32();
  auto* fnT = C.B.typeFn(i32, {});
  Function& F = C.B.createFunction("main", fnT);
  BasicBlock& entry = C.B.createBlock(F, "entry");
  C.B.positionAtEnd(&entry);
  C.currentFn = &F;
  return &F;
}

// -------- Values --------
void BirLowererVisitor::visit(const ::bucle::langs::pascalli::ast::NumberASTNode& n) {
  const ::bucle::sem::Type* ty = resolved_type(C, &n);
  if (ty && ty->kind == ::bucle::sem::TypeKind::Real) {
    C.val[&n] = C.B.const_f64(n.get_value());
    return;
  }
  C.val[&n] = C.B.const_i64(static_cast<long long>(n.get_value()));
}

void BirLowererVisitor::visit(const ::bucle::langs::pascalli::ast::StringASTNode& n) {
  C.val[&n] = C.B.const_cstr(n.get_text());
}

void BirLowererVisitor::visit(const ::bucle::langs::pascalli::ast::BooleanASTNode& n) {
  C.val[&n] = C.B.const_i1(n.get_value());
}

// Unary: '+', '-', 'not'
void BirLowererVisitor::visit(const UnaryOperatorASTNode& n) {
  const auto op = canonical_operator(n.get_oper());
  const auto* e  = n.get_OPERAND();
  const auto  v  = e ? C.val[e] : kNoValue;
  const auto* ty = resolved_type(C, &n);

  if (op == "+") { C.val[&n] = v; return; }

  if (op == "-") {
    if (ty && ty->kind == ::bucle::sem::TypeKind::Real) {
      C.val[&n] = C.B.sub_f64(C.B.const_f64(-0.0), v);  // IEEE negation
    } else {
      C.val[&n] = C.B.sub_i64(C.B.const_i64(0), v);
    }
    return;
  }

  if (op == "not") {
    if (ty && ty->kind == ::bucle::sem::TypeKind::Boolean) {
      // Boolean NOT: xor with i1 true
      C.val[&n] = C.B.xor_i64(v, C.B.const_i1(true));
    } else {
      // Integer bitwise NOT: xor with -1
      C.val[&n] = C.B.not_i64(v);
    }
    return;
  }

  C.val[&n] = v; // fallback
}

// Binary: full Pascal operator set, type-aware for Real and Boolean
void BirLowererVisitor::visit(const BinaryOperatorASTNode& n) {
  const auto L  = n.get_LHS() ? C.val[n.get_LHS()] : kNoValue;
  const auto R  = n.get_RHS() ? C.val[n.get_RHS()] : kNoValue;
  const auto op = canonical_operator(n.get_oper());

  const auto* nodeTy = resolved_type(C, &n);
  const auto* lhsTy  = resolved_type(C, n.get_LHS());
  const bool  fp     = nodeTy && nodeTy->kind == ::bucle::sem::TypeKind::Real;
  const bool  fpCmp  = lhsTy  && lhsTy->kind  == ::bucle::sem::TypeKind::Real;

  // Tier 1: *, /, div, mod, and, shr, shl, <<, >>
  if (op == "*") { C.val[&n] = fp ? C.B.mul_f64(L, R) : C.B.mul_i64(L, R); return; }
  // '/' is always real division in Pascal; 'div' is integer truncating division.
  // BUCLE/RUNTIME-7 (7-J), DG-RT-J: the integer spellings carry the shared
  // zero-divisor guard. Pascal's own answer to `x div 0` is a runtime error, so
  // this is the language's documented behaviour rather than a new rule; the
  // report and its wording are BUCLE's, one body for all three languages.
  const auto* rhsTy = resolved_type(C, n.get_RHS());
  const bool intDivisor =
      rhsTy && ::bucle::sem::helpers::isIntegerFamilyKind(rhsTy->kind)
      && !::bucle::lower::ops::impl_divisor_is_proven_nonzero(C, n.get_RHS());
  if (op == "/") {
    if (fp) { C.val[&n] = C.B.fdiv_f64(L, R); return; }
    if (intDivisor)
      ::bucle::lower::ops::impl_emit_nonzero_divisor_guard(C, "/", R);
    C.val[&n] = C.B.sdiv_i64(L, R);
    return;
  }
  if (op == "div")              {
    if (intDivisor)
      ::bucle::lower::ops::impl_emit_nonzero_divisor_guard(C, "div", R);
    C.val[&n] = C.B.sdiv_i64(L, R); return;
  }
  if (op == "mod")              {
    if (intDivisor)
      ::bucle::lower::ops::impl_emit_nonzero_divisor_guard(C, "mod", R);
    C.val[&n] = C.B.srem_i64(L, R); return;
  }
  if (op == "and") {
    if (nodeTy && nodeTy->kind == ::bucle::sem::TypeKind::Boolean && C.currentFn) {
      ValueId lv = (L != kNoValue) ? L : C.B.const_i1(false);
      ValueId rv = (R != kNoValue) ? R : C.B.const_i1(false);
      auto* preBB    = C.B.BB;
      ValueId slot   = C.B.alloca_ty(C.B.typeI1());
      C.B.store_ty(C.B.typeI1(), slot, C.B.const_i1(false));
      auto& rhs_bb   = C.B.createBlock(*C.currentFn, C.freshLabel("and.rhs"));
      auto& merge_bb = C.B.createBlock(*C.currentFn, C.freshLabel("and.merge"));
      C.B.positionAtEnd(preBB);
      C.B.cond_br(lv, rhs_bb.name, merge_bb.name);
      C.B.positionAtEnd(&rhs_bb);
      C.B.store_ty(C.B.typeI1(), slot, rv);
      C.B.br(merge_bb.name);
      C.B.positionAtEnd(&merge_bb);
      C.val[&n] = C.B.load_ty(C.B.typeI1(), slot);
      return;
    }
    C.val[&n] = C.B.and_i64(L, R);
    return;
  }
  if (op == "shr" || op == ">>") { C.val[&n] = C.B.lshr_i64(L, R); return; }
  if (op == "shl" || op == "<<") { C.val[&n] = C.B.shl_i64(L, R);  return; }

  // Tier 2: +, -, or, xor
  if (op == "+")  { C.val[&n] = fp ? C.B.add_f64(L, R) : C.B.add_i64(L, R); return; }
  if (op == "-")  { C.val[&n] = fp ? C.B.sub_f64(L, R) : C.B.sub_i64(L, R); return; }
  if (op == "or") {
    if (nodeTy && nodeTy->kind == ::bucle::sem::TypeKind::Boolean && C.currentFn) {
      ValueId lv = (L != kNoValue) ? L : C.B.const_i1(false);
      ValueId rv = (R != kNoValue) ? R : C.B.const_i1(false);
      auto* preBB    = C.B.BB;
      ValueId slot   = C.B.alloca_ty(C.B.typeI1());
      C.B.store_ty(C.B.typeI1(), slot, C.B.const_i1(true));
      auto& rhs_bb   = C.B.createBlock(*C.currentFn, C.freshLabel("or.rhs"));
      auto& merge_bb = C.B.createBlock(*C.currentFn, C.freshLabel("or.merge"));
      C.B.positionAtEnd(preBB);
      C.B.cond_br(lv, merge_bb.name, rhs_bb.name);
      C.B.positionAtEnd(&rhs_bb);
      C.B.store_ty(C.B.typeI1(), slot, rv);
      C.B.br(merge_bb.name);
      C.B.positionAtEnd(&merge_bb);
      C.val[&n] = C.B.load_ty(C.B.typeI1(), slot);
      return;
    }
    C.val[&n] = C.B.or_i64(L, R);
    return;
  }
  if (op == "xor") { C.val[&n] = C.B.xor_i64(L, R); return; }

  // Tier 3: relational → i1; use fcmp for real operands, icmp for integer/boolean
  if (fpCmp) {
    if (op == "=")  { C.val[&n] = C.B.fcmp_f64(ICmpPred::EQ,  L, R); return; }
    if (op == "<>") { C.val[&n] = C.B.fcmp_f64(ICmpPred::NE,  L, R); return; }
    if (op == "<")  { C.val[&n] = C.B.fcmp_f64(ICmpPred::SLT, L, R); return; }
    if (op == "<=") { C.val[&n] = C.B.fcmp_f64(ICmpPred::SLE, L, R); return; }
    if (op == ">")  { C.val[&n] = C.B.fcmp_f64(ICmpPred::SGT, L, R); return; }
    if (op == ">=") { C.val[&n] = C.B.fcmp_f64(ICmpPred::SGE, L, R); return; }
  } else {
    if (op == "=")  { C.val[&n] = C.B.icmp_i64(ICmpPred::EQ,  L, R); return; }
    if (op == "<>") { C.val[&n] = C.B.icmp_i64(ICmpPred::NE,  L, R); return; }
    if (op == "<")  { C.val[&n] = C.B.icmp_i64(ICmpPred::SLT, L, R); return; }
    if (op == "<=") { C.val[&n] = C.B.icmp_i64(ICmpPred::SLE, L, R); return; }
    if (op == ">")  { C.val[&n] = C.B.icmp_i64(ICmpPred::SGT, L, R); return; }
    if (op == ">=") { C.val[&n] = C.B.icmp_i64(ICmpPred::SGE, L, R); return; }
  }

  C.val[&n] = L; // fallback: unknown op
}

// -------- Statements / structure --------
void BirLowererVisitor::visit(const ::bucle::langs::pascalli::ast::IdentifierASTNode& n) {
  const ::bucle::sem::Symbol* symbol = resolved_symbol(C, n);
  if (!symbol) return;

  // Function return variable: F := expr  (assignment) or reading F in expr context
  if (symbol->kind == ::bucle::sem::SymbolKind::Function) {
    if (C.resultSlot != kNoValue) {
      if (n.get_role() == "variable_assignment_lhs") {
        C.addr[&n] = C.resultSlot;
      } else {
        Type* rty = lower_scalar_bir_type(C, C.resultType);
        C.val[&n] = C.B.load_ty(rty, C.resultSlot);
      }
    }
    // Callee identifiers (func_callee / procedure_callee) fall through silently
    return;
  }

  if (symbol->kind == ::bucle::sem::SymbolKind::Constant) {
    if (C.S) {
      auto it = C.S->constValue.find(&n);
      if (it != C.S->constValue.end() &&
          it->second.kind == ::bucle::sem::ConstValue::Kind::Int) {
        C.val[&n] = C.B.const_i64(it->second.intValue);
      }
    }
    return;
  }

  ensure_symbol_slot(C, symbol);
  ValueId slot = slot_for_symbol(C, symbol);
  if (slot == kNoValue) return;

  if (n.get_role() == "variable_assignment_lhs") {
    C.addr[&n] = slot;
    return;
  }

  Type* valueTy = lower_scalar_bir_type(C, symbol->declaredType);
  C.val[&n] = C.B.load_ty(valueTy, slot);
}

void BirLowererVisitor::visit(const ::bucle::langs::pascalli::ast::AssignmentStatementASTNode& n) {
  lowerExprTree(n.get_RHS());
  lowerExprTree(n.get_LHS());

  const auto* lhs = dynamic_cast<const ::bucle::langs::pascalli::ast::IdentifierASTNode*>(n.get_LHS());
  if (!lhs) return;

  ValueId addr = C.addr[n.get_LHS()];
  if (addr == kNoValue) {
    const ::bucle::sem::Symbol* symbol = resolved_symbol(C, *lhs);
    ensure_symbol_slot(C, symbol);
    addr = slot_for_symbol(C, symbol);
  }
  if (addr == kNoValue) return;

  ValueId rhs = n.get_RHS() ? C.val[n.get_RHS()] : kNoValue;
  if (rhs == kNoValue) return;

  const ::bucle::sem::Symbol* symbol = resolved_symbol(C, *lhs);
  Type* valueTy = lower_scalar_bir_type(C, symbol ? symbol->declaredType : nullptr);
  C.B.store_ty(valueTy, addr, rhs);
}

void BirLowererVisitor::visit(const ::bucle::langs::pascalli::ast::ProcedureCallStatementASTNode& n) {
  auto* args = n.get_ARGUMENTS();

  // read/readln: do not evaluate args as rvalues; read into each variable's slot
  if (is_read_or_readln_call(C, n)) {
    forEachSequenceItem(args, [&](const ::bucle::ast::BaseASTNode& node) {
      read_value_into(C, node);
    });
    return;
  }

  lowerExprTree(args);

  if (is_write_call(C, n) || is_writeln_call(C, n)) {
    forEachSequenceItem(args, [&](const ::bucle::ast::BaseASTNode& node) {
      emit_write_value(C, node);
    });
    if (is_writeln_call(C, n)) {
      auto* nl = C.hooks.ensure_newline(C.B);
      (void)C.B.call(*nl, {}, C.B.typeVoid());
    }
    return;
  }

  // General user-defined procedure call
  const auto* calleeId =
      dynamic_cast<const ::bucle::langs::pascalli::ast::IdentifierASTNode*>(n.get_CALLEE());
  if (!calleeId) return;
  const ::bucle::sem::Symbol* sym = resolved_symbol(C, *calleeId);
  if (!sym) return;
  auto fnIt = C.symToFn.find(sym);
  if (fnIt == C.symToFn.end()) return;

  std::vector<ValueId> callArgs;
  forEachSequenceItem(args, [&](const ::bucle::ast::BaseASTNode& argNode) {
    auto vit = C.val.find(&argNode);
    if (vit != C.val.end()) callArgs.push_back(vit->second);
  });
  (void)C.B.call_v(*fnIt->second, callArgs, C.B.typeVoid());
}

void BirLowererVisitor::visit(const ::bucle::langs::pascalli::ast::CompoundStatementASTNode& n) {
  using LabelEP = ::bucle::langs::pascalli::ast::LabelEntryPointASTNode;
  forEachSequenceItem(n.get_STATEMENTS(), [&](const ::bucle::ast::BaseASTNode& stmt) {
    // Label entry points switch the builder to a new block even if the current block
    // is already terminated (dead code after a goto). They must always be processed
    // so that any goto targeting that label can find its block.
    if (dynamic_cast<const LabelEP*>(&stmt)) {
      const_cast<::bucle::ast::BaseASTNode&>(stmt).accept(*this);
    } else {
      lowerStatement(&stmt);
    }
  });
}

void BirLowererVisitor::visit(const ::bucle::langs::pascalli::ast::VarDeclarationItemASTNode& n) {
  if (!C.S) return;

  forEachSequenceItem(n.get_IDENTIFIERS(), [&](const ::bucle::ast::BaseASTNode& node) {
    const auto* ident = dynamic_cast<const ::bucle::langs::pascalli::ast::IdentifierASTNode*>(&node);
    if (!ident) return;
    ensure_symbol_slot(C, resolved_symbol(C, *ident));
  });
}

void BirLowererVisitor::visit(const ::bucle::langs::pascalli::ast::VarDeclarationBlockASTNode& n) {
  forEachSequenceItem(n.get_VARIABLES(), [&](const ::bucle::ast::BaseASTNode& node) {
    const_cast<::bucle::ast::BaseASTNode&>(node).accept(*this);
  });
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

  // 2) Lower MAIN body via statement-level dispatch.
  //    CompoundStatementASTNode::visit drives each statement sequentially;
  //    expression subtrees are evaluated via lowerExprTree (post-order).
  if (const auto* mainNode = n.get_MAIN()) {
    lowerStatement(mainNode);
  }

  // 3) If current block has no terminator, append "ret i32 0"
  if (!blockHasTerminator(C.B.BB)) {
    auto z = C.B.const_i64(0);     // we return i32; your Builder casts in LLVM lowering
    C.B.ret_i32(z);
  }
}

void BirLowererVisitor::visit(const ::bucle::langs::pascalli::ast::SequenceItemASTNode& n) {
  // no emission; items are driven individually by the statement-level dispatcher
  (void)n;
}

// -------- Procedures and functions --------

void BirLowererVisitor::visit(const ::bucle::langs::pascalli::ast::FunctionCallASTNode& n) {
  using namespace ::bucle::langs::pascalli::ast;

  // Argument values are already in C.val — this visitor is reached via lowerExprTree
  // which traverses the entire subtree in post-order before calling the parent visitor.
  // Do NOT call lowerExprTree(ARGUMENTS) here; that would double-emit the arg expressions.

  const auto* calleeId = dynamic_cast<const IdentifierASTNode*>(n.get_CALLEE());
  if (!calleeId) return;
  const ::bucle::sem::Symbol* sym = resolved_symbol(C, *calleeId);
  if (!sym) return;
  auto fnIt = C.symToFn.find(sym);
  if (fnIt == C.symToFn.end()) return;

  std::vector<ValueId> callArgs;
  forEachSequenceItem(n.get_ARGUMENTS(), [&](const ::bucle::ast::BaseASTNode& argNode) {
    auto vit = C.val.find(&argNode);
    if (vit != C.val.end()) callArgs.push_back(vit->second);
  });

  const ::bucle::sem::Type* retSemTy = resolved_type(C, &n);
  Type* retTy = lower_scalar_bir_type(C, retSemTy);
  C.val[&n] = C.B.call_v(*fnIt->second, callArgs, retTy);
}

// Helper: collect BIR parameter types from a ParamDeclarationBlockASTNode
static std::vector<::bucle::bir::Type*> collectParamTypes(
    Context& C,
    const ::bucle::ast::BaseASTNode* paramsNode) {
  using namespace ::bucle::langs::pascalli::ast;
  std::vector<::bucle::bir::Type*> types;
  const auto* pb = dynamic_cast<const ParamDeclarationBlockASTNode*>(paramsNode);
  if (!pb) return types;
  forEachSequenceItem(pb->get_PARAMETERS(), [&](const ::bucle::ast::BaseASTNode& item) {
    const auto* pi = dynamic_cast<const ParamDeclarationItemASTNode*>(&item);
    if (!pi) return;
    forEachSequenceItem(pi->get_IDENTIFIERS(), [&](const ::bucle::ast::BaseASTNode& id) {
      const auto* ident = dynamic_cast<const IdentifierASTNode*>(&id);
      if (!ident) return;
      const ::bucle::sem::Symbol* s = resolved_symbol(C, *ident);
      types.push_back(lower_scalar_bir_type(C, s ? s->declaredType : nullptr));
    });
  });
  return types;
}

void BirLowererVisitor::visit(const ::bucle::langs::pascalli::ast::ProcedureDeclarationASTNode& n) {
  using namespace ::bucle::langs::pascalli::ast;

  const auto* identNode = dynamic_cast<const IdentifierASTNode*>(n.get_IDENT());
  if (!identNode) return;
  const ::bucle::sem::Symbol* sym = resolved_symbol(C, *identNode);
  const std::string fnName = canonical_identifier(identNode->get_identifier(), C);

  auto paramTypes = collectParamTypes(C, n.get_PARAMETERS());
  Type* retTy = C.B.typeVoid();
  Type* fnTy = C.B.typeFnV(retTy, paramTypes);

  // Find or create the BIR function (handles forward-then-body pairs)
  Function* fn = nullptr;
  for (auto& f : C.M.funcs) {
    if (f.name == fnName) { fn = &f; break; }
  }
  if (!fn) fn = &C.B.createFunction(fnName, fnTy);
  if (sym) C.symToFn[sym] = fn;

  if (isForwardOrExternal(n.get_IMPLEMENTATION())) return;
  if (!fn->blocks.empty()) return; // already lowered

  lowerSubroutineBody(n.get_IMPLEMENTATION(), *fn, n.get_PARAMETERS(), nullptr);
}

void BirLowererVisitor::visit(const ::bucle::langs::pascalli::ast::FunctionDeclarationASTNode& n) {
  using namespace ::bucle::langs::pascalli::ast;

  const auto* identNode = dynamic_cast<const IdentifierASTNode*>(n.get_IDENT());
  if (!identNode) return;
  const ::bucle::sem::Symbol* sym = resolved_symbol(C, *identNode);
  const std::string fnName = canonical_identifier(identNode->get_identifier(), C);

  auto paramTypes = collectParamTypes(C, n.get_PARAMETERS());

  // Determine return type from semantic context (RETURNTYPE child resolves via sem)
  const ::bucle::sem::Type* retSemTy = nullptr;
  if (sym) retSemTy = sym->declaredType;
  // declaredType for a Function symbol is the function type; extract return type
  // from the resolved return-type child instead
  const ::bucle::sem::Type* actualRetSemTy = nullptr;
  if (C.S && n.get_RETURNTYPE()) {
    auto it = C.S->resolvedType.find(n.get_RETURNTYPE());
    if (it != C.S->resolvedType.end()) actualRetSemTy = it->second;
  }
  Type* retTy = lower_scalar_bir_type(C, actualRetSemTy);
  Type* fnTy = C.B.typeFnV(retTy, paramTypes);

  Function* fn = nullptr;
  for (auto& f : C.M.funcs) {
    if (f.name == fnName) { fn = &f; break; }
  }
  if (!fn) fn = &C.B.createFunction(fnName, fnTy);
  if (sym) C.symToFn[sym] = fn;

  if (isForwardOrExternal(n.get_IMPLEMENTATION())) return;
  if (!fn->blocks.empty()) return;

  lowerSubroutineBody(n.get_IMPLEMENTATION(), *fn, n.get_PARAMETERS(), actualRetSemTy);
}

void BirLowererVisitor::lowerSubroutineBody(const ::bucle::ast::BaseASTNode* impl,
                                            ::bucle::bir::Function& fn,
                                            const ::bucle::ast::BaseASTNode* paramsNode,
                                            const ::bucle::sem::Type* retType) {
  using namespace ::bucle::langs::pascalli::ast;

  // Save context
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

  // Create entry block and position there
  BasicBlock& entry = C.B.createBlock(fn, "entry");
  C.B.positionAtEnd(&entry);
  C.currentFn = &fn;

  // Allocate parameter slots: alloca + arg + store for each parameter
  int paramIdx = 0;
  const auto* pb = dynamic_cast<const ParamDeclarationBlockASTNode*>(paramsNode);
  if (pb) {
    forEachSequenceItem(pb->get_PARAMETERS(), [&](const ::bucle::ast::BaseASTNode& item) {
      const auto* pi = dynamic_cast<const ParamDeclarationItemASTNode*>(&item);
      if (!pi) return;
      forEachSequenceItem(pi->get_IDENTIFIERS(), [&](const ::bucle::ast::BaseASTNode& id) {
        const auto* ident = dynamic_cast<const IdentifierASTNode*>(&id);
        if (!ident) return;
        const ::bucle::sem::Symbol* s = resolved_symbol(C, *ident);
        if (!s) { ++paramIdx; return; }
        Type* paramTy = lower_scalar_bir_type(C, s->declaredType);
        ValueId argVal = C.B.arg(paramIdx++, paramTy);
        ValueId slot   = C.B.alloca_ty(paramTy);
        C.slots[s]     = slot;
        C.B.store_ty(paramTy, slot, argVal);
      });
    });
  }

  // Allocate result slot for non-void functions
  if (retType && retType->kind != ::bucle::sem::TypeKind::Void) {
    Type* rty = lower_scalar_bir_type(C, retType);
    C.resultSlot = C.B.alloca_ty(rty);
  }

  // Lower the implementation sequence: [decl...] compound_stmt
  forEachSequenceItem(impl, [&](const ::bucle::ast::BaseASTNode& item) {
    lowerStatement(&item);
  });

  // Emit return terminator if block is unterminated
  if (!blockHasTerminator(C.B.BB)) {
    if (C.resultSlot != kNoValue && retType && retType->kind != ::bucle::sem::TypeKind::Void) {
      Type* rty = lower_scalar_bir_type(C, retType);
      ValueId retVal = C.B.load_ty(rty, C.resultSlot);
      C.B.ret_val(rty, retVal);
    } else {
      C.B.ret_void();
    }
  }

  // Restore context
  C.B.BB        = savedBB;
  C.B.F         = savedF;
  C.currentFn   = savedFn;
  C.loopStack   = std::move(savedLoops);
  C.labelBlocks = std::move(savedLabels);
  C.resultSlot  = savedResult;
  C.resultType  = savedRetTy;
  C.blockCounter = savedCounter;
}

// -------- Control flow --------

void BirLowererVisitor::visit(const ::bucle::langs::pascalli::ast::IfStatementASTNode& n) {
  lowerExprTree(n.get_CONDITION());
  ValueId cond = n.get_CONDITION() ? C.val[n.get_CONDITION()] : kNoValue;
  if (cond == kNoValue) cond = C.B.const_i1(false);

  auto* preBB = C.B.BB;
  auto& then_bb  = C.B.createBlock(*C.currentFn, C.freshLabel("if.then"));
  auto& merge_bb = C.B.createBlock(*C.currentFn, C.freshLabel("if.merge"));

  BasicBlock* elseBBPtr = nullptr;
  if (n.get_ELSE_BRANCH()) {
    auto& else_bb = C.B.createBlock(*C.currentFn, C.freshLabel("if.else"));
    elseBBPtr = &else_bb;
  }

  C.B.positionAtEnd(preBB);
  C.B.cond_br(cond, then_bb.name, elseBBPtr ? elseBBPtr->name : merge_bb.name);

  C.B.positionAtEnd(&then_bb);
  lowerStatement(n.get_THEN_BRANCH());
  if (!blockHasTerminator(C.B.BB)) C.B.br(merge_bb.name);

  if (elseBBPtr) {
    C.B.positionAtEnd(elseBBPtr);
    lowerStatement(n.get_ELSE_BRANCH());
    if (!blockHasTerminator(C.B.BB)) C.B.br(merge_bb.name);
  }

  C.B.positionAtEnd(&merge_bb);
}

void BirLowererVisitor::visit(const ::bucle::langs::pascalli::ast::WhileStatementASTNode& n) {
  auto* preBB = C.B.BB;
  auto& header_bb = C.B.createBlock(*C.currentFn, C.freshLabel("while.header"));
  auto& body_bb   = C.B.createBlock(*C.currentFn, C.freshLabel("while.body"));
  auto& exit_bb   = C.B.createBlock(*C.currentFn, C.freshLabel("while.exit"));

  C.B.positionAtEnd(preBB);
  C.B.br(header_bb.name);

  C.B.positionAtEnd(&header_bb);
  lowerExprTree(n.get_CONDITION());
  ValueId cond = n.get_CONDITION() ? C.val[n.get_CONDITION()] : kNoValue;
  if (cond == kNoValue) cond = C.B.const_i1(false);
  C.B.cond_br(cond, body_bb.name, exit_bb.name);

  C.B.positionAtEnd(&body_bb);
  C.loopStack.push_back({&header_bb, &exit_bb});
  lowerStatement(n.get_BODY());
  C.loopStack.pop_back();
  if (!blockHasTerminator(C.B.BB)) C.B.br(header_bb.name);

  C.B.positionAtEnd(&exit_bb);
}

void BirLowererVisitor::visit(const ::bucle::langs::pascalli::ast::RepeatStatementASTNode& n) {
  auto* preBB = C.B.BB;
  auto& body_bb = C.B.createBlock(*C.currentFn, C.freshLabel("repeat.body"));
  auto& cond_bb = C.B.createBlock(*C.currentFn, C.freshLabel("repeat.cond"));
  auto& exit_bb = C.B.createBlock(*C.currentFn, C.freshLabel("repeat.exit"));

  C.B.positionAtEnd(preBB);
  C.B.br(body_bb.name);

  // BODY is a raw SequenceItemASTNode chain, not a CompoundStatementASTNode
  C.B.positionAtEnd(&body_bb);
  C.loopStack.push_back({&cond_bb, &exit_bb});
  forEachSequenceItem(n.get_BODY(), [&](const ::bucle::ast::BaseASTNode& stmt) {
    lowerStatement(&stmt);
  });
  C.loopStack.pop_back();
  if (!blockHasTerminator(C.B.BB)) C.B.br(cond_bb.name);

  // UNTIL condition: exit when true, loop back when false
  C.B.positionAtEnd(&cond_bb);
  lowerExprTree(n.get_CONDITION());
  ValueId cond = n.get_CONDITION() ? C.val[n.get_CONDITION()] : kNoValue;
  if (cond == kNoValue) cond = C.B.const_i1(true);
  C.B.cond_br(cond, exit_bb.name, body_bb.name);

  C.B.positionAtEnd(&exit_bb);
}

void BirLowererVisitor::visit(const ::bucle::langs::pascalli::ast::ForStatementASTNode& n) {
  using namespace ::bucle::langs::pascalli::ast;

  // Look up the loop variable's storage slot directly
  const auto* varIdent = dynamic_cast<const IdentifierASTNode*>(n.get_VARIABLE());
  if (!varIdent) return;
  const ::bucle::sem::Symbol* varSym = resolved_symbol(C, *varIdent);
  ensure_symbol_slot(C, varSym);
  ValueId varSlot = slot_for_symbol(C, varSym);
  if (varSlot == kNoValue) return;
  Type* varType = lower_scalar_bir_type(C, varSym ? varSym->declaredType : nullptr);

  // Step direction from grammar: 1 = 'to', -1 = 'downto'
  const auto* stepNum = dynamic_cast<const NumberASTNode*>(n.get_STEP_VALUE());
  const long long step = (stepNum && stepNum->get_value() < 0) ? -1LL : 1LL;
  const ICmpPred forPred = (step > 0) ? ICmpPred::SLE : ICmpPred::SGE;

  // Store the initialization value into the loop variable
  lowerExprTree(n.get_INITIALIZATION());
  ValueId initVal = n.get_INITIALIZATION() ? C.val[n.get_INITIALIZATION()] : kNoValue;
  if (initVal != kNoValue) C.B.store_ty(varType, varSlot, initVal);

  auto* preBB    = C.B.BB;
  auto& header_bb = C.B.createBlock(*C.currentFn, C.freshLabel("for.header"));
  auto& body_bb   = C.B.createBlock(*C.currentFn, C.freshLabel("for.body"));
  auto& step_bb   = C.B.createBlock(*C.currentFn, C.freshLabel("for.step"));
  auto& exit_bb   = C.B.createBlock(*C.currentFn, C.freshLabel("for.exit"));

  C.B.positionAtEnd(preBB);
  C.B.br(header_bb.name);

  // Header: load current i, compare against bound, branch
  C.B.positionAtEnd(&header_bb);
  lowerExprTree(n.get_CONDITION());
  ValueId boundVal = n.get_CONDITION() ? C.val[n.get_CONDITION()] : kNoValue;
  ValueId currI    = C.B.load_ty(varType, varSlot);
  ValueId cmp      = (boundVal != kNoValue) ? C.B.icmp_i64(forPred, currI, boundVal) : C.B.const_i1(false);
  C.B.cond_br(cmp, body_bb.name, exit_bb.name);

  // Body: continue → step_bb (increment then re-check), break → exit_bb
  C.B.positionAtEnd(&body_bb);
  C.loopStack.push_back({&step_bb, &exit_bb});
  lowerStatement(n.get_BODY());
  C.loopStack.pop_back();
  if (!blockHasTerminator(C.B.BB)) C.B.br(step_bb.name);

  // Step: increment loop variable, branch back to header
  C.B.positionAtEnd(&step_bb);
  ValueId prevI  = C.B.load_ty(varType, varSlot);
  ValueId stepV  = C.B.const_i64(step);
  ValueId nextI  = C.B.add_i64(prevI, stepV);
  C.B.store_ty(varType, varSlot, nextI);
  C.B.br(header_bb.name);

  C.B.positionAtEnd(&exit_bb);
}

void BirLowererVisitor::visit(const ::bucle::langs::pascalli::ast::LoopControlStatementASTNode& n) {
  if (C.loopStack.empty()) return;
  const auto& ctx = C.loopStack.back();
  if (n.get_type() == "break") {
    if (ctx.exit)   C.B.br(ctx.exit->name);
  } else if (n.get_type() == "continue") {
    if (ctx.header) C.B.br(ctx.header->name);
  }
}

void BirLowererVisitor::visit(const ::bucle::langs::pascalli::ast::CaseStatementASTNode& n) {
  using namespace ::bucle::langs::pascalli::ast;

  lowerExprTree(n.get_VALUE());
  ValueId caseVal = n.get_VALUE() ? C.val[n.get_VALUE()] : kNoValue;
  if (caseVal == kNoValue) return;

  auto* preBB    = C.B.BB;
  auto& merge_bb = C.B.createBlock(*C.currentFn, C.freshLabel("case.merge"));

  BasicBlock* otherwiseBBPtr = nullptr;
  if (n.get_OTHERWISE()) {
    auto& ob = C.B.createBlock(*C.currentFn, C.freshLabel("case.otherwise"));
    otherwiseBBPtr = &ob;
  }
  BasicBlock* finalFallthrough = otherwiseBBPtr ? otherwiseBBPtr : &merge_bb;

  // Collect (item, body_bb) pairs
  struct ItemEntry {
    const CaseStatementItemASTNode* item;
    BasicBlock* body;
  };
  std::vector<ItemEntry> entries;

  forEachSequenceItem(n.get_CASE_ITEMS(), [&](const ::bucle::ast::BaseASTNode& node) {
    const auto* ci = dynamic_cast<const CaseStatementItemASTNode*>(&node);
    if (!ci) return;
    auto& bb = C.B.createBlock(*C.currentFn, C.freshLabel("case.body"));
    entries.push_back({ci, &bb});
  });

  // Build one check block per selector across all items
  struct CheckEntry {
    BasicBlock* checkBB;
    const ::bucle::ast::BaseASTNode* selector;
    BasicBlock* bodyBB;
    BasicBlock* nextBB;  // filled in below
  };
  std::vector<CheckEntry> checks;

  for (const auto& e : entries) {
    forEachSequenceItem(e.item->get_SELECTORS(), [&](const ::bucle::ast::BaseASTNode& sel) {
      auto& chk = C.B.createBlock(*C.currentFn, C.freshLabel("case.check"));
      checks.push_back({&chk, &sel, e.body, nullptr});
    });
  }

  // Link the check chain: each check falls through to the next, or to the final fallthrough
  for (std::size_t i = 0; i < checks.size(); ++i)
    checks[i].nextBB = (i + 1 < checks.size()) ? checks[i + 1].checkBB : finalFallthrough;

  // Branch from pre-block to the first check (or directly to fallthrough if no items)
  C.B.positionAtEnd(preBB);
  C.B.br(checks.empty() ? finalFallthrough->name : checks[0].checkBB->name);

  // Emit each check block: compare caseVal with selector, branch to body or next check
  for (const auto& chk : checks) {
    C.B.positionAtEnd(chk.checkBB);
    lowerExprTree(chk.selector);
    ValueId selVal = C.val[chk.selector];
    ValueId cmp    = C.B.icmp_i64(ICmpPred::EQ, caseVal, selVal);
    C.B.cond_br(cmp, chk.bodyBB->name, chk.nextBB->name);
  }

  // Emit each body block
  for (const auto& e : entries) {
    C.B.positionAtEnd(e.body);
    lowerStatement(e.item->get_STATEMENT());
    if (!blockHasTerminator(C.B.BB)) C.B.br(merge_bb.name);
  }

  // Emit otherwise block (if present)
  if (otherwiseBBPtr) {
    C.B.positionAtEnd(otherwiseBBPtr);
    lowerStatement(n.get_OTHERWISE());
    if (!blockHasTerminator(C.B.BB)) C.B.br(merge_bb.name);
  }

  C.B.positionAtEnd(&merge_bb);
}

// -------- Labels and goto --------

::bucle::bir::BasicBlock& BirLowererVisitor::getOrCreateLabelBlock(const std::string& name) {
  auto it = C.labelBlocks.find(name);
  if (it != C.labelBlocks.end()) return *it->second;
  // Create the block without disrupting the current builder position
  auto* savedBB = C.B.BB;
  BasicBlock& bb = C.B.createBlock(*C.currentFn, name);
  C.labelBlocks[name] = &bb;
  C.B.positionAtEnd(savedBB);
  return bb;
}

void BirLowererVisitor::visit(const ::bucle::langs::pascalli::ast::LabelEntryPointASTNode& n) {
  using namespace ::bucle::langs::pascalli::ast;
  const auto* labelId = dynamic_cast<const IdentifierASTNode*>(n.get_LABEL());
  if (!labelId) return;
  const std::string name = "label." + canonical_identifier(labelId->get_identifier(), C);
  BasicBlock& labelBB = getOrCreateLabelBlock(name);

  // Fall through from current block (unless already terminated, e.g. dead code after goto)
  if (!blockHasTerminator(C.B.BB)) C.B.br(labelBB.name);

  C.B.positionAtEnd(&labelBB);
  lowerStatement(n.get_STATEMENT());
}

void BirLowererVisitor::visit(const ::bucle::langs::pascalli::ast::GotoStatementASTNode& n) {
  using namespace ::bucle::langs::pascalli::ast;
  const auto* labelId = dynamic_cast<const IdentifierASTNode*>(n.get_LABEL());
  if (!labelId) return;
  const std::string name = "label." + canonical_identifier(labelId->get_identifier(), C);
  BasicBlock& labelBB = getOrCreateLabelBlock(name);

  if (!blockHasTerminator(C.B.BB)) C.B.br(labelBB.name);
}

// -------- Statement-level driver --------

void BirLowererVisitor::lowerStatement(const ::bucle::ast::BaseASTNode* stmt) {
  if (!stmt) return;
  if (blockHasTerminator(C.B.BB)) return;
  const_cast<::bucle::ast::BaseASTNode*>(stmt)->accept(*this);
}

// -------- Expression subtree driver --------

void BirLowererVisitor::lowerExprTree(const ::bucle::ast::BaseASTNode* expr) {
  if (!expr) return;
  auto order = collectPostOrder(*expr);
  for (const auto* nd : order) {
    const_cast<::bucle::ast::BaseASTNode*>(nd)->accept(*this);
  }
}

} // namespace
