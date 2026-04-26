// =============================================
// File: languages\pascalli\lowering\src\bir_lowerer.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/lowering/bir_lowerer.hpp>
#include <bucle/langs/pascalli/lowering/postorder.hpp>
#include <bucle/langs/pascalli/ast/pascalli_values.hpp>
#include <bucle/langs/pascalli/ast/pascalli_arithmetic.hpp>
#include <bucle/langs/pascalli/ast/pascalli_procedures.hpp>
#include <bucle/langs/pascalli/ast/pascalli_statements.hpp>
#include <bucle/langs/pascalli/ast/pascalli_declarations.hpp>
#include <bucle/bir/instruction.hpp>
#include <bucle/sem/builtin.hpp>
#include <bucle/sem/names.hpp>
#include <bucle/sem/symbol.hpp>
#include <bucle/sem/type.hpp>

using namespace bucle::langs::pascalli::ast;
using namespace bucle::bir;

namespace bucle::langs::pascalli::lowering {

static constexpr bool kPascalliIdentifiersCaseSensitive = true;

static std::string canonical_identifier(std::string_view text) {
  return ::bucle::sem::canonicalize_name(text, kPascalliIdentifiersCaseSensitive);
}

static std::string canonical_operator(std::string_view text) {
  return ::bucle::sem::canonicalize_name(text, /*case_sensitive=*/false);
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
  return id && canonical_identifier(id->get_identifier()) == canonical_identifier("writeln");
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
  return id && canonical_identifier(id->get_identifier()) == canonical_identifier("write");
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
  auto op = canonical_operator(n.get_oper());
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
  const std::string op = canonical_operator(n.get_oper());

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
void BirLowererVisitor::visit(const ::bucle::langs::pascalli::ast::IdentifierASTNode& n) {
  const ::bucle::sem::Symbol* symbol = resolved_symbol(C, n);
  if (!symbol) return;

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

  // TODO: general calls
}

void BirLowererVisitor::visit(const ::bucle::langs::pascalli::ast::CompoundStatementASTNode& n) {
  forEachSequenceItem(n.get_STATEMENTS(), [&](const ::bucle::ast::BaseASTNode& stmt) {
    lowerStatement(&stmt);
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
