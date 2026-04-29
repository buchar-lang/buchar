// =============================================
// File: languages/pascalli/lowering/src/lower_hooks.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
//
// C++ escape hook implementations for the Pascalli lowering JSON contract.
// These mirror the visit() methods of BirLowererVisitor but use the traversal
// callbacks (C.lowerExprCallback / C.lowerStmtCallback) so they work under the
// dynamic lowering interpreter without depending on BirLowererVisitor internals.

// AST headers must precede postorder.hpp (which uses SequenceItemASTNode)
#include <bucle/langs/pascalli/ast/pascalli_arithmetic.hpp>
#include <bucle/langs/pascalli/ast/pascalli_conditionals.hpp>
#include <bucle/langs/pascalli/ast/pascalli_declarations.hpp>
#include <bucle/langs/pascalli/ast/pascalli_labels.hpp>
#include <bucle/langs/pascalli/ast/pascalli_loops.hpp>
#include <bucle/langs/pascalli/ast/pascalli_parameters.hpp>
#include <bucle/langs/pascalli/ast/pascalli_procedures.hpp>
#include <bucle/langs/pascalli/ast/pascalli_statements.hpp>
#include <bucle/langs/pascalli/ast/pascalli_values.hpp>
#include <bucle/langs/pascalli/ast/pascalli_variables.hpp>

#include <bucle/langs/pascalli/lowering/lower_hook_registry.hpp>
#include <bucle/langs/pascalli/lowering/postorder.hpp>

#include <bucle/bir/instruction.hpp>
#include <bucle/sem/builtin.hpp>
#include <bucle/sem/names.hpp>
#include <bucle/sem/symbol.hpp>
#include <bucle/sem/type.hpp>

#include <unordered_map>
#include <vector>

using namespace bucle::langs::pascalli::ast;
using namespace bucle::bir;

namespace bucle::langs::pascalli::lowering {
namespace {

// ---- Shared helpers (mirrors the static helpers in bir_lowerer.cpp) ----

static constexpr bool kCaseSensitive = true;

static std::string canonical_id(std::string_view t) {
  return ::bucle::sem::canonicalize_name(t, kCaseSensitive);
}
static std::string canonical_op(std::string_view t) {
  return ::bucle::sem::canonicalize_name(t, false);
}

static bool blockHasTerminator(const BasicBlock* BB) {
  if (!BB || BB->insts.empty()) return false;
  const auto op = BB->insts.back().op;
  return op == Op::Ret || op == Op::Br || op == Op::CondBr;
}

static bool isForwardOrExternal(const ::bucle::ast::BaseASTNode* impl) {
  if (!impl) return true;
  const auto* seq = dynamic_cast<const SequenceItemASTNode*>(impl);
  if (!seq) return false;
  const auto* str = dynamic_cast<const StringASTNode*>(seq->get_ITEM());
  return str && (str->get_text() == "forward" || str->get_text() == "external");
}

static Type* lower_scalar_type(Context& C, const ::bucle::sem::Type* ty) {
  if (!ty) return C.B.typeI64();
  switch (ty->kind) {
    case ::bucle::sem::TypeKind::Integer: return C.B.typeI64();
    case ::bucle::sem::TypeKind::Boolean: return C.B.typeI1();
    case ::bucle::sem::TypeKind::Real:    return C.B.typeF64();
    case ::bucle::sem::TypeKind::String:  return C.B.typePtr(C.B.typeI8());
    default:                              return C.B.typeI64();
  }
}

static const ::bucle::sem::Type* resolved_type(const Context& C,
                                                const ::bucle::ast::BaseASTNode* n) {
  if (!C.S || !n) return nullptr;
  auto it = C.S->resolvedType.find(n);
  return it != C.S->resolvedType.end() ? it->second : nullptr;
}

static const ::bucle::sem::Symbol* resolved_symbol(const Context& C,
                                                    const IdentifierASTNode& n) {
  if (!C.S) return nullptr;
  auto it = C.S->resolvedSymbol.find(&n);
  return it != C.S->resolvedSymbol.end() ? it->second : nullptr;
}

static ValueId slot_for_symbol(const Context& C, const ::bucle::sem::Symbol* sym) {
  auto it = C.slots.find(sym);
  return it != C.slots.end() ? it->second : kNoValue;
}

static void ensure_symbol_slot(Context& C, const ::bucle::sem::Symbol* sym) {
  if (!sym) return;
  if (slot_for_symbol(C, sym) != kNoValue) return;
  if (sym->kind != ::bucle::sem::SymbolKind::Variable &&
      sym->kind != ::bucle::sem::SymbolKind::Parameter) return;
  C.slots[sym] = C.B.alloca_ty(lower_scalar_type(C, sym->declaredType));
}

static bool is_builtin(const Context& C,
                        const ProcedureCallStatementASTNode& n,
                        ::bucle::sem::BuiltinKind kind) {
  if (C.S) {
    auto it = C.S->resolvedCall.find(&n);
    if (it != C.S->resolvedCall.end()) return it->second.builtin == kind;
  }
  const auto* id = dynamic_cast<const IdentifierASTNode*>(n.get_CALLEE());
  if (!id) return false;
  const auto name = canonical_id(id->get_identifier());
  using BK = ::bucle::sem::BuiltinKind;
  if (kind == BK::Write)    return name == canonical_id("write");
  if (kind == BK::WriteLn)  return name == canonical_id("writeln");
  if (kind == BK::Read)     return name == canonical_id("read");
  if (kind == BK::ReadLn)   return name == canonical_id("readln");
  return false;
}

// Ensure runtime write/newline helpers in the module (mirrors Hooks in context.cpp)
static ::bucle::bir::Function* ensure_fn(Context& C, const char* name,
                                          Type* retTy,
                                          std::initializer_list<Type*> params) {
  for (auto& f : C.M.funcs) if (f.name == name) return &f;
  return &C.B.createFunction(name, C.B.typeFn(retTy, params));
}

static ::bucle::bir::Function* ensure_write_i64(Context& C) {
  return ensure_fn(C, "write_i64", C.B.typeVoid(), {C.B.typeI64()});
}
static ::bucle::bir::Function* ensure_write_f64(Context& C) {
  return ensure_fn(C, "write_f64", C.B.typeVoid(), {C.B.typeF64()});
}
static ::bucle::bir::Function* ensure_write_bool(Context& C) {
  return ensure_fn(C, "write_bool", C.B.typeVoid(), {C.B.typeI1()});
}
static ::bucle::bir::Function* ensure_write_cstr(Context& C) {
  return ensure_fn(C, "write_cstr", C.B.typeVoid(), {C.B.typePtr(C.B.typeI8())});
}
static ::bucle::bir::Function* ensure_newline(Context& C) {
  return ensure_fn(C, "write_newline", C.B.typeVoid(), {});
}

static void emit_write_value(Context& C, const ::bucle::ast::BaseASTNode& node) {
  ValueId argV = C.val[&node];
  const ::bucle::sem::Type* ty = resolved_type(C, &node);
  if (!ty) {
    if (argV == kNoValue) argV = C.B.const_i64(0);
    (void)C.B.call(*ensure_write_i64(C), {argV}, C.B.typeVoid());
    return;
  }
  switch (ty->kind) {
    case ::bucle::sem::TypeKind::Integer:
      if (argV == kNoValue) argV = C.B.const_i64(0);
      (void)C.B.call(*ensure_write_i64(C), {argV}, C.B.typeVoid()); break;
    case ::bucle::sem::TypeKind::Boolean:
      if (argV == kNoValue) argV = C.B.const_i1(false);
      (void)C.B.call(*ensure_write_bool(C), {argV}, C.B.typeVoid()); break;
    case ::bucle::sem::TypeKind::Real:
      if (argV == kNoValue) argV = C.B.const_f64(0.0);
      (void)C.B.call(*ensure_write_f64(C), {argV}, C.B.typeVoid()); break;
    case ::bucle::sem::TypeKind::String:
      if (argV == kNoValue) argV = C.B.const_cstr("");
      (void)C.B.call(*ensure_write_cstr(C), {argV}, C.B.typeVoid()); break;
    default:
      if (argV == kNoValue) argV = C.B.const_i64(0);
      (void)C.B.call(*ensure_write_i64(C), {argV}, C.B.typeVoid()); break;
  }
}

// Collect BIR parameter types from a ParamDeclarationBlockASTNode
static std::vector<Type*> collect_param_types(Context& C,
                                               const ::bucle::ast::BaseASTNode* paramsNode) {
  std::vector<Type*> types;
  const auto* pb = dynamic_cast<const ParamDeclarationBlockASTNode*>(paramsNode);
  if (!pb) return types;
  forEachSequenceItem(pb->get_PARAMETERS(), [&](const ::bucle::ast::BaseASTNode& item) {
    const auto* pi = dynamic_cast<const ParamDeclarationItemASTNode*>(&item);
    if (!pi) return;
    forEachSequenceItem(pi->get_IDENTIFIERS(), [&](const ::bucle::ast::BaseASTNode& id) {
      const auto* ident = dynamic_cast<const IdentifierASTNode*>(&id);
      if (!ident) return;
      const auto* s = resolved_symbol(C, *ident);
      types.push_back(lower_scalar_type(C, s ? s->declaredType : nullptr));
    });
  });
  return types;
}

// Get or lazily create the BIR BasicBlock for a named label in the current function
static BasicBlock& get_or_create_label_block(Context& C, const std::string& name) {
  auto it = C.labelBlocks.find(name);
  if (it != C.labelBlocks.end()) return *it->second;
  auto* savedBB = C.B.BB;
  BasicBlock& bb = C.B.createBlock(*C.currentFn, name);
  C.labelBlocks[name] = &bb;
  C.B.positionAtEnd(savedBB);
  return bb;
}

// Lower a subroutine body (mirrors BirLowererVisitor::lowerSubroutineBody)
static void lower_subroutine_body(Context& C,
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
  const auto* pb = dynamic_cast<const ParamDeclarationBlockASTNode*>(paramsNode);
  if (pb) {
    forEachSequenceItem(pb->get_PARAMETERS(), [&](const ::bucle::ast::BaseASTNode& item) {
      const auto* pi = dynamic_cast<const ParamDeclarationItemASTNode*>(&item);
      if (!pi) return;
      forEachSequenceItem(pi->get_IDENTIFIERS(), [&](const ::bucle::ast::BaseASTNode& id) {
        const auto* ident = dynamic_cast<const IdentifierASTNode*>(&id);
        if (!ident) return;
        const auto* s = resolved_symbol(C, *ident);
        if (!s) { ++paramIdx; return; }
        Type* paramTy = lower_scalar_type(C, s->declaredType);
        ValueId argVal = C.B.arg(paramIdx++, paramTy);
        ValueId slot   = C.B.alloca_ty(paramTy);
        C.slots[s]     = slot;
        C.B.store_ty(paramTy, slot, argVal);
      });
    });
  }

  if (retType && retType->kind != ::bucle::sem::TypeKind::Void) {
    Type* rty = lower_scalar_type(C, retType);
    C.resultSlot = C.B.alloca_ty(rty);
  }

  forEachSequenceItem(impl, [&](const ::bucle::ast::BaseASTNode& item) {
    if (C.lowerStmtCallback) C.lowerStmtCallback(&item);
  });

  if (!blockHasTerminator(C.B.BB)) {
    if (C.resultSlot != kNoValue && retType && retType->kind != ::bucle::sem::TypeKind::Void) {
      Type* rty = lower_scalar_type(C, retType);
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

// ---- Hook implementations ----

bool hook_lower_number_node(Context& C, const ::bucle::ast::BaseASTNode& base, std::string& err) {
  (void)err;
  const auto& n = static_cast<const NumberASTNode&>(base);
  const auto* ty = resolved_type(C, &n);
  if (ty && ty->kind == ::bucle::sem::TypeKind::Real)
    C.val[&n] = C.B.const_f64(n.get_value());
  else
    C.val[&n] = C.B.const_i64(static_cast<long long>(n.get_value()));
  return true;
}

bool hook_lower_identifier(Context& C, const ::bucle::ast::BaseASTNode& base, std::string& err) {
  (void)err;
  const auto& n = static_cast<const IdentifierASTNode&>(base);
  const auto* symbol = resolved_symbol(C, n);
  if (!symbol) return true;

  if (symbol->kind == ::bucle::sem::SymbolKind::Function) {
    if (C.resultSlot != kNoValue) {
      if (n.get_role() == "variable_assignment_lhs")
        C.addr[&n] = C.resultSlot;
      else
        C.val[&n] = C.B.load_ty(lower_scalar_type(C, C.resultType), C.resultSlot);
    }
    return true;
  }

  if (symbol->kind == ::bucle::sem::SymbolKind::Constant) {
    if (C.S) {
      auto it = C.S->constValue.find(&n);
      if (it != C.S->constValue.end() &&
          it->second.kind == ::bucle::sem::ConstValue::Kind::Int)
        C.val[&n] = C.B.const_i64(it->second.intValue);
    }
    return true;
  }

  ensure_symbol_slot(C, symbol);
  ValueId slot = slot_for_symbol(C, symbol);
  if (slot == kNoValue) return true;

  if (n.get_role() == "variable_assignment_lhs") {
    C.addr[&n] = slot;
  } else {
    C.val[&n] = C.B.load_ty(lower_scalar_type(C, symbol->declaredType), slot);
  }
  return true;
}

bool hook_lower_unary_operator(Context& C, const ::bucle::ast::BaseASTNode& base, std::string& err) {
  (void)err;
  const auto& n  = static_cast<const UnaryOperatorASTNode&>(base);
  const auto  op = canonical_op(n.get_oper());
  const auto* e  = n.get_OPERAND();
  const auto  v  = e ? C.val[e] : kNoValue;
  const auto* ty = resolved_type(C, &n);

  if (op == "+") { C.val[&n] = v; return true; }
  if (op == "-") {
    if (ty && ty->kind == ::bucle::sem::TypeKind::Real)
      C.val[&n] = C.B.sub_f64(C.B.const_f64(0.0), v);
    else
      C.val[&n] = C.B.sub_i64(C.B.const_i64(0), v);
    return true;
  }
  if (op == "not") {
    if (ty && ty->kind == ::bucle::sem::TypeKind::Boolean)
      C.val[&n] = C.B.xor_i64(v, C.B.const_i1(true));
    else
      C.val[&n] = C.B.not_i64(v);
    return true;
  }
  C.val[&n] = v;
  return true;
}

bool hook_lower_binary_operator(Context& C, const ::bucle::ast::BaseASTNode& base, std::string& err) {
  (void)err;
  const auto& n   = static_cast<const BinaryOperatorASTNode&>(base);
  const auto  L   = n.get_LHS() ? C.val[n.get_LHS()] : kNoValue;
  const auto  R   = n.get_RHS() ? C.val[n.get_RHS()] : kNoValue;
  const auto  op  = canonical_op(n.get_oper());
  const auto* nTy = resolved_type(C, &n);
  const auto* lTy = resolved_type(C, n.get_LHS());
  const bool  fp    = nTy && nTy->kind == ::bucle::sem::TypeKind::Real;
  const bool  fpCmp = lTy && lTy->kind == ::bucle::sem::TypeKind::Real;

  if (op == "*")   { C.val[&n] = fp ? C.B.mul_f64(L,R)  : C.B.mul_i64(L,R);  return true; }
  if (op == "/")   { C.val[&n] = fp ? C.B.fdiv_f64(L,R) : C.B.sdiv_i64(L,R); return true; }
  if (op == "div") { C.val[&n] = C.B.sdiv_i64(L,R);  return true; }
  if (op == "mod") { C.val[&n] = C.B.srem_i64(L,R);  return true; }
  if (op == "and") { C.val[&n] = C.B.and_i64(L,R);   return true; }
  if (op == "shr" || op == ">>") { C.val[&n] = C.B.lshr_i64(L,R); return true; }
  if (op == "shl" || op == "<<") { C.val[&n] = C.B.shl_i64(L,R);  return true; }
  if (op == "+")   { C.val[&n] = fp ? C.B.add_f64(L,R)  : C.B.add_i64(L,R);  return true; }
  if (op == "-")   { C.val[&n] = fp ? C.B.sub_f64(L,R)  : C.B.sub_i64(L,R);  return true; }
  if (op == "or")  { C.val[&n] = C.B.or_i64(L,R);   return true; }
  if (op == "xor") { C.val[&n] = C.B.xor_i64(L,R);  return true; }

  if (fpCmp) {
    if (op == "=")  { C.val[&n] = C.B.fcmp_f64(ICmpPred::EQ, L,R);  return true; }
    if (op == "<>") { C.val[&n] = C.B.fcmp_f64(ICmpPred::NE, L,R);  return true; }
    if (op == "<")  { C.val[&n] = C.B.fcmp_f64(ICmpPred::SLT,L,R);  return true; }
    if (op == "<=") { C.val[&n] = C.B.fcmp_f64(ICmpPred::SLE,L,R);  return true; }
    if (op == ">")  { C.val[&n] = C.B.fcmp_f64(ICmpPred::SGT,L,R);  return true; }
    if (op == ">=") { C.val[&n] = C.B.fcmp_f64(ICmpPred::SGE,L,R);  return true; }
  } else {
    if (op == "=")  { C.val[&n] = C.B.icmp_i64(ICmpPred::EQ, L,R);  return true; }
    if (op == "<>") { C.val[&n] = C.B.icmp_i64(ICmpPred::NE, L,R);  return true; }
    if (op == "<")  { C.val[&n] = C.B.icmp_i64(ICmpPred::SLT,L,R);  return true; }
    if (op == "<=") { C.val[&n] = C.B.icmp_i64(ICmpPred::SLE,L,R);  return true; }
    if (op == ">")  { C.val[&n] = C.B.icmp_i64(ICmpPred::SGT,L,R);  return true; }
    if (op == ">=") { C.val[&n] = C.B.icmp_i64(ICmpPred::SGE,L,R);  return true; }
  }
  C.val[&n] = L;
  return true;
}

bool hook_lower_function_call(Context& C, const ::bucle::ast::BaseASTNode& base, std::string& err) {
  (void)err;
  const auto& n = static_cast<const FunctionCallASTNode&>(base);
  const auto* calleeId = dynamic_cast<const IdentifierASTNode*>(n.get_CALLEE());
  if (!calleeId) return true;
  const auto* sym = resolved_symbol(C, *calleeId);
  if (!sym) return true;
  auto fnIt = C.symToFn.find(sym);
  if (fnIt == C.symToFn.end()) return true;

  std::vector<ValueId> callArgs;
  forEachSequenceItem(n.get_ARGUMENTS(), [&](const ::bucle::ast::BaseASTNode& arg) {
    auto vit = C.val.find(&arg);
    if (vit != C.val.end()) callArgs.push_back(vit->second);
  });

  const auto* retSemTy = resolved_type(C, &n);
  Type* retTy = lower_scalar_type(C, retSemTy);
  C.val[&n] = C.B.call_v(*fnIt->second, callArgs, retTy);
  return true;
}

bool hook_lower_assignment_statement(Context& C, const ::bucle::ast::BaseASTNode& base, std::string& err) {
  (void)err;
  const auto& n = static_cast<const AssignmentStatementASTNode&>(base);
  if (C.lowerExprCallback) C.lowerExprCallback(n.get_RHS());
  if (C.lowerExprCallback) C.lowerExprCallback(n.get_LHS());

  const auto* lhs = dynamic_cast<const IdentifierASTNode*>(n.get_LHS());
  if (!lhs) return true;

  ValueId addr = C.addr[n.get_LHS()];
  if (addr == kNoValue) {
    const auto* sym = resolved_symbol(C, *lhs);
    ensure_symbol_slot(C, sym);
    addr = slot_for_symbol(C, sym);
  }
  if (addr == kNoValue) return true;

  ValueId rhs = n.get_RHS() ? C.val[n.get_RHS()] : kNoValue;
  if (rhs == kNoValue) return true;

  const auto* sym = resolved_symbol(C, *lhs);
  C.B.store_ty(lower_scalar_type(C, sym ? sym->declaredType : nullptr), addr, rhs);
  return true;
}

bool hook_lower_compound_statement(Context& C, const ::bucle::ast::BaseASTNode& base, std::string& err) {
  (void)err;
  const auto& n = static_cast<const CompoundStatementASTNode&>(base);
  forEachSequenceItem(n.get_STATEMENTS(), [&](const ::bucle::ast::BaseASTNode& stmt) {
    if (C.lowerStmtCallback) C.lowerStmtCallback(&stmt);
  });
  return true;
}

bool hook_lower_procedure_call_statement(Context& C, const ::bucle::ast::BaseASTNode& base, std::string& err) {
  (void)err;
  const auto& n = static_cast<const ProcedureCallStatementASTNode&>(base);
  auto* args = n.get_ARGUMENTS();
  if (C.lowerExprCallback) C.lowerExprCallback(args);

  using BK = ::bucle::sem::BuiltinKind;
  const bool isWrite   = is_builtin(C, n, BK::Write);
  const bool isWriteln = is_builtin(C, n, BK::WriteLn);

  if (isWrite || isWriteln) {
    forEachSequenceItem(args, [&](const ::bucle::ast::BaseASTNode& node) {
      emit_write_value(C, node);
    });
    if (isWriteln) (void)C.B.call(*ensure_newline(C), {}, C.B.typeVoid());
    return true;
  }
  if (is_builtin(C, n, BK::Read) || is_builtin(C, n, BK::ReadLn)) return true;

  const auto* calleeId = dynamic_cast<const IdentifierASTNode*>(n.get_CALLEE());
  if (!calleeId) return true;
  const auto* sym = resolved_symbol(C, *calleeId);
  if (!sym) return true;
  auto fnIt = C.symToFn.find(sym);
  if (fnIt == C.symToFn.end()) return true;

  std::vector<ValueId> callArgs;
  forEachSequenceItem(args, [&](const ::bucle::ast::BaseASTNode& arg) {
    auto vit = C.val.find(&arg);
    if (vit != C.val.end()) callArgs.push_back(vit->second);
  });
  (void)C.B.call_v(*fnIt->second, callArgs, C.B.typeVoid());
  return true;
}

bool hook_lower_var_declaration_item(Context& C, const ::bucle::ast::BaseASTNode& base, std::string& err) {
  (void)err;
  if (!C.S) return true;
  const auto& n = static_cast<const VarDeclarationItemASTNode&>(base);
  forEachSequenceItem(n.get_IDENTIFIERS(), [&](const ::bucle::ast::BaseASTNode& node) {
    const auto* ident = dynamic_cast<const IdentifierASTNode*>(&node);
    if (!ident) return;
    ensure_symbol_slot(C, resolved_symbol(C, *ident));
  });
  return true;
}

bool hook_lower_var_declaration_block(Context& C, const ::bucle::ast::BaseASTNode& base, std::string& err) {
  (void)err;
  const auto& n = static_cast<const VarDeclarationBlockASTNode&>(base);
  forEachSequenceItem(n.get_VARIABLES(), [&](const ::bucle::ast::BaseASTNode& node) {
    if (C.lowerStmtCallback) C.lowerStmtCallback(&node);
  });
  return true;
}

bool hook_lower_if_statement(Context& C, const ::bucle::ast::BaseASTNode& base, std::string& err) {
  (void)err;
  const auto& n = static_cast<const IfStatementASTNode&>(base);
  if (C.lowerExprCallback) C.lowerExprCallback(n.get_CONDITION());
  ValueId cond = n.get_CONDITION() ? C.val[n.get_CONDITION()] : kNoValue;
  if (cond == kNoValue) cond = C.B.const_i1(false);

  auto* preBB     = C.B.BB;
  auto& then_bb   = C.B.createBlock(*C.currentFn, C.freshLabel("if.then"));
  auto& merge_bb  = C.B.createBlock(*C.currentFn, C.freshLabel("if.merge"));

  BasicBlock* elseBBPtr = nullptr;
  if (n.get_ELSE_BRANCH()) {
    auto& else_bb = C.B.createBlock(*C.currentFn, C.freshLabel("if.else"));
    elseBBPtr = &else_bb;
  }
  C.B.positionAtEnd(preBB);
  C.B.cond_br(cond, then_bb.name, elseBBPtr ? elseBBPtr->name : merge_bb.name);

  C.B.positionAtEnd(&then_bb);
  if (C.lowerStmtCallback) C.lowerStmtCallback(n.get_THEN_BRANCH());
  if (!blockHasTerminator(C.B.BB)) C.B.br(merge_bb.name);

  if (elseBBPtr) {
    C.B.positionAtEnd(elseBBPtr);
    if (C.lowerStmtCallback) C.lowerStmtCallback(n.get_ELSE_BRANCH());
    if (!blockHasTerminator(C.B.BB)) C.B.br(merge_bb.name);
  }
  C.B.positionAtEnd(&merge_bb);
  return true;
}

bool hook_lower_while_statement(Context& C, const ::bucle::ast::BaseASTNode& base, std::string& err) {
  (void)err;
  const auto& n = static_cast<const WhileStatementASTNode&>(base);
  auto* preBB      = C.B.BB;
  auto& header_bb  = C.B.createBlock(*C.currentFn, C.freshLabel("while.header"));
  auto& body_bb    = C.B.createBlock(*C.currentFn, C.freshLabel("while.body"));
  auto& exit_bb    = C.B.createBlock(*C.currentFn, C.freshLabel("while.exit"));

  C.B.positionAtEnd(preBB);
  C.B.br(header_bb.name);

  C.B.positionAtEnd(&header_bb);
  if (C.lowerExprCallback) C.lowerExprCallback(n.get_CONDITION());
  ValueId cond = n.get_CONDITION() ? C.val[n.get_CONDITION()] : kNoValue;
  if (cond == kNoValue) cond = C.B.const_i1(false);
  C.B.cond_br(cond, body_bb.name, exit_bb.name);

  C.B.positionAtEnd(&body_bb);
  C.loopStack.push_back({&header_bb, &exit_bb});
  if (C.lowerStmtCallback) C.lowerStmtCallback(n.get_BODY());
  C.loopStack.pop_back();
  if (!blockHasTerminator(C.B.BB)) C.B.br(header_bb.name);

  C.B.positionAtEnd(&exit_bb);
  return true;
}

bool hook_lower_repeat_statement(Context& C, const ::bucle::ast::BaseASTNode& base, std::string& err) {
  (void)err;
  const auto& n = static_cast<const RepeatStatementASTNode&>(base);
  auto* preBB    = C.B.BB;
  auto& body_bb  = C.B.createBlock(*C.currentFn, C.freshLabel("repeat.body"));
  auto& cond_bb  = C.B.createBlock(*C.currentFn, C.freshLabel("repeat.cond"));
  auto& exit_bb  = C.B.createBlock(*C.currentFn, C.freshLabel("repeat.exit"));

  C.B.positionAtEnd(preBB);
  C.B.br(body_bb.name);

  C.B.positionAtEnd(&body_bb);
  C.loopStack.push_back({&cond_bb, &exit_bb});
  forEachSequenceItem(n.get_BODY(), [&](const ::bucle::ast::BaseASTNode& stmt) {
    if (C.lowerStmtCallback) C.lowerStmtCallback(&stmt);
  });
  C.loopStack.pop_back();
  if (!blockHasTerminator(C.B.BB)) C.B.br(cond_bb.name);

  C.B.positionAtEnd(&cond_bb);
  if (C.lowerExprCallback) C.lowerExprCallback(n.get_CONDITION());
  ValueId cond = n.get_CONDITION() ? C.val[n.get_CONDITION()] : kNoValue;
  if (cond == kNoValue) cond = C.B.const_i1(true);
  C.B.cond_br(cond, exit_bb.name, body_bb.name);

  C.B.positionAtEnd(&exit_bb);
  return true;
}

bool hook_lower_for_statement(Context& C, const ::bucle::ast::BaseASTNode& base, std::string& err) {
  (void)err;
  const auto& n = static_cast<const ForStatementASTNode&>(base);
  const auto* varIdent = dynamic_cast<const IdentifierASTNode*>(n.get_VARIABLE());
  if (!varIdent) return true;
  const auto* varSym = resolved_symbol(C, *varIdent);
  ensure_symbol_slot(C, varSym);
  ValueId varSlot = slot_for_symbol(C, varSym);
  if (varSlot == kNoValue) return true;
  Type* varType = lower_scalar_type(C, varSym ? varSym->declaredType : nullptr);

  const auto* stepNum = dynamic_cast<const NumberASTNode*>(n.get_STEP_VALUE());
  const long long step = (stepNum && stepNum->get_value() < 0) ? -1LL : 1LL;
  const ICmpPred forPred = (step > 0) ? ICmpPred::SLE : ICmpPred::SGE;

  if (C.lowerExprCallback) C.lowerExprCallback(n.get_INITIALIZATION());
  ValueId initVal = n.get_INITIALIZATION() ? C.val[n.get_INITIALIZATION()] : kNoValue;
  if (initVal != kNoValue) C.B.store_ty(varType, varSlot, initVal);

  auto* preBB     = C.B.BB;
  auto& header_bb = C.B.createBlock(*C.currentFn, C.freshLabel("for.header"));
  auto& body_bb   = C.B.createBlock(*C.currentFn, C.freshLabel("for.body"));
  auto& step_bb   = C.B.createBlock(*C.currentFn, C.freshLabel("for.step"));
  auto& exit_bb   = C.B.createBlock(*C.currentFn, C.freshLabel("for.exit"));

  C.B.positionAtEnd(preBB);
  C.B.br(header_bb.name);

  C.B.positionAtEnd(&header_bb);
  if (C.lowerExprCallback) C.lowerExprCallback(n.get_CONDITION());
  ValueId boundVal = n.get_CONDITION() ? C.val[n.get_CONDITION()] : kNoValue;
  ValueId currI    = C.B.load_ty(varType, varSlot);
  ValueId cmp      = (boundVal != kNoValue) ? C.B.icmp_i64(forPred, currI, boundVal)
                                             : C.B.const_i1(false);
  C.B.cond_br(cmp, body_bb.name, exit_bb.name);

  C.B.positionAtEnd(&body_bb);
  C.loopStack.push_back({&step_bb, &exit_bb});
  if (C.lowerStmtCallback) C.lowerStmtCallback(n.get_BODY());
  C.loopStack.pop_back();
  if (!blockHasTerminator(C.B.BB)) C.B.br(step_bb.name);

  C.B.positionAtEnd(&step_bb);
  ValueId prevI = C.B.load_ty(varType, varSlot);
  ValueId stepV = C.B.const_i64(step);
  C.B.store_ty(varType, varSlot, C.B.add_i64(prevI, stepV));
  C.B.br(header_bb.name);

  C.B.positionAtEnd(&exit_bb);
  return true;
}

bool hook_lower_loop_control_statement(Context& C, const ::bucle::ast::BaseASTNode& base, std::string& err) {
  (void)err;
  const auto& n = static_cast<const LoopControlStatementASTNode&>(base);
  if (C.loopStack.empty()) return true;
  const auto& lctx = C.loopStack.back();
  if (n.get_type() == "break") {
    if (lctx.exit)   C.B.br(lctx.exit->name);
  } else if (n.get_type() == "continue") {
    if (lctx.header) C.B.br(lctx.header->name);
  }
  return true;
}

bool hook_lower_case_statement(Context& C, const ::bucle::ast::BaseASTNode& base, std::string& err) {
  (void)err;
  const auto& n = static_cast<const CaseStatementASTNode&>(base);
  if (C.lowerExprCallback) C.lowerExprCallback(n.get_VALUE());
  ValueId caseVal = n.get_VALUE() ? C.val[n.get_VALUE()] : kNoValue;
  if (caseVal == kNoValue) return true;

  auto* preBB    = C.B.BB;
  auto& merge_bb = C.B.createBlock(*C.currentFn, C.freshLabel("case.merge"));

  BasicBlock* otherwiseBBPtr = nullptr;
  if (n.get_OTHERWISE()) {
    auto& ob = C.B.createBlock(*C.currentFn, C.freshLabel("case.otherwise"));
    otherwiseBBPtr = &ob;
  }
  BasicBlock* finalFallthrough = otherwiseBBPtr ? otherwiseBBPtr : &merge_bb;

  struct ItemEntry { const CaseStatementItemASTNode* item; BasicBlock* body; };
  std::vector<ItemEntry> entries;
  forEachSequenceItem(n.get_CASE_ITEMS(), [&](const ::bucle::ast::BaseASTNode& node) {
    const auto* ci = dynamic_cast<const CaseStatementItemASTNode*>(&node);
    if (!ci) return;
    auto& bb = C.B.createBlock(*C.currentFn, C.freshLabel("case.body"));
    entries.push_back({ci, &bb});
  });

  struct CheckEntry { BasicBlock* checkBB; const ::bucle::ast::BaseASTNode* selector;
                      BasicBlock* bodyBB; BasicBlock* nextBB; };
  std::vector<CheckEntry> checks;
  for (const auto& e : entries) {
    forEachSequenceItem(e.item->get_SELECTORS(), [&](const ::bucle::ast::BaseASTNode& sel) {
      auto& chk = C.B.createBlock(*C.currentFn, C.freshLabel("case.check"));
      checks.push_back({&chk, &sel, e.body, nullptr});
    });
  }
  for (std::size_t i = 0; i < checks.size(); ++i)
    checks[i].nextBB = (i + 1 < checks.size()) ? checks[i + 1].checkBB : finalFallthrough;

  C.B.positionAtEnd(preBB);
  C.B.br(checks.empty() ? finalFallthrough->name : checks[0].checkBB->name);

  for (const auto& chk : checks) {
    C.B.positionAtEnd(chk.checkBB);
    if (C.lowerExprCallback) C.lowerExprCallback(chk.selector);
    ValueId selVal = C.val[chk.selector];
    ValueId cmp    = C.B.icmp_i64(ICmpPred::EQ, caseVal, selVal);
    C.B.cond_br(cmp, chk.bodyBB->name, chk.nextBB->name);
  }
  for (const auto& e : entries) {
    C.B.positionAtEnd(e.body);
    if (C.lowerStmtCallback) C.lowerStmtCallback(e.item->get_STATEMENT());
    if (!blockHasTerminator(C.B.BB)) C.B.br(merge_bb.name);
  }
  if (otherwiseBBPtr) {
    C.B.positionAtEnd(otherwiseBBPtr);
    if (C.lowerStmtCallback) C.lowerStmtCallback(n.get_OTHERWISE());
    if (!blockHasTerminator(C.B.BB)) C.B.br(merge_bb.name);
  }
  C.B.positionAtEnd(&merge_bb);
  return true;
}

bool hook_lower_goto_statement(Context& C, const ::bucle::ast::BaseASTNode& base, std::string& err) {
  (void)err;
  const auto& n = static_cast<const GotoStatementASTNode&>(base);
  const auto* labelId = dynamic_cast<const IdentifierASTNode*>(n.get_LABEL());
  if (!labelId) return true;
  const std::string name = "label." + canonical_id(labelId->get_identifier());
  BasicBlock& labelBB = get_or_create_label_block(C, name);
  if (!blockHasTerminator(C.B.BB)) C.B.br(labelBB.name);
  return true;
}

bool hook_lower_label_entry_point(Context& C, const ::bucle::ast::BaseASTNode& base, std::string& err) {
  (void)err;
  const auto& n = static_cast<const LabelEntryPointASTNode&>(base);
  const auto* labelId = dynamic_cast<const IdentifierASTNode*>(n.get_LABEL());
  if (!labelId) return true;
  const std::string name = "label." + canonical_id(labelId->get_identifier());
  BasicBlock& labelBB = get_or_create_label_block(C, name);
  if (!blockHasTerminator(C.B.BB)) C.B.br(labelBB.name);
  C.B.positionAtEnd(&labelBB);
  if (C.lowerStmtCallback) C.lowerStmtCallback(n.get_STATEMENT());
  return true;
}

bool hook_lower_program_declaration(Context& C, const ::bucle::ast::BaseASTNode& base, std::string& err) {
  (void)err;
  const auto& n = static_cast<const ProgramDeclarationASTNode&>(base);

  // Ensure main function
  Function* mainFn = nullptr;
  for (auto& f : C.M.funcs) if (f.name == "main") { mainFn = &f; break; }
  if (!mainFn) {
    auto* fnT = C.B.typeFn(C.B.typeI32(), {});
    mainFn = &C.B.createFunction("main", fnT);
    BasicBlock& entry = C.B.createBlock(*mainFn, "entry");
    C.B.positionAtEnd(&entry);
    C.currentFn = mainFn;
  }

  // Visit declarations (proc/func/var)
  if (const auto* decls = n.get_DECLARATIONS()) {
    forEachSequenceItem(decls, [&](const ::bucle::ast::BaseASTNode& node) {
      if (C.lowerStmtCallback) C.lowerStmtCallback(&node);
    });
  }

  // Lower main body
  if (const auto* mainNode = n.get_MAIN()) {
    if (C.lowerStmtCallback) C.lowerStmtCallback(mainNode);
  }

  if (!blockHasTerminator(C.B.BB)) {
    auto z = C.B.const_i64(0);
    C.B.ret_i32(z);
  }
  return true;
}

bool hook_lower_procedure_declaration(Context& C, const ::bucle::ast::BaseASTNode& base, std::string& err) {
  (void)err;
  const auto& n = static_cast<const ProcedureDeclarationASTNode&>(base);
  const auto* identNode = dynamic_cast<const IdentifierASTNode*>(n.get_IDENT());
  if (!identNode) return true;
  const auto* sym = resolved_symbol(C, *identNode);
  const std::string fnName = canonical_id(identNode->get_identifier());

  auto paramTypes = collect_param_types(C, n.get_PARAMETERS());
  Type* fnTy = C.B.typeFnV(C.B.typeVoid(), paramTypes);

  Function* fn = nullptr;
  for (auto& f : C.M.funcs) if (f.name == fnName) { fn = &f; break; }
  if (!fn) fn = &C.B.createFunction(fnName, fnTy);
  if (sym) C.symToFn[sym] = fn;

  if (isForwardOrExternal(n.get_IMPLEMENTATION())) return true;
  if (!fn->blocks.empty()) return true;
  lower_subroutine_body(C, n.get_IMPLEMENTATION(), *fn, n.get_PARAMETERS(), nullptr);
  return true;
}

bool hook_lower_function_declaration(Context& C, const ::bucle::ast::BaseASTNode& base, std::string& err) {
  (void)err;
  const auto& n = static_cast<const FunctionDeclarationASTNode&>(base);
  const auto* identNode = dynamic_cast<const IdentifierASTNode*>(n.get_IDENT());
  if (!identNode) return true;
  const auto* sym = resolved_symbol(C, *identNode);
  const std::string fnName = canonical_id(identNode->get_identifier());

  const ::bucle::sem::Type* actualRetSemTy = nullptr;
  if (C.S && n.get_RETURNTYPE()) {
    auto it = C.S->resolvedType.find(n.get_RETURNTYPE());
    if (it != C.S->resolvedType.end()) actualRetSemTy = it->second;
  }
  Type* retTy = lower_scalar_type(C, actualRetSemTy);
  auto paramTypes = collect_param_types(C, n.get_PARAMETERS());
  Type* fnTy = C.B.typeFnV(retTy, paramTypes);

  Function* fn = nullptr;
  for (auto& f : C.M.funcs) if (f.name == fnName) { fn = &f; break; }
  if (!fn) fn = &C.B.createFunction(fnName, fnTy);
  if (sym) C.symToFn[sym] = fn;

  if (isForwardOrExternal(n.get_IMPLEMENTATION())) return true;
  if (!fn->blocks.empty()) return true;
  lower_subroutine_body(C, n.get_IMPLEMENTATION(), *fn, n.get_PARAMETERS(), actualRetSemTy);
  return true;
}

} // namespace

// ---- Hook registry and registration ----

static std::unordered_map<std::string, LoweringHookFn>& hook_registry() {
  static std::unordered_map<std::string, LoweringHookFn>* reg =
      new std::unordered_map<std::string, LoweringHookFn>();
  return *reg;
}

void registerLoweringHook(const std::string& name, LoweringHookFn fn) {
  hook_registry()[name] = fn;
}

LoweringHookFn findLoweringHook(const std::string& name) {
  auto it = hook_registry().find(name);
  return it != hook_registry().end() ? it->second : nullptr;
}

void register_pascalli_lowering_hooks() {
  registerLoweringHook("lower_number_node",              &hook_lower_number_node);
  registerLoweringHook("lower_identifier",               &hook_lower_identifier);
  registerLoweringHook("lower_unary_operator",           &hook_lower_unary_operator);
  registerLoweringHook("lower_binary_operator",          &hook_lower_binary_operator);
  registerLoweringHook("lower_function_call",            &hook_lower_function_call);
  registerLoweringHook("lower_assignment_statement",     &hook_lower_assignment_statement);
  registerLoweringHook("lower_compound_statement",       &hook_lower_compound_statement);
  registerLoweringHook("lower_procedure_call_statement", &hook_lower_procedure_call_statement);
  registerLoweringHook("lower_var_declaration_item",     &hook_lower_var_declaration_item);
  registerLoweringHook("lower_var_declaration_block",    &hook_lower_var_declaration_block);
  registerLoweringHook("lower_if_statement",             &hook_lower_if_statement);
  registerLoweringHook("lower_while_statement",          &hook_lower_while_statement);
  registerLoweringHook("lower_repeat_statement",         &hook_lower_repeat_statement);
  registerLoweringHook("lower_for_statement",            &hook_lower_for_statement);
  registerLoweringHook("lower_loop_control_statement",   &hook_lower_loop_control_statement);
  registerLoweringHook("lower_case_statement",           &hook_lower_case_statement);
  registerLoweringHook("lower_goto_statement",           &hook_lower_goto_statement);
  registerLoweringHook("lower_label_entry_point",        &hook_lower_label_entry_point);
  registerLoweringHook("lower_program_declaration",      &hook_lower_program_declaration);
  registerLoweringHook("lower_procedure_declaration",    &hook_lower_procedure_declaration);
  registerLoweringHook("lower_function_declaration",     &hook_lower_function_declaration);
}

} // namespace bucle::langs::pascalli::lowering
