// =============================================
// File: src/compiler/lowering/ops/lower_ops.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/lowering/ops/lower_ops.hpp>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/bir/instruction.hpp>
#include <bucle/compiler/bir/module.hpp>
#include <bucle/compiler/frontend/ast/ast_node_factory.hpp>
#include <bucle/compiler/sem/builtin.hpp>
#include <bucle/compiler/sem/context.hpp>
#include <bucle/compiler/sem/helpers.hpp>
#include <bucle/compiler/sem/names.hpp>
#include <bucle/compiler/sem/symbol.hpp>
#include <bucle/compiler/sem/type.hpp>

#include <algorithm>
#include <string>
#include <unordered_set>
#include <vector>

using namespace bucle::bir;

namespace bucle::lower::ops {
namespace {

// ============================================================
// Private helpers — used internally by all impl_* functions.
// These are intentionally not exposed in the header; callers
// interact only through the impl_* interface.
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
    case ::bucle::sem::TypeKind::Record: {
      std::vector<Type*> fieldBirTypes;
      fieldBirTypes.reserve(ty->fieldTypes.size());
      for (const auto* ft : ty->fieldTypes)
        fieldBirTypes.push_back(bir_type(C, ft));
      return C.B.typeStruct(ty->name, fieldBirTypes);
    }
    case ::bucle::sem::TypeKind::Pointer:
      return C.B.typePtr(bir_type(C, ty->pointeeType));
    case ::bucle::sem::TypeKind::Enum:
    case ::bucle::sem::TypeKind::Char:
    case ::bucle::sem::TypeKind::Byte:
    case ::bucle::sem::TypeKind::Shortint:
    case ::bucle::sem::TypeKind::Word:
    case ::bucle::sem::TypeKind::Longword:
      return C.B.typeI64();
    case ::bucle::sem::TypeKind::Subrange:
      return bir_type(C, ty->subrangeBase);
    case ::bucle::sem::TypeKind::Set:
      // A set variable is a [W x i64] word array on the stack.
      // The BIR type for the slot pointer is ptr-to-i64.
      return C.B.typePtr(C.B.typeI64());
    case ::bucle::sem::TypeKind::Procedure: {
      // sem: params[0..n-1] = parameter types; paramModes parallel
      std::vector<Type*> paramBirTypes;
      paramBirTypes.reserve(ty->params.size());
      for (std::size_t i = 0; i < ty->params.size(); ++i) {
        Type* pt = bir_type(C, ty->params[i]);
        if (i < ty->paramModes.size()) {
          const auto m = ty->paramModes[i];
          if (m == ::bucle::sem::ParamMode::Var || m == ::bucle::sem::ParamMode::Out)
            pt = C.B.typePtr(pt);
        }
        paramBirTypes.push_back(pt);
      }
      return C.B.typePtr(C.B.typeFnV(C.B.typeVoid(), paramBirTypes));
    }
    case ::bucle::sem::TypeKind::Function: {
      // sem: params[0] = return type, params[1..n-1] = parameter types;
      // paramModes[i] corresponds to params[i+1]
      Type* retTy = ty->params.empty() ? C.B.typeVoid() : bir_type(C, ty->params[0]);
      std::vector<Type*> paramBirTypes;
      paramBirTypes.reserve(ty->params.size() > 1 ? ty->params.size() - 1 : 0);
      for (std::size_t i = 1; i < ty->params.size(); ++i) {
        Type* pt = bir_type(C, ty->params[i]);
        const std::size_t modeIdx = i - 1;
        if (modeIdx < ty->paramModes.size()) {
          const auto m = ty->paramModes[modeIdx];
          if (m == ::bucle::sem::ParamMode::Var || m == ::bucle::sem::ParamMode::Out)
            pt = C.B.typePtr(pt);
        }
        paramBirTypes.push_back(pt);
      }
      return C.B.typePtr(C.B.typeFnV(retTy, paramBirTypes));
    }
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
    // Flatten multi-dimensional arrays: multiply all dimension sizes and use
    // the scalar element type. a[1..3] of a[1..4] of integer → alloca(i64, 12).
    long long totalCount = 1;
    const ::bucle::sem::Type* cursor = ty;
    while (cursor && cursor->kind == ::bucle::sem::TypeKind::Array) {
      totalCount *= cursor->highBound - cursor->lowBound + 1;
      cursor = cursor->elementType;
    }
    Type* elemTy = bir_type(C, cursor);
    C.slots[sym] = C.B.alloca_array(elemTy, C.B.const_i64(totalCount));
  } else if (ty && ty->kind == ::bucle::sem::TypeKind::Set) {
    // A set is a [W x i64] word array; W = ceil((high-low+1)/64).
    const long long W = ::bucle::sem::helpers::setWordCount(ty);
    C.slots[sym] = C.B.alloca_array(C.B.typeI64(), C.B.const_i64(W));
  } else if (ty && ty->kind == ::bucle::sem::TypeKind::String) {
    // String slot holds a PascalString* (heap pointer). Initialize to null so
    // the copy-on-assign free(old) is null-safe on the first assignment.
    Type* strPtrTy = C.B.typePtr(C.B.typeI8());
    ValueId slot = C.B.alloca_ty(strPtrTy);
    C.B.store_ty(strPtrTy, slot, C.B.ptr_null(strPtrTy));
    C.slots[sym] = slot;
  } else {
    C.slots[sym] = C.B.alloca_ty(bir_type(C, ty));
  }
}

static std::string canon_op(std::string_view text) {
  return ::bucle::sem::canonicalize_name(text, false);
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

static Function* ensure_fn(LoweringContext& C, const std::string& name,
                            Type* ret, std::initializer_list<Type*> params) {
  for (auto& f : C.M.funcs) if (f.name == name) return &f;
  return &C.B.createFunction(name, C.B.typeFn(ret, params));
}

static bool is_ref_param(const ::bucle::sem::Symbol* calleeSym, std::size_t argIdx) {
  if (!calleeSym || !calleeSym->declaredType) return false;
  const auto& modes = calleeSym->declaredType->paramModes;
  if (argIdx >= modes.size()) return false;
  return modes[argIdx] == ::bucle::sem::ParamMode::Var ||
         modes[argIdx] == ::bucle::sem::ParamMode::Out;
}

// True when the parameter at argIdx expects a function or procedure pointer.
// Sem convention: Procedure params → params[argIdx]; Function params → params[argIdx+1]
// (params[0] is the return type for Function).
static bool is_fnptr_param(const ::bucle::sem::Symbol* calleeSym, std::size_t argIdx) {
  if (!calleeSym || !calleeSym->declaredType) return false;
  const auto& ty = *calleeSym->declaredType;
  const std::size_t idx = (ty.kind == ::bucle::sem::TypeKind::Function)
                          ? argIdx + 1 : argIdx;
  if (idx >= ty.params.size()) return false;
  const auto k = ty.params[idx]->kind;
  return k == ::bucle::sem::TypeKind::Function ||
         k == ::bucle::sem::TypeKind::Procedure;
}

// Collect BIR argument values for a call, passing addresses for var/out params.
// When evalPerArg is true, evaluate each argument node individually via
// lowerExprCallback instead of relying on a prior bulk evaluation.
// Function/procedure-pointer parameter positions are NEVER evaluated through the
// callback — this prevents Change 1 in impl_load_symbol_value from emitting a
// spurious indirect call before the correct pointer is determined here.
static std::vector<ValueId> collect_call_args(
    LoweringContext& C,
    const ::bucle::ast::BaseASTNode* argsHead,
    const ::bucle::sem::Symbol* calleeSym,
    bool evalPerArg = false) {
  std::vector<ValueId> callArgs;
  const auto argNodes = collect_sequence_items(argsHead);
  for (std::size_t i = 0; i < argNodes.size(); ++i) {
    const auto* arg = argNodes[i];
    if (is_ref_param(calleeSym, i)) {
      // Evaluate the arg subtree when driving per-argument: needed for complex
      // lvalues (array subscripts, field accesses) that populate C.addr.
      if (evalPerArg && C.lowerExprCallback) C.lowerExprCallback(arg);
      // Pass address: check addr map first (e.g., array element), then symbol slot.
      ValueId addrV = kNoValue;
      auto ait = C.addr.find(arg);
      if (ait != C.addr.end()) {
        addrV = ait->second;
      } else {
        const auto* argSym = resolved_symbol(C, arg);
        if (argSym) addrV = slot_for(C, argSym);
      }
      if (addrV != kNoValue) callArgs.push_back(addrV);
    } else if (is_fnptr_param(calleeSym, i)) {
      // Parameter expects a function/procedure pointer. The callback is never
      // called for this position — for evalPerArg callers this prevents Change 1
      // in impl_load_symbol_value from emitting a spurious indirect call; for
      // pre-evaluated callers the correct pointer is still determined here.
      // All four argument shapes are handled directly from the symbol:
      const auto* argSym = resolved_symbol(C, arg);
      ValueId fnPtrV = kNoValue;
      if (argSym && argSym->kind == ::bucle::sem::SymbolKind::Function) {
        // Named function sym: emit fn_addr using the expected parameter type.
        auto fnIt = C.symToFn.find(argSym);
        if (fnIt != C.symToFn.end()) {
          const auto& ty = *calleeSym->declaredType;
          const std::size_t idx = (ty.kind == ::bucle::sem::TypeKind::Function)
                                  ? i + 1 : i;
          Type* fnPtrTy = idx < ty.params.size()
                          ? bir_type(C, ty.params[idx]) : nullptr;
          if (fnPtrTy) fnPtrV = C.B.fn_addr(fnIt->second->name, fnPtrTy);
        }
      } else if (argSym && argSym->kind == ::bucle::sem::SymbolKind::Procedure) {
        // Named procedure sym: emit fn_addr.
        auto fnIt = C.symToFn.find(argSym);
        if (fnIt != C.symToFn.end()) {
          Type* fnPtrTy = bir_type(C, argSym->declaredType);
          fnPtrV = C.B.fn_addr(fnIt->second->name, fnPtrTy);
        }
      } else if (argSym &&
                 (argSym->kind == ::bucle::sem::SymbolKind::Variable ||
                  argSym->kind == ::bucle::sem::SymbolKind::Parameter) &&
                 argSym->declaredType &&
                 (argSym->declaredType->kind == ::bucle::sem::TypeKind::Function ||
                  argSym->declaredType->kind == ::bucle::sem::TypeKind::Procedure)) {
        // Function or procedure variable: load the slot pointer directly.
        ensure_slot(C, argSym);
        ValueId slot = slot_for(C, argSym);
        if (slot != kNoValue) {
          Type* fnPtrTy = bir_type(C, argSym->declaredType);
          fnPtrV = C.B.load_ty(fnPtrTy, slot);
        }
      }
      if (fnPtrV != kNoValue)
        callArgs.push_back(fnPtrV);
    } else {
      if (evalPerArg && C.lowerExprCallback) C.lowerExprCallback(arg);
      auto vit = C.val.find(arg);
      if (vit != C.val.end()) callArgs.push_back(vit->second);
    }
  }
  return callArgs;
}

static bool is_forward_or_external(const ::bucle::ast::BaseASTNode* impl) {
  if (!impl) return true;
  const ::bucle::ast::BaseASTNode* item = nullptr;
  if (!impl->getField("ITEM", item) || !item) return false;
  std::string text;
  if (!item->getFieldStr("text", text)) return false;
  return text == "forward" || text == "external";
}

// L1b-4: emit arc_release for every string-typed Variable slot in C.slots.
// Called at scope-exit for both the program body and subroutine bodies.
// Parameters are excluded (kind != Variable); the function result slot is also
// excluded because its symbol has kind == Function, not Variable.
// Releases are emitted in alphabetical order by symbol name so that the BIR/IR
// output is identical between dynamic and hardcoded compilation modes.
static void emit_string_scope_releases(LoweringContext& C) {
  auto* strPtrTy = C.B.typePtr(C.B.typeI8());
  std::vector<std::pair<std::string, ValueId>> toRelease;
  for (const auto& [sym, slot] : C.slots) {
    if (!sym || sym->kind != ::bucle::sem::SymbolKind::Variable) continue;
    if (!sym->declaredType ||
        sym->declaredType->kind != ::bucle::sem::TypeKind::String) continue;
    toRelease.emplace_back(sym->name, slot);
  }
  std::sort(toRelease.begin(), toRelease.end(),
            [](const auto& a, const auto& b) { return a.first < b.first; });
  for (const auto& [name, slot] : toRelease)
    C.B.arc_release(C.B.load_ty(strPtrTy, slot));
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
  // L1b-4: isolate this function's slots so scope-exit releases only touch locals.
  auto  savedSlots   = std::move(C.slots);
  C.slots.clear();

  C.loopStack.clear();
  C.labelBlocks.clear();
  C.resultSlot  = kNoValue;
  C.resultType  = retType;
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
      const bool isByRef = (sym->paramMode == ::bucle::sem::ParamMode::Var ||
                            sym->paramMode == ::bucle::sem::ParamMode::Out);
      if (isByRef) {
        // Reference param: the argument is a pointer to the caller's variable.
        // Store the pointer directly in slots; load_symbol_value and lower_assign
        // treat C.slots[sym] as an address, so dereference happens naturally.
        Type* elemTy = bir_type(C, sym->declaredType);
        Type* ptrTy  = C.B.typePtr(elemTy);
        C.slots[sym] = C.B.arg(paramIdx++, ptrTy);
      } else {
        // Value/const param: copy into a local slot.
        Type* paramTy = bir_type(C, sym->declaredType);
        ValueId argVal = C.B.arg(paramIdx++, paramTy);
        ValueId slot   = C.B.alloca_ty(paramTy);
        C.slots[sym]   = slot;
        C.B.store_ty(paramTy, slot, argVal);
      }
    }
  }

  if (retType && retType->kind != ::bucle::sem::TypeKind::Void) {
    Type* rty = bir_type(C, retType);
    C.resultSlot = C.B.alloca_ty(rty);
    // Null-init string result slots so copy-on-assign free(old) is null-safe.
    if (retType->kind == ::bucle::sem::TypeKind::String)
      C.B.store_ty(rty, C.resultSlot, C.B.ptr_null(rty));
  }

  for (const auto* stmt : collect_sequence_items(impl))
    if (C.lowerStmtCallback) C.lowerStmtCallback(stmt);

  if (!block_has_terminator(C.B.BB)) {
    emit_string_scope_releases(C);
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
  C.slots        = std::move(savedSlots);
}

} // namespace

// ============================================================
// impl_* function bodies
// ============================================================

void impl_emit_const_cstr(LoweringContext& C,
                          const ::bucle::ast::BaseASTNode& node,
                          const std::string& fieldName,
                          const std::string& literalValue) {
  std::string text;
  if (!fieldName.empty())
    node.getFieldStr(fieldName, text);
  else
    text = literalValue;
  // Wrap the compile-time char data in a heap PascalString (L1a representation).
  auto* strPtrTy = C.B.typePtr(C.B.typeI8());
  Function* fn = ensure_fn(C, "pascal_string_from_literal", strPtrTy,
                            {strPtrTy, C.B.typeI64()});
  ValueId cstrV = C.B.const_cstr(text);
  ValueId lenV  = C.B.const_i64(static_cast<long long>(text.size()));
  C.val[&node]  = C.B.call(*fn, {cstrV, lenV}, strPtrTy);
}

void impl_emit_const_i1(LoweringContext& C,
                        const ::bucle::ast::BaseASTNode& node,
                        const std::string& fieldName,
                        bool literalValue) {
  bool val = literalValue;
  if (!fieldName.empty()) {
    std::string text;
    node.getFieldStr(fieldName, text);
    val = (text == "true" || text == "1");
  }
  C.val[&node] = C.B.const_i1(val);
}

void impl_emit_number_const(LoweringContext& C,
                            const ::bucle::ast::BaseASTNode& node,
                            const std::string& valueField) {
  double d = 0.0;
  node.getField(valueField, d);
  const auto* ty = resolved_type(C, &node);
  if (ty && ty->kind == ::bucle::sem::TypeKind::Real)
    C.val[&node] = C.B.const_f64(d);
  else
    C.val[&node] = C.B.const_i64(static_cast<long long>(d));
}

void impl_load_symbol_value(LoweringContext& C,
                            const ::bucle::ast::BaseASTNode& node,
                            const std::string& roleField,
                            const std::string& addrRole,
                            const std::vector<std::pair<::bucle::sem::BuiltinKind,
                                                        std::string>>& inputFns) {
  if (!inputFns.empty() && C.S) {
    auto callIt = C.S->resolvedCall.find(&node);
    if (callIt != C.S->resolvedCall.end()) {
      for (const auto& [kind, fnName] : inputFns) {
        if (callIt->second.builtin == kind) {
          std::string role;
          node.getFieldStr(roleField, role);
          if (role != "func_callee" && role != "procedure_callee") {
            const auto* retSemTy = resolved_type(C, &node);
            Type* retBirTy = bir_type(C, retSemTy);
            Function* fn = ensure_fn(C, fnName, retBirTy, {});
            C.val[&node] = C.B.call_v(*fn, {}, retBirTy);
          }
          return;
        }
      }
    }
  }

  const auto* sym = resolved_symbol(C, &node);
  if (!sym) return;

  if (sym->kind == ::bucle::sem::SymbolKind::Function) {
    auto fnIt = C.symToFn.find(sym);
    const bool isCurrentFn = (fnIt != C.symToFn.end() && fnIt->second == C.currentFn);
    if (isCurrentFn && C.resultSlot != kNoValue) {
      std::string role;
      node.getFieldStr(roleField, role);
      if (role == addrRole)
        C.addr[&node] = C.resultSlot;
      else
        C.val[&node] = C.B.load_ty(bir_type(C, C.resultType), C.resultSlot);
    } else if (!isCurrentFn && fnIt != C.symToFn.end()) {
      std::string role;
      node.getFieldStr(roleField, role);
      if (role != "func_callee" && role != "procedure_callee") {
        // Function identifier used in value position: zero-arg call (Pascal idiom).
        // Proc-var assignment from a Function sym is handled in impl_lower_assign.
        const auto* fty = sym->declaredType;
        Type* ret = (fty && fty->kind == ::bucle::sem::TypeKind::Function
                     && !fty->params.empty())
                    ? bir_type(C, fty->params.front())
                    : C.B.typeVoid();
        C.val[&node] = C.B.call_v(*fnIt->second, {}, ret);
      }
    }
    return;
  }

  if (sym->kind == ::bucle::sem::SymbolKind::Procedure) {
    std::string role;
    node.getFieldStr(roleField, role);
    if (role != "procedure_callee") {
      // Procedure identifier used as a proc-var value: take its address.
      auto fnIt = C.symToFn.find(sym);
      if (fnIt != C.symToFn.end()) {
        Type* fnPtrTy = bir_type(C, sym->declaredType);
        C.val[&node] = C.B.fn_addr(fnIt->second->name, fnPtrTy);
      }
    }
    return;
  }

  if (sym->kind == ::bucle::sem::SymbolKind::Constant) {
    if (C.S) {
      auto it = C.S->constValue.find(&node);
      // Fall back to the declaration node when the use-site has no entry.
      // This covers enum values, whose constValue is set on the decl node
      // by resolve_enum_type_spec but not propagated to every use site.
      if (it == C.S->constValue.end() && sym->declNode)
        it = C.S->constValue.find(sym->declNode);
      if (it != C.S->constValue.end() &&
          it->second.kind == ::bucle::sem::ConstValue::Kind::Int)
        C.val[&node] = C.B.const_i64(it->second.intValue);
    }
    return;
  }

  // Change 1 — Variable/Parameter with Function declared type in value context:
  // call through (indirect call) rather than loading the raw pointer.
  // Proc-var-to-proc-var assignment (p := f) is intercepted in impl_lower_assign
  // before lowerExprCallback fires, so it never reaches this point.
  if ((sym->kind == ::bucle::sem::SymbolKind::Variable ||
       sym->kind == ::bucle::sem::SymbolKind::Parameter) &&
      sym->declaredType &&
      sym->declaredType->kind == ::bucle::sem::TypeKind::Function) {
    std::string role;
    node.getFieldStr(roleField, role);
    if (role != addrRole && role != "func_callee" && role != "procedure_callee"
        && role != "array_base" && role != "record_base") {
      ensure_slot(C, sym);
      ValueId slot = slot_for(C, sym);
      if (slot == kNoValue) return;
      Type* fnPtrTy = bir_type(C, sym->declaredType);
      ValueId fnPtr = C.B.load_ty(fnPtrTy, slot);
      Type* fnTy = (fnPtrTy && fnPtrTy->kind == TypeKind::Ptr
                    && !fnPtrTy->params.empty())
                   ? fnPtrTy->params[0] : nullptr;
      if (!fnTy || fnTy->kind != TypeKind::Function) return;
      C.val[&node] = C.B.call_indirect_v(fnTy, fnPtr, {});
      return;
    }
  }

  // Set-typed variable: the alloca slot IS the word-array pointer; expose it directly.
  // Never load through the slot — the pointer itself is the set value.
  if (sym->declaredType &&
      sym->declaredType->kind == ::bucle::sem::TypeKind::Set) {
    std::string role;
    node.getFieldStr(roleField, role);
    ensure_slot(C, sym);
    ValueId slot = slot_for(C, sym);
    if (slot == kNoValue) return;
    if (role == addrRole)
      C.addr[&node] = slot;
    else
      C.val[&node] = slot;
    return;
  }

  ensure_slot(C, sym);
  ValueId slot2 = slot_for(C, sym);
  if (slot2 == kNoValue) return;

  std::string role;
  node.getFieldStr(roleField, role);
  if (role == addrRole)
    C.addr[&node] = slot2;
  else if (role != "array_base" && role != "record_base")
    C.val[&node] = C.B.load_ty(bir_type(C, sym->declaredType), slot2);
}

void impl_emit_unary_op(LoweringContext& C,
                        const ::bucle::ast::BaseASTNode& node,
                        const std::string& operField,
                        const std::string& operandField) {
  std::string oper;
  node.getFieldStr(operField, oper);
  oper = canon_op(oper);
  const auto* operandNode = child_field(node, operandField);
  ValueId v = operandNode ? C.val[operandNode] : kNoValue;
  const auto* ty = resolved_type(C, &node);

  if (oper == "+") { C.val[&node] = v; return; }
  if (oper == "-") {
    if (ty && ty->kind == ::bucle::sem::TypeKind::Real)
      C.val[&node] = C.B.sub_f64(C.B.const_f64(0.0), v);
    else
      C.val[&node] = C.B.sub_i64(C.B.const_i64(0), v);
    return;
  }
  if (oper == "not") {
    if (ty && ty->kind == ::bucle::sem::TypeKind::Boolean)
      C.val[&node] = C.B.xor_i64(v, C.B.const_i1(true));
    else
      C.val[&node] = C.B.not_i64(v);
    return;
  }
  C.val[&node] = v;
}

void impl_emit_binary_op(LoweringContext& C,
                         const ::bucle::ast::BaseASTNode& node,
                         const std::string& operField,
                         const std::string& lhsField,
                         const std::string& rhsField) {
  std::string oper;
  node.getFieldStr(operField, oper);
  oper = canon_op(oper);
  const auto* lhsNode = child_field(node, lhsField);
  const auto* rhsNode = child_field(node, rhsField);
  ValueId L = lhsNode ? C.val[lhsNode] : kNoValue;
  ValueId R = rhsNode ? C.val[rhsNode] : kNoValue;
  const auto* nTy = resolved_type(C, &node);
  const auto* lTy = resolved_type(C, lhsNode);
  const bool fp    = nTy && nTy->kind == ::bucle::sem::TypeKind::Real;
  const bool fpCmp = lTy && lTy->kind == ::bucle::sem::TypeKind::Real;

  // Set membership: x in S → bit test.
  // Bit positions use the element value directly as the absolute bit index
  // (baseLow = 0 convention), matching impl_lower_set_literal.
  if (oper == "in") {
    const auto* setTy = resolved_type(C, rhsNode);
    if (setTy && setTy->kind == ::bucle::sem::TypeKind::Set) {
      ValueId wordIdx = C.B.lshr_i64(L, C.B.const_i64(6));
      ValueId bitIdx  = C.B.and_i64(L, C.B.const_i64(63));
      ValueId wordPtr = C.B.gep(C.B.typeI64(), R, wordIdx);
      ValueId word    = C.B.load_ty(C.B.typeI64(), wordPtr);
      ValueId shifted = C.B.lshr_i64(word, bitIdx);
      ValueId bit     = C.B.and_i64(shifted, C.B.const_i64(1));
      C.val[&node]    = C.B.icmp_i64(ICmpPred::NE, bit, C.B.const_i64(0));
    } else {
      C.val[&node] = C.B.const_i1(false);
    }
    return;
  }
  // Set arithmetic: union (+), intersection (*), difference (-)
  if (nTy && nTy->kind == ::bucle::sem::TypeKind::Set) {
    const long long W  = ::bucle::sem::helpers::setWordCount(nTy);
    ValueId result     = C.B.alloca_array(C.B.typeI64(), C.B.const_i64(W));
    for (long long wi = 0; wi < W; ++wi) {
      ValueId lPtr  = C.B.gep(C.B.typeI64(), L, C.B.const_i64(wi));
      ValueId rPtr  = C.B.gep(C.B.typeI64(), R, C.B.const_i64(wi));
      ValueId lWord = C.B.load_ty(C.B.typeI64(), lPtr);
      ValueId rWord = C.B.load_ty(C.B.typeI64(), rPtr);
      ValueId res   = kNoValue;
      if      (oper == "+") res = C.B.or_i64(lWord, rWord);
      else if (oper == "*") res = C.B.and_i64(lWord, rWord);
      else if (oper == "-") res = C.B.and_i64(lWord, C.B.xor_i64(rWord, C.B.const_i64(-1)));
      if (res == kNoValue) res = C.B.const_i64(0);
      C.B.store_ty(C.B.typeI64(), C.B.gep(C.B.typeI64(), result, C.B.const_i64(wi)), res);
    }
    C.val[&node] = result;
    return;
  }
  if (oper == "*")   { C.val[&node] = fp ? C.B.mul_f64(L,R)  : C.B.mul_i64(L,R);  return; }
  if (oper == "/")   { C.val[&node] = fp ? C.B.fdiv_f64(L,R) : C.B.sdiv_i64(L,R); return; }
  if (oper == "div") { C.val[&node] = C.B.sdiv_i64(L,R); return; }
  if (oper == "mod") { C.val[&node] = C.B.srem_i64(L,R); return; }
  if (oper == "and") {
    const bool boolAnd = nTy && nTy->kind == ::bucle::sem::TypeKind::Boolean;
    if (boolAnd && C.currentFn) {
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
      C.val[&node] = C.B.load_ty(C.B.typeI1(), slot);
      return;
    }
    C.val[&node] = C.B.and_i64(L,R);
    return;
  }
  if (oper == "shr" || oper == ">>") { C.val[&node] = C.B.lshr_i64(L,R); return; }
  if (oper == "shl" || oper == "<<") { C.val[&node] = C.B.shl_i64(L,R);  return; }
  if (oper == "+")   { C.val[&node] = fp ? C.B.add_f64(L,R)  : C.B.add_i64(L,R);  return; }
  if (oper == "-")   { C.val[&node] = fp ? C.B.sub_f64(L,R)  : C.B.sub_i64(L,R);  return; }
  if (oper == "or")  {
    const bool boolOr = nTy && nTy->kind == ::bucle::sem::TypeKind::Boolean;
    if (boolOr && C.currentFn) {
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
      C.val[&node] = C.B.load_ty(C.B.typeI1(), slot);
      return;
    }
    C.val[&node] = C.B.or_i64(L,R);
    return;
  }
  if (oper == "xor") { C.val[&node] = C.B.xor_i64(L,R);  return; }
  if (fpCmp) {
    if (oper == "=")  { C.val[&node] = C.B.fcmp_f64(ICmpPred::EQ, L,R);  return; }
    if (oper == "<>") { C.val[&node] = C.B.fcmp_f64(ICmpPred::NE, L,R);  return; }
    if (oper == "<")  { C.val[&node] = C.B.fcmp_f64(ICmpPred::SLT,L,R);  return; }
    if (oper == "<=") { C.val[&node] = C.B.fcmp_f64(ICmpPred::SLE,L,R);  return; }
    if (oper == ">")  { C.val[&node] = C.B.fcmp_f64(ICmpPred::SGT,L,R);  return; }
    if (oper == ">=") { C.val[&node] = C.B.fcmp_f64(ICmpPred::SGE,L,R);  return; }
  } else {
    // String equality: use content comparison, not pointer comparison.
    if (lTy && lTy->kind == ::bucle::sem::TypeKind::String) {
      auto* strPtrTy = C.B.typePtr(C.B.typeI8());
      Function* eqFn = ensure_fn(C, "pascal_string_eq", C.B.typeI64(), {strPtrTy, strPtrTy});
      ValueId eqI64  = C.B.call_v(*eqFn, std::vector<ValueId>{L, R}, C.B.typeI64());
      if (oper == "=")  { C.val[&node] = C.B.icmp_i64(ICmpPred::NE, eqI64, C.B.const_i64(0)); return; }
      if (oper == "<>") { C.val[&node] = C.B.icmp_i64(ICmpPred::EQ, eqI64, C.B.const_i64(0)); return; }
    }
    if (oper == "=")  { C.val[&node] = C.B.icmp_i64(ICmpPred::EQ, L,R);  return; }
    if (oper == "<>") { C.val[&node] = C.B.icmp_i64(ICmpPred::NE, L,R);  return; }
    if (oper == "<")  { C.val[&node] = C.B.icmp_i64(ICmpPred::SLT,L,R);  return; }
    if (oper == "<=") { C.val[&node] = C.B.icmp_i64(ICmpPred::SLE,L,R);  return; }
    if (oper == ">")  { C.val[&node] = C.B.icmp_i64(ICmpPred::SGT,L,R);  return; }
    if (oper == ">=") { C.val[&node] = C.B.icmp_i64(ICmpPred::SGE,L,R);  return; }
  }
  C.val[&node] = L;
}

static void emit_std_function(LoweringContext& C,
                              const ::bucle::ast::BaseASTNode& node,
                              ::bucle::sem::BuiltinKind builtin,
                              const std::string& argumentsField) {
  const auto* argsHead = child_field(node, argumentsField);
  const auto items = collect_sequence_items(argsHead);
  if (items.empty()) return;
  const auto* arg0 = items[0];
  ValueId argV = C.val.count(arg0) ? C.val[arg0] : kNoValue;
  if (argV == kNoValue) return;
  const auto* argTy = resolved_type(C, arg0);
  const bool isReal = argTy && argTy->kind == ::bucle::sem::TypeKind::Real;
  const bool isBool = argTy && argTy->kind == ::bucle::sem::TypeKind::Boolean;

  using Bk = ::bucle::sem::BuiltinKind;
  switch (builtin) {
    case Bk::Abs: {
      if (isReal) {
        Function* fn = ensure_fn(C, "pascal_abs_f64", C.B.typeF64(), {C.B.typeF64()});
        C.val[&node] = C.B.call(*fn, {argV}, C.B.typeF64());
      } else {
        Function* fn = ensure_fn(C, "pascal_abs_i64", C.B.typeI64(), {C.B.typeI64()});
        C.val[&node] = C.B.call(*fn, {argV}, C.B.typeI64());
      }
      break;
    }
    case Bk::Sqr:
      C.val[&node] = isReal ? C.B.mul_f64(argV, argV) : C.B.mul_i64(argV, argV);
      break;
    case Bk::Trunc: {
      Function* fn = ensure_fn(C, "pascal_trunc", C.B.typeI64(), {C.B.typeF64()});
      C.val[&node] = C.B.call(*fn, {argV}, C.B.typeI64());
      break;
    }
    case Bk::Round: {
      Function* fn = ensure_fn(C, "pascal_round", C.B.typeI64(), {C.B.typeF64()});
      C.val[&node] = C.B.call(*fn, {argV}, C.B.typeI64());
      break;
    }
    case Bk::Sqrt: {
      Function* fn = ensure_fn(C, "pascal_sqrt", C.B.typeF64(), {C.B.typeF64()});
      C.val[&node] = C.B.call(*fn, {argV}, C.B.typeF64());
      break;
    }
    case Bk::Pred:
      C.val[&node] = C.B.sub_i64(argV, C.B.const_i64(1));
      break;
    case Bk::Succ:
      C.val[&node] = C.B.add_i64(argV, C.B.const_i64(1));
      break;
    case Bk::Ord: {
      if (isBool) {
        Function* fn = ensure_fn(C, "pascal_ord_bool", C.B.typeI64(), {C.B.typeI1()});
        C.val[&node] = C.B.call(*fn, {argV}, C.B.typeI64());
      } else {
        C.val[&node] = argV;
      }
      break;
    }
    case Bk::Chr:
      // chr(n): n is i64; char is also i64 in BIR — identity conversion.
      C.val[&node] = argV;
      break;
    case Bk::Length: {
      auto* strPtrTy = C.B.typePtr(C.B.typeI8());
      Function* fn = ensure_fn(C, "pascal_string_length", C.B.typeI64(), {strPtrTy});
      C.val[&node] = C.B.call(*fn, {argV}, C.B.typeI64());
      break;
    }
    case Bk::Concat: {
      if (items.size() < 2) break;
      ValueId a1 = C.val.count(items[1]) ? C.val[items[1]] : kNoValue;
      if (a1 == kNoValue) break;
      auto* strPtrTy = C.B.typePtr(C.B.typeI8());
      Function* fn = ensure_fn(C, "pascal_string_concat", strPtrTy, {strPtrTy, strPtrTy});
      std::vector<ValueId> args2 = {argV, a1};
      C.val[&node] = C.B.call_v(*fn, args2, strPtrTy);
      break;
    }
    case Bk::Copy: {
      if (items.size() < 3) break;
      ValueId a1 = C.val.count(items[1]) ? C.val[items[1]] : kNoValue;
      ValueId a2 = C.val.count(items[2]) ? C.val[items[2]] : kNoValue;
      if (a1 == kNoValue || a2 == kNoValue) break;
      auto* strPtrTy = C.B.typePtr(C.B.typeI8());
      Function* fn = ensure_fn(C, "pascal_string_copy", strPtrTy,
                                {strPtrTy, C.B.typeI64(), C.B.typeI64()});
      std::vector<ValueId> args3 = {argV, a1, a2};
      C.val[&node] = C.B.call_v(*fn, args3, strPtrTy);
      break;
    }
    case Bk::Pos: {
      if (items.size() < 2) break;
      ValueId a1 = C.val.count(items[1]) ? C.val[items[1]] : kNoValue;
      if (a1 == kNoValue) break;
      auto* strPtrTy = C.B.typePtr(C.B.typeI8());
      Function* fn = ensure_fn(C, "pascal_string_pos", C.B.typeI64(), {strPtrTy, strPtrTy});
      std::vector<ValueId> args2 = {argV, a1};
      C.val[&node] = C.B.call_v(*fn, args2, C.B.typeI64());
      break;
    }
    case Bk::Insert: {
      // Insert(sub, s, pos): in-place; sub=items[0], s=items[1], pos=items[2].
      if (items.size() < 3) break;
      ValueId s   = C.val.count(items[1]) ? C.val[items[1]] : kNoValue;
      ValueId pos = C.val.count(items[2]) ? C.val[items[2]] : kNoValue;
      if (s == kNoValue || pos == kNoValue) break;
      auto* strPtrTy = C.B.typePtr(C.B.typeI8());
      Function* fn = ensure_fn(C, "pascal_string_insert", C.B.typeVoid(),
                                {strPtrTy, strPtrTy, C.B.typeI64()});
      std::vector<ValueId> args3 = {argV, s, pos};
      (void)C.B.call_v(*fn, args3, C.B.typeVoid());
      break;
    }
    case Bk::Delete: {
      // Delete(s, pos, count): in-place; s=items[0], pos=items[1], count=items[2].
      if (items.size() < 3) break;
      ValueId pos   = C.val.count(items[1]) ? C.val[items[1]] : kNoValue;
      ValueId count = C.val.count(items[2]) ? C.val[items[2]] : kNoValue;
      if (pos == kNoValue || count == kNoValue) break;
      auto* strPtrTy = C.B.typePtr(C.B.typeI8());
      Function* fn = ensure_fn(C, "pascal_string_delete", C.B.typeVoid(),
                                {strPtrTy, C.B.typeI64(), C.B.typeI64()});
      std::vector<ValueId> args3 = {argV, pos, count};
      (void)C.B.call_v(*fn, args3, C.B.typeVoid());
      break;
    }
    default: break;
  }
}

void impl_emit_call(LoweringContext& C,
                    const ::bucle::ast::BaseASTNode& node,
                    const std::string& calleeField,
                    const std::string& argumentsField) {
  // Builtin function calls (abs, sqr, trunc, round, sqrt, pred, succ, ord).
  // Arguments are already evaluated post-order before this function is invoked.
  if (C.S) {
    auto rcIt = C.S->resolvedCall.find(&node);
    if (rcIt != C.S->resolvedCall.end() &&
        rcIt->second.builtin != ::bucle::sem::BuiltinKind::None) {
      emit_std_function(C, node, rcIt->second.builtin, argumentsField);
      return;
    }
  }

  const auto* calleeNode = child_field(node, calleeField);
  const auto* sym = resolved_symbol(C, calleeNode);
  if (!sym) return;

  // Indirect call through a function variable or parameter in expression context.
  if ((sym->kind == ::bucle::sem::SymbolKind::Variable ||
       sym->kind == ::bucle::sem::SymbolKind::Parameter) && sym->declaredType &&
      sym->declaredType->kind == ::bucle::sem::TypeKind::Function) {
    ensure_slot(C, sym);
    ValueId slot = slot_for(C, sym);
    if (slot == kNoValue) return;
    Type* fnPtrTy = bir_type(C, sym->declaredType);
    ValueId fnPtr = C.B.load_ty(fnPtrTy, slot);
    Type* fnTy = (fnPtrTy && fnPtrTy->kind == TypeKind::Ptr && !fnPtrTy->params.empty())
                 ? fnPtrTy->params[0] : nullptr;
    if (!fnTy || fnTy->kind != TypeKind::Function) return;
    const auto* argsHead = child_field(node, argumentsField);
    const auto callArgs = collect_call_args(C, argsHead, sym);
    C.val[&node] = C.B.call_indirect_v(fnTy, fnPtr, callArgs);
    return;
  }

  auto fnIt = C.symToFn.find(sym);
  if (fnIt == C.symToFn.end()) return;

  const auto* argsHead = child_field(node, argumentsField);
  const auto callArgs = collect_call_args(C, argsHead, sym);
  const auto* retSemTy = resolved_type(C, &node);
  C.val[&node] = C.B.call_v(*fnIt->second, callArgs, bir_type(C, retSemTy));
}

void impl_lower_array_access(LoweringContext& C,
                             const ::bucle::ast::BaseASTNode& node,
                             const std::string& varField,
                             const std::string& indexField,
                             const std::string& roleField) {
  const auto* varNode = child_field(node, varField);
  const auto* sym = varNode ? resolved_symbol(C, varNode) : nullptr;
  // For nested access, varNode is an inner ArrayAccessASTNode with no symbol.
  // Fall back to its semantic type.
  const auto* arrTy = sym ? sym->declaredType : resolved_type(C, varNode);

  if (!arrTy || arrTy->kind != ::bucle::sem::TypeKind::Array || !arrTy->elementType) {
    C.val[&node] = C.B.const_i64(0);
    return;
  }

  // Base pointer: symbol slot for a plain variable, or the address computed
  // by the inner subscript for a nested ArrayAccessASTNode.
  ValueId basePtr = kNoValue;
  if (sym) {
    ensure_slot(C, sym);
    basePtr = slot_for(C, sym);
  } else if (varNode) {
    auto addrIt = C.addr.find(varNode);
    if (addrIt != C.addr.end()) basePtr = addrIt->second;
  }
  if (basePtr == kNoValue) { C.val[&node] = C.B.const_i64(0); return; }

  const auto* indexNode = child_field(node, indexField);
  if (indexNode && C.lowerExprCallback) C.lowerExprCallback(indexNode);
  ValueId indexVal = (indexNode && C.val.count(indexNode))
                     ? C.val[indexNode] : C.B.const_i64(0);

  // Stride: for multi-dim arrays, the outer subscript must step by the product
  // of all inner dimension sizes.  For a[1..3] of a[1..4] of integer:
  //   outer stride = 4 (inner count), inner stride = 1.
  long long stride = 1;
  const ::bucle::sem::Type* innerTy = arrTy->elementType;
  while (innerTy && innerTy->kind == ::bucle::sem::TypeKind::Array) {
    stride *= innerTy->highBound - innerTy->lowBound + 1;
    innerTy = innerTy->elementType;
  }

  long long low = arrTy->lowBound;
  ValueId adjustedIdx = (low == 0) ? indexVal
                                    : C.B.sub_i64(indexVal, C.B.const_i64(low));
  ValueId offset = (stride == 1) ? adjustedIdx
                                  : C.B.mul_i64(adjustedIdx, C.B.const_i64(stride));

  Type* elemBirTy = bir_type(C, innerTy);
  ValueId elemPtr = C.B.gep(elemBirTy, basePtr, offset);

  // Always record the element address so outer subscripts can use it as base.
  C.addr[&node] = elemPtr;

  std::string role;
  node.getFieldStr(roleField, role);
  if (role != "array_assignment_lhs") {
    // Load scalar value only; intermediate array-typed subscripts carry no value.
    if (!arrTy->elementType ||
        arrTy->elementType->kind != ::bucle::sem::TypeKind::Array) {
      C.val[&node] = C.B.load_ty(elemBirTy, elemPtr);
    }
  }
}

void impl_lower_field_access(LoweringContext& C,
                             const ::bucle::ast::BaseASTNode& node,
                             const std::string& varField,
                             const std::string& fieldNameField,
                             const std::string& roleField) {
  const auto* varNode = child_field(node, varField);
  const auto* sym     = varNode ? resolved_symbol(C, varNode) : nullptr;
  // For chained access (p.inner.x), varNode is an inner FieldAccessASTNode — no symbol.
  const auto* recTy   = sym ? sym->declaredType : resolved_type(C, varNode);

  if (!recTy || recTy->kind != ::bucle::sem::TypeKind::Record) {
    C.val[&node] = C.B.const_i64(0);
    return;
  }

  // Base pointer: symbol slot for a plain variable, or address from inner field access.
  ValueId basePtr = kNoValue;
  if (sym) {
    ensure_slot(C, sym);
    basePtr = slot_for(C, sym);
  } else if (varNode) {
    auto addrIt = C.addr.find(varNode);
    if (addrIt != C.addr.end()) basePtr = addrIt->second;
  }
  if (basePtr == kNoValue) { C.val[&node] = C.B.const_i64(0); return; }

  // Resolve field name from the FIELD_NAME identifier child.
  const auto* fieldNameNode = child_field(node, fieldNameField);
  std::string fieldName;
  if (fieldNameNode) {
    if (!fieldNameNode->getField("identifier", fieldName))
      fieldNameNode->getField("text", fieldName);
  }

  // Linear scan for field index (correct for typical Pascal record field counts).
  int fieldIdx = -1;
  for (std::size_t i = 0; i < recTy->fieldNames.size(); ++i) {
    if (recTy->fieldNames[i] == fieldName) { fieldIdx = static_cast<int>(i); break; }
  }
  if (fieldIdx < 0) { C.val[&node] = C.B.const_i64(0); return; }

  // Emit struct GEP; record the field address for chaining and for lower_assign.
  Type* structBirTy = bir_type(C, recTy);
  ValueId fieldPtr  = C.B.gep_struct(structBirTy, basePtr,
                                      static_cast<unsigned>(fieldIdx));
  C.addr[&node] = fieldPtr;

  // Load scalar field value for RHS; record-typed fields expose only the address.
  std::string role;
  node.getFieldStr(roleField, role);
  if (role != "field_assignment_lhs") {
    const auto* fieldSemTy =
        (fieldIdx < static_cast<int>(recTy->fieldTypes.size()))
        ? recTy->fieldTypes[static_cast<std::size_t>(fieldIdx)] : nullptr;
    if (fieldSemTy && fieldSemTy->kind != ::bucle::sem::TypeKind::Record) {
      Type* fieldBirTy = bir_type(C, fieldSemTy);
      C.val[&node] = C.B.load_ty(fieldBirTy, fieldPtr);
    }
  }
}

void impl_lower_assign(LoweringContext& C,
                       const ::bucle::ast::BaseASTNode& node,
                       const std::string& lhsField,
                       const std::string& rhsField) {
  const auto* rhsNode = child_field(node, rhsField);
  const auto* lhsNode = child_field(node, lhsField);
  if (!lhsNode || !rhsNode) return;

  // Determine whether the LHS is a proc-var (Variable with Procedure/Function type).
  // resolvedSymbol is set by the sem pass and available before any callback runs.
  const auto* lhsSym = resolved_symbol(C, lhsNode);
  const bool isProcVarLhs =
      (lhsSym && lhsSym->kind == ::bucle::sem::SymbolKind::Variable &&
       lhsSym->declaredType &&
       (lhsSym->declaredType->kind == ::bucle::sem::TypeKind::Procedure ||
        lhsSym->declaredType->kind == ::bucle::sem::TypeKind::Function));

  if (isProcVarLhs) {
    // RHS is one of:
    // (a) Named Function sym — zero-arg-call idiom would be wrong; emit FnAddr.
    // (b) Named Procedure sym — evaluate normally; impl_load_symbol_value emits FnAddr.
    // (c) Variable/Parameter with Function/Procedure type (proc-var copy: p := f) —
    //     Change 2: load the pointer directly, bypassing lowerExprCallback so that
    //     Change 1 in impl_load_symbol_value does not fire and call through f.
    const auto* rhsSym = resolved_symbol(C, rhsNode);
    if (rhsSym && rhsSym->kind == ::bucle::sem::SymbolKind::Function) {
      auto fnIt = C.symToFn.find(rhsSym);
      if (fnIt != C.symToFn.end()) {
        Type* fnPtrTy = bir_type(C, lhsSym->declaredType);
        C.val[rhsNode] = C.B.fn_addr(fnIt->second->name, fnPtrTy);
      }
    } else if (rhsSym &&
               (rhsSym->kind == ::bucle::sem::SymbolKind::Variable ||
                rhsSym->kind == ::bucle::sem::SymbolKind::Parameter) &&
               rhsSym->declaredType &&
               (rhsSym->declaredType->kind == ::bucle::sem::TypeKind::Function ||
                rhsSym->declaredType->kind == ::bucle::sem::TypeKind::Procedure)) {
      ensure_slot(C, rhsSym);
      ValueId slot = slot_for(C, rhsSym);
      if (slot != kNoValue) {
        Type* fnPtrTy = bir_type(C, rhsSym->declaredType);
        C.val[rhsNode] = C.B.load_ty(fnPtrTy, slot);
      }
    } else {
      if (C.lowerExprCallback) C.lowerExprCallback(rhsNode);
    }
  } else {
    if (C.lowerExprCallback) C.lowerExprCallback(rhsNode);
  }

  if (C.lowerExprCallback) C.lowerExprCallback(lhsNode);

  ValueId addrV = C.addr.count(lhsNode) ? C.addr[lhsNode] : kNoValue;
  if (addrV == kNoValue) {
    ensure_slot(C, lhsSym);
    addrV = slot_for(C, lhsSym);
  }
  if (addrV == kNoValue) return;

  ValueId rhsV = C.val.count(rhsNode) ? C.val[rhsNode] : kNoValue;

  // Set literal fallback: if RHS was not lowered (dynamic path — hook dispatch may
  // have failed for SetLiteralASTNode), detect the literal by field presence and
  // lower it inline using the LHS set type. In the hardcoded path rhsV is already
  // set; the outer `if (rhsV == kNoValue)` guard makes this a no-op there.
  if (rhsV == kNoValue && lhsSym && lhsSym->declaredType &&
      lhsSym->declaredType->kind == ::bucle::sem::TypeKind::Set) {
    const ::bucle::ast::BaseASTNode* elemsHead = nullptr;
    (void)rhsNode->getField("ELEMENTS", elemsHead);
    if (elemsHead) {
      const auto* lhsSetTy = lhsSym->declaredType;
      const long long W2 = ::bucle::sem::helpers::setWordCount(lhsSetTy);
      ValueId litResult = C.B.alloca_array(C.B.typeI64(), C.B.const_i64(W2));
      for (long long wi = 0; wi < W2; ++wi)
        C.B.store_ty(C.B.typeI64(),
                     C.B.gep(C.B.typeI64(), litResult, C.B.const_i64(wi)),
                     C.B.const_i64(0));
      for (const auto* elem : collect_sequence_items(elemsHead)) {
        const ::bucle::ast::BaseASTNode* rangeLow = nullptr;
        (void)elem->getField("LOW", rangeLow);
        if (rangeLow) {
          const ::bucle::ast::BaseASTNode* rangeHigh = nullptr;
          (void)elem->getField("HIGH", rangeHigh);
          ValueId loV = (rangeLow  && C.val.count(rangeLow))  ? C.val[rangeLow]  : C.B.const_i64(0);
          ValueId hiV = (rangeHigh && C.val.count(rangeHigh)) ? C.val[rangeHigh] : C.B.const_i64(0);
          Type* pFn = C.B.typePtr(C.B.typeI64());
          Function* rfn = ensure_fn(C, "pascal_set_fill_range", C.B.typeVoid(),
                                    {pFn, C.B.typeI64(), C.B.typeI64(), C.B.typeI64()});
          (void)C.B.call(*rfn, {litResult, loV, hiV, C.B.const_i64(0)}, C.B.typeVoid());
        } else {
          ValueId elemV = C.val.count(elem) ? C.val[elem] : kNoValue;
          if (elemV == kNoValue) continue;
          ValueId wi2 = C.B.lshr_i64(elemV, C.B.const_i64(6));
          ValueId bi2 = C.B.and_i64(elemV, C.B.const_i64(63));
          ValueId m2  = C.B.shl_i64(C.B.const_i64(1), bi2);
          ValueId wp2 = C.B.gep(C.B.typeI64(), litResult, wi2);
          C.B.store_ty(C.B.typeI64(), wp2, C.B.or_i64(C.B.load_ty(C.B.typeI64(), wp2), m2));
        }
      }
      rhsV = litResult;
    }
  }

  if (rhsV == kNoValue) return;

  // Store type: use return type for the function result-variable pattern
  // (FuncName := value inside the function body), since lhsSym->declaredType
  // is TypeKind::Function (the function's own type) rather than the return type.
  const auto* storeSemTy = lhsSym ? lhsSym->declaredType : resolved_type(C, lhsNode);
  if (lhsSym && lhsSym->kind == ::bucle::sem::SymbolKind::Function && C.resultType)
    storeSemTy = C.resultType;
  // String assignment (L1b ARC): retain new first (safe against s := s), then
  // release old, then store. Uses Op::ArcRetain / Op::ArcRelease BIR ops (B0-2).
  if (storeSemTy && storeSemTy->kind == ::bucle::sem::TypeKind::String) {
    auto* strPtrTy = C.B.typePtr(C.B.typeI8());
    ValueId retainedV = C.B.arc_retain(rhsV);
    ValueId oldV      = C.B.load_ty(strPtrTy, addrV);
    C.B.arc_release(oldV);
    C.B.store_ty(strPtrTy, addrV, retainedV);
    return;
  }
  // Set assignment: word-by-word copy (addrV and rhsV are both word-array pointers).
  if (storeSemTy && storeSemTy->kind == ::bucle::sem::TypeKind::Set) {
    const long long W = ::bucle::sem::helpers::setWordCount(storeSemTy);
    for (long long wi = 0; wi < W; ++wi) {
      ValueId srcPtr = C.B.gep(C.B.typeI64(), rhsV, C.B.const_i64(wi));
      ValueId dstPtr = C.B.gep(C.B.typeI64(), addrV, C.B.const_i64(wi));
      C.B.store_ty(C.B.typeI64(), dstPtr, C.B.load_ty(C.B.typeI64(), srcPtr));
    }
    return;
  }
  C.B.store_ty(bir_type(C, storeSemTy), addrV, rhsV);
}

void impl_lower_sequence_stmts(LoweringContext& C,
                               const ::bucle::ast::BaseASTNode& node,
                               const std::string& sequenceField) {
  const auto* seqHead = child_field(node, sequenceField);
  for (const auto* stmt : collect_sequence_items(seqHead))
    if (C.lowerStmtCallback) C.lowerStmtCallback(stmt);
}

void impl_lower_call_stmt(LoweringContext& C,
                          const ::bucle::ast::BaseASTNode& node,
                          const std::string& calleeField,
                          const std::string& argumentsField,
                          const std::vector<std::pair<std::string, std::string>>& writeFns,
                          const std::string& newlineFn,
                          const std::vector<std::pair<std::string, std::string>>& readFns) {
  const auto* argsHead = child_field(node, argumentsField);

  // Detect builtin kind before evaluating arguments so that read/readln can
  // access argument slots (lvalues) rather than pre-loaded values.
  ::bucle::sem::BuiltinKind builtin = ::bucle::sem::BuiltinKind::None;
  if (C.S) {
    auto it = C.S->resolvedCall.find(&node);
    if (it != C.S->resolvedCall.end()) builtin = it->second.builtin;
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
      if (key == "insert")  builtin = ::bucle::sem::BuiltinKind::Insert;
      if (key == "delete")  builtin = ::bucle::sem::BuiltinKind::Delete;
    }
  }

  const bool isRead    = (builtin == ::bucle::sem::BuiltinKind::Read);
  const bool isReadLn  = (builtin == ::bucle::sem::BuiltinKind::ReadLn);

  if (isRead || isReadLn) {
    for (const auto* argNode : collect_sequence_items(argsHead)) {
      const auto* sym = resolved_symbol(C, argNode);
      ensure_slot(C, sym);
      ValueId slot = slot_for(C, sym);
      if (slot == kNoValue) continue;
      const auto* ty = resolved_type(C, argNode);
      const std::string typeName = ty ? ty->name : "integer";
      std::string readFnName;
      for (const auto& [tn, fn] : readFns)
        if (tn == typeName) { readFnName = fn; break; }
      if (readFnName.empty()) continue;
      Type* birTy = bir_type(C, ty);
      Function* rfn = ensure_fn(C, readFnName, birTy, {});
      ValueId v = C.B.call(*rfn, {}, birTy);
      C.B.store_ty(birTy, slot, v);
    }
    return;
  }

  // String mutation procedures: evaluate arguments then delegate to emit_std_function.
  if (builtin == ::bucle::sem::BuiltinKind::Insert ||
      builtin == ::bucle::sem::BuiltinKind::Delete) {
    for (const auto* argNode : collect_sequence_items(argsHead))
      if (C.lowerExprCallback) C.lowerExprCallback(argNode);
    emit_std_function(C, node, builtin, argumentsField);
    return;
  }

  const bool isWrite   = (builtin == ::bucle::sem::BuiltinKind::Write);
  const bool isWriteln = (builtin == ::bucle::sem::BuiltinKind::WriteLn);

  if (isWrite || isWriteln) {
    for (const auto* argNode : collect_sequence_items(argsHead)) {
      // Evaluate each write argument individually. For function variables this
      // triggers Change 1 in impl_load_symbol_value, which emits the indirect
      // call and places the return value in C.val — the desired behaviour for write.
      if (C.lowerExprCallback) C.lowerExprCallback(argNode);
      const auto* ty = resolved_type(C, argNode);
      const std::string typeName = ty ? ty->name : "integer";
      std::string writeFnName;
      for (const auto& [tn, fn] : writeFns)
        if (tn == typeName) { writeFnName = fn; break; }
      // Enum and Subrange types have user-defined names that can't be pre-listed;
      // fall back to write_i64 since both lower to i64 ordinals.
      if (writeFnName.empty() && ty &&
          (ty->kind == ::bucle::sem::TypeKind::Enum ||
           ty->kind == ::bucle::sem::TypeKind::Subrange))
        writeFnName = "write_i64";
      // Function variable: Change 1 placed the call result in C.val already.
      // Dispatch on the function's return type (params[0]) for the write function.
      const ::bucle::sem::Type* writeTy = ty;
      if (writeFnName.empty() && ty &&
          ty->kind == ::bucle::sem::TypeKind::Function &&
          !ty->params.empty() && ty->params[0]) {
        writeTy = ty->params[0];
        for (const auto& [tn, fn] : writeFns)
          if (tn == writeTy->name) { writeFnName = fn; break; }
      }
      if (writeFnName.empty()) continue;
      Type* argBirTy = bir_type(C, writeTy);
      Function* wfn = ensure_fn(C, writeFnName, C.B.typeVoid(), {argBirTy});
      ValueId argV = C.val.count(argNode) ? C.val[argNode] : kNoValue;
      if (argV == kNoValue) argV = C.B.const_i64(0);
      (void)C.B.call(*wfn, {argV}, C.B.typeVoid());
    }
    if (isWriteln && !newlineFn.empty()) {
      Function* nlfn = ensure_fn(C, newlineFn, C.B.typeVoid(), {});
      (void)C.B.call(*nlfn, {}, C.B.typeVoid());
    }
    return;
  }

  const auto* calleeNode = child_field(node, calleeField);
  const auto* sym = resolved_symbol(C, calleeNode);
  if (!sym) return;

  // Indirect call through a procedure/function variable or parameter.
  if ((sym->kind == ::bucle::sem::SymbolKind::Variable ||
       sym->kind == ::bucle::sem::SymbolKind::Parameter) && sym->declaredType &&
      (sym->declaredType->kind == ::bucle::sem::TypeKind::Procedure ||
       sym->declaredType->kind == ::bucle::sem::TypeKind::Function)) {
    ensure_slot(C, sym);
    ValueId slot = slot_for(C, sym);
    if (slot == kNoValue) return;
    Type* fnPtrTy = bir_type(C, sym->declaredType);
    ValueId fnPtr = C.B.load_ty(fnPtrTy, slot);
    // Unwrap ptr→fn: fnPtrTy is Ptr{params[0] = fn type}
    Type* fnTy = (fnPtrTy && fnPtrTy->kind == TypeKind::Ptr && !fnPtrTy->params.empty())
                 ? fnPtrTy->params[0] : nullptr;
    if (!fnTy || fnTy->kind != TypeKind::Function) return;
    const auto callArgs = collect_call_args(C, argsHead, sym, true);
    (void)C.B.call_indirect_v(fnTy, fnPtr, callArgs);
    return;
  }

  auto fnIt = C.symToFn.find(sym);
  if (fnIt == C.symToFn.end()) return;
  const auto callArgs = collect_call_args(C, argsHead, sym, true);
  (void)C.B.call_v(*fnIt->second, callArgs, C.B.typeVoid());
}

void impl_alloca_decl_idents(LoweringContext& C,
                             const ::bucle::ast::BaseASTNode& node,
                             const std::string& identifiersField) {
  const auto* identsHead = child_field(node, identifiersField);
  for (const auto* ident : collect_sequence_items(identsHead))
    ensure_slot(C, resolved_symbol(C, ident));
}

void impl_lower_if(LoweringContext& C,
                   const ::bucle::ast::BaseASTNode& node,
                   const std::string& conditionField,
                   const std::string& thenField,
                   const std::string& elseField) {
  const auto* condNode = child_field(node, conditionField);
  if (C.lowerExprCallback) C.lowerExprCallback(condNode);
  ValueId cond = condNode && C.val.count(condNode) ? C.val[condNode] : kNoValue;
  if (cond == kNoValue) cond = C.B.const_i1(false);

  auto* preBB    = C.B.BB;
  auto& then_bb  = C.B.createBlock(*C.currentFn, C.freshLabel("if.then"));
  auto& merge_bb = C.B.createBlock(*C.currentFn, C.freshLabel("if.merge"));

  const auto* elseNode = child_field(node, elseField);
  BasicBlock* elseBBPtr = nullptr;
  if (elseNode) {
    auto& else_bb = C.B.createBlock(*C.currentFn, C.freshLabel("if.else"));
    elseBBPtr = &else_bb;
  }
  C.B.positionAtEnd(preBB);
  C.B.cond_br(cond, then_bb.name, elseBBPtr ? elseBBPtr->name : merge_bb.name);

  C.B.positionAtEnd(&then_bb);
  const auto* thenNode = child_field(node, thenField);
  if (thenNode && C.lowerStmtCallback) C.lowerStmtCallback(thenNode);
  if (!block_has_terminator(C.B.BB)) C.B.br(merge_bb.name);

  if (elseBBPtr && elseNode) {
    C.B.positionAtEnd(elseBBPtr);
    if (C.lowerStmtCallback) C.lowerStmtCallback(elseNode);
    if (!block_has_terminator(C.B.BB)) C.B.br(merge_bb.name);
  }
  C.B.positionAtEnd(&merge_bb);
}

void impl_lower_while(LoweringContext& C,
                      const ::bucle::ast::BaseASTNode& node,
                      const std::string& conditionField,
                      const std::string& bodyField) {
  auto* preBB     = C.B.BB;
  auto& header_bb = C.B.createBlock(*C.currentFn, C.freshLabel("while.header"));
  auto& body_bb   = C.B.createBlock(*C.currentFn, C.freshLabel("while.body"));
  auto& exit_bb   = C.B.createBlock(*C.currentFn, C.freshLabel("while.exit"));

  C.B.positionAtEnd(preBB);
  C.B.br(header_bb.name);

  C.B.positionAtEnd(&header_bb);
  const auto* condNode = child_field(node, conditionField);
  if (C.lowerExprCallback) C.lowerExprCallback(condNode);
  ValueId cond = condNode && C.val.count(condNode) ? C.val[condNode] : kNoValue;
  if (cond == kNoValue) cond = C.B.const_i1(false);
  C.B.cond_br(cond, body_bb.name, exit_bb.name);

  C.B.positionAtEnd(&body_bb);
  C.loopStack.push_back({&header_bb, &exit_bb});
  const auto* bodyNode = child_field(node, bodyField);
  if (bodyNode && C.lowerStmtCallback) C.lowerStmtCallback(bodyNode);
  C.loopStack.pop_back();
  if (!block_has_terminator(C.B.BB)) C.B.br(header_bb.name);

  C.B.positionAtEnd(&exit_bb);
}

void impl_lower_repeat(LoweringContext& C,
                       const ::bucle::ast::BaseASTNode& node,
                       const std::string& bodyField,
                       const std::string& conditionField) {
  auto* preBB   = C.B.BB;
  auto& body_bb = C.B.createBlock(*C.currentFn, C.freshLabel("repeat.body"));
  auto& cond_bb = C.B.createBlock(*C.currentFn, C.freshLabel("repeat.cond"));
  auto& exit_bb = C.B.createBlock(*C.currentFn, C.freshLabel("repeat.exit"));

  C.B.positionAtEnd(preBB);
  C.B.br(body_bb.name);

  C.B.positionAtEnd(&body_bb);
  C.loopStack.push_back({&cond_bb, &exit_bb});
  const auto* bodyHead = child_field(node, bodyField);
  for (const auto* stmt : collect_sequence_items(bodyHead))
    if (C.lowerStmtCallback) C.lowerStmtCallback(stmt);
  C.loopStack.pop_back();
  if (!block_has_terminator(C.B.BB)) C.B.br(cond_bb.name);

  C.B.positionAtEnd(&cond_bb);
  const auto* condNode = child_field(node, conditionField);
  if (C.lowerExprCallback) C.lowerExprCallback(condNode);
  ValueId cond = condNode && C.val.count(condNode) ? C.val[condNode] : kNoValue;
  if (cond == kNoValue) cond = C.B.const_i1(true);
  C.B.cond_br(cond, exit_bb.name, body_bb.name);

  C.B.positionAtEnd(&exit_bb);
}

void impl_lower_for(LoweringContext& C,
                    const ::bucle::ast::BaseASTNode& node,
                    const std::string& varField,
                    const std::string& initField,
                    const std::string& conditionField,
                    const std::string& bodyField,
                    const std::string& stepValueField) {
  const auto* varNode = child_field(node, varField);
  const auto* sym = resolved_symbol(C, varNode);
  ensure_slot(C, sym);
  ValueId varSlot = slot_for(C, sym);
  if (varSlot == kNoValue) return;
  Type* varType = bir_type(C, sym ? sym->declaredType : nullptr);

  const auto* stepNode = child_field(node, stepValueField);
  double stepVal = 1.0;
  if (stepNode) stepNode->getField("value", stepVal);
  const long long step = (stepVal < 0.0) ? -1LL : 1LL;
  const ICmpPred forPred = (step > 0) ? ICmpPred::SLE : ICmpPred::SGE;

  const auto* initNode = child_field(node, initField);
  if (C.lowerExprCallback) C.lowerExprCallback(initNode);
  ValueId initVal = initNode && C.val.count(initNode) ? C.val[initNode] : kNoValue;
  if (initVal != kNoValue) C.B.store_ty(varType, varSlot, initVal);

  auto* preBB     = C.B.BB;
  auto& header_bb = C.B.createBlock(*C.currentFn, C.freshLabel("for.header"));
  auto& body_bb   = C.B.createBlock(*C.currentFn, C.freshLabel("for.body"));
  auto& step_bb   = C.B.createBlock(*C.currentFn, C.freshLabel("for.step"));
  auto& exit_bb   = C.B.createBlock(*C.currentFn, C.freshLabel("for.exit"));

  C.B.positionAtEnd(preBB);
  C.B.br(header_bb.name);

  C.B.positionAtEnd(&header_bb);
  const auto* condNode = child_field(node, conditionField);
  if (C.lowerExprCallback) C.lowerExprCallback(condNode);
  ValueId boundVal = condNode && C.val.count(condNode) ? C.val[condNode] : kNoValue;
  ValueId currI    = C.B.load_ty(varType, varSlot);
  ValueId cmp = (boundVal != kNoValue) ? C.B.icmp_i64(forPred, currI, boundVal)
                                       : C.B.const_i1(false);
  C.B.cond_br(cmp, body_bb.name, exit_bb.name);

  C.B.positionAtEnd(&body_bb);
  C.loopStack.push_back({&step_bb, &exit_bb});
  const auto* bodyNode = child_field(node, bodyField);
  if (bodyNode && C.lowerStmtCallback) C.lowerStmtCallback(bodyNode);
  C.loopStack.pop_back();
  if (!block_has_terminator(C.B.BB)) C.B.br(step_bb.name);

  C.B.positionAtEnd(&step_bb);
  ValueId prevI = C.B.load_ty(varType, varSlot);
  C.B.store_ty(varType, varSlot, C.B.add_i64(prevI, C.B.const_i64(step)));
  C.B.br(header_bb.name);

  C.B.positionAtEnd(&exit_bb);
}

void impl_lower_loop_ctrl(LoweringContext& C,
                          const ::bucle::ast::BaseASTNode& node,
                          const std::string& typeField) {
  if (C.loopStack.empty()) return;
  const auto& lctx = C.loopStack.back();
  std::string ctrlType;
  node.getFieldStr(typeField, ctrlType);
  if (ctrlType == "break" && lctx.exit)
    C.B.br(lctx.exit->name);
  else if (ctrlType == "continue" && lctx.header)
    C.B.br(lctx.header->name);
}

void impl_lower_case(LoweringContext& C,
                     const ::bucle::ast::BaseASTNode& node,
                     const std::string& valueField,
                     const std::string& caseItemsField,
                     const std::string& selectorsField,
                     const std::string& statementField,
                     const std::string& otherwiseField) {
  const auto* valueNode = child_field(node, valueField);
  if (C.lowerExprCallback) C.lowerExprCallback(valueNode);
  ValueId caseVal = valueNode && C.val.count(valueNode) ? C.val[valueNode] : kNoValue;
  if (caseVal == kNoValue) return;

  auto* preBB    = C.B.BB;
  auto& merge_bb = C.B.createBlock(*C.currentFn, C.freshLabel("case.merge"));

  const auto* otherwiseNode = child_field(node, otherwiseField);
  BasicBlock* otherwiseBB = nullptr;
  if (otherwiseNode) {
    auto& ob = C.B.createBlock(*C.currentFn, C.freshLabel("case.otherwise"));
    otherwiseBB = &ob;
  }
  BasicBlock* finalFT = otherwiseBB ? otherwiseBB : &merge_bb;

  struct ItemEntry { const ::bucle::ast::BaseASTNode* item; BasicBlock* body; };
  std::vector<ItemEntry> entries;
  const auto* caseItemsHead = child_field(node, caseItemsField);
  for (const auto* ci : collect_sequence_items(caseItemsHead)) {
    auto& bb = C.B.createBlock(*C.currentFn, C.freshLabel("case.body"));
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
      auto& chk = C.B.createBlock(*C.currentFn, C.freshLabel("case.check"));
      checks.push_back({&chk, sel, e.body, nullptr});
    }
  }
  for (std::size_t i = 0; i < checks.size(); ++i)
    checks[i].nextBB = (i + 1 < checks.size()) ? checks[i + 1].checkBB : finalFT;

  C.B.positionAtEnd(preBB);
  C.B.br(checks.empty() ? finalFT->name : checks[0].checkBB->name);

  for (const auto& chk : checks) {
    C.B.positionAtEnd(chk.checkBB);
    if (C.lowerExprCallback) C.lowerExprCallback(chk.selector);
    ValueId selVal = C.val.count(chk.selector) ? C.val[chk.selector] : kNoValue;
    if (selVal == kNoValue) { C.B.br(chk.nextBB->name); continue; }
    C.B.cond_br(C.B.icmp_i64(ICmpPred::EQ, caseVal, selVal),
                chk.bodyBB->name, chk.nextBB->name);
  }
  for (const auto& e : entries) {
    C.B.positionAtEnd(e.body);
    const ::bucle::ast::BaseASTNode* stmtNode = nullptr;
    e.item->getField(statementField, stmtNode);
    if (stmtNode && C.lowerStmtCallback) C.lowerStmtCallback(stmtNode);
    if (!block_has_terminator(C.B.BB)) C.B.br(merge_bb.name);
  }
  if (otherwiseBB && otherwiseNode) {
    C.B.positionAtEnd(otherwiseBB);
    if (C.lowerStmtCallback) C.lowerStmtCallback(otherwiseNode);
    if (!block_has_terminator(C.B.BB)) C.B.br(merge_bb.name);
  }
  C.B.positionAtEnd(&merge_bb);
}

void impl_emit_goto(LoweringContext& C,
                    const ::bucle::ast::BaseASTNode& node,
                    const std::string& labelField) {
  const auto* labelNode = child_field(node, labelField);
  if (!labelNode) return;
  std::string ident;
  labelNode->getFieldStr("identifier", ident);
  BasicBlock& lbb = label_block(C, "label." + ident);
  if (!block_has_terminator(C.B.BB)) C.B.br(lbb.name);
}

void impl_lower_label_entry(LoweringContext& C,
                            const ::bucle::ast::BaseASTNode& node,
                            const std::string& labelField,
                            const std::string& statementField) {
  const auto* labelNode = child_field(node, labelField);
  if (!labelNode) return;
  std::string ident;
  labelNode->getFieldStr("identifier", ident);
  BasicBlock& lbb = label_block(C, "label." + ident);
  if (!block_has_terminator(C.B.BB)) C.B.br(lbb.name);
  C.B.positionAtEnd(&lbb);
  const auto* stmtNode = child_field(node, statementField);
  if (stmtNode && C.lowerStmtCallback) C.lowerStmtCallback(stmtNode);
}

void impl_lower_program(LoweringContext& C,
                        const ::bucle::ast::BaseASTNode& node,
                        const std::string& declarationsField,
                        const std::string& mainField) {
  Function* mainFn = nullptr;
  for (auto& f : C.M.funcs) if (f.name == "main") { mainFn = &f; break; }
  if (!mainFn) {
    auto* fnT = C.B.typeFn(C.B.typeI32(), {});
    mainFn = &C.B.createFunction("main", fnT);
    BasicBlock& entry = C.B.createBlock(*mainFn, "entry");
    C.B.positionAtEnd(&entry);
    C.currentFn = mainFn;
  }
  // L1b-2: register ARC-managed types before any declarations or user code.
  // pascal_strings_init is idempotent so the lazy guard in pascal_string_alloc
  // is a no-op after this explicit call.
  {
    Function* initFn = ensure_fn(C, "pascal_strings_init", C.B.typeVoid(), {});
    (void)C.B.call(*initFn, {}, C.B.typeVoid());
  }
  // Call each used unit's init function in DFS dependency order (only if the
  // unit actually has an initialization section, tracked by unitInitSet).
  if (C.S) {
    for (const auto& uName : C.S->unitInitNames) {
      if (!C.S->unitInitSet.count(uName)) continue;
      const std::string initFnName =
          ::bucle::sem::canonicalize_name(uName, C.identifiersCaseSensitive()) + "_init";
      Function* fn = ensure_fn(C, initFnName, C.B.typeVoid(), {});
      (void)C.B.call(*fn, {}, C.B.typeVoid());
    }
  }
  // Predeclare BIR stubs for external unit symbols so that call sites can find
  // them in C.symToFn.  Parameter types are left empty; the LLVM lowering
  // corrects arity from the actual call-site argument types.
  if (C.S) {
    for (const auto* us : C.S->unitScopes) {
      for (const auto& kv : us->names) {
        const ::bucle::sem::Symbol* sym = kv.second;
        if (!sym || !sym->isExternal) continue;
        if (sym->kind != ::bucle::sem::SymbolKind::Procedure &&
            sym->kind != ::bucle::sem::SymbolKind::Function) continue;
        if (C.symToFn.count(sym)) continue;
        const std::string fnName = ::bucle::sem::canonicalize_name(
            sym->name, C.identifiersCaseSensitive());
        Type* retTy = (sym->kind == ::bucle::sem::SymbolKind::Function)
                      ? C.B.typeI64() : C.B.typeVoid();
        C.symToFn[sym] = ensure_fn(C, fnName, retTy, {});
      }
    }
  }

  const auto* decls = child_field(node, declarationsField);
  for (const auto* decl : collect_sequence_items(decls))
    if (C.lowerStmtCallback) C.lowerStmtCallback(decl);
  const auto* mainNode = child_field(node, mainField);
  if (mainNode && C.lowerStmtCallback) C.lowerStmtCallback(mainNode);
  if (!block_has_terminator(C.B.BB)) {
    // Call each used unit's final function in reverse DFS order (only if the
    // unit actually has a finalization section, tracked by unitFinalSet).
    if (C.S) {
      for (const auto& uName : C.S->unitFinalNames) {
        if (!C.S->unitFinalSet.count(uName)) continue;
        const std::string finalFnName =
            ::bucle::sem::canonicalize_name(uName, C.identifiersCaseSensitive()) + "_final";
        Function* fn = ensure_fn(C, finalFnName, C.B.typeVoid(), {});
        (void)C.B.call(*fn, {}, C.B.typeVoid());
      }
    }
    emit_string_scope_releases(C);
    C.B.ret_i32(C.B.const_i64(0));
  }
}

void impl_lower_unit(LoweringContext& C,
                     const ::bucle::ast::BaseASTNode& node,
                     const std::string& nameField,
                     const std::string& implField,
                     const std::string& initField,
                     const std::string& finalField) {
  C.M.isUnit = true;

  const auto* nameNode = child_field(node, nameField);
  std::string unitName;
  if (nameNode) nameNode->getFieldStr("identifier", unitName);
  unitName = ::bucle::sem::canonicalize_name(unitName, C.identifiersCaseSensitive());

  // Predeclare BIR stubs for symbols imported from units this unit uses.
  if (C.S) {
    for (const auto* us : C.S->unitScopes) {
      for (const auto& kv : us->names) {
        const ::bucle::sem::Symbol* sym = kv.second;
        if (!sym || !sym->isExternal) continue;
        if (sym->kind != ::bucle::sem::SymbolKind::Procedure &&
            sym->kind != ::bucle::sem::SymbolKind::Function) continue;
        if (C.symToFn.count(sym)) continue;
        const std::string fnName = ::bucle::sem::canonicalize_name(
            sym->name, C.identifiersCaseSensitive());
        Type* retTy = (sym->kind == ::bucle::sem::SymbolKind::Function)
                      ? C.B.typeI64() : C.B.typeVoid();
        C.symToFn[sym] = ensure_fn(C, fnName, retTy, {});
      }
    }
  }

  // Collect exported function names from INTERFACE.DECLARATIONS.
  {
    const auto* iface = child_field(node, "INTERFACE");
    const ::bucle::ast::BaseASTNode* declHead = nullptr;
    if (iface) iface->getField("DECLARATIONS", declHead);
    for (const auto* item : collect_sequence_items(declHead)) {
      const auto* identNode = child_field(*item, "IDENT");
      if (!identNode) continue;
      std::string expName;
      identNode->getFieldStr("identifier", expName);
      expName = ::bucle::sem::canonicalize_name(expName, C.identifiersCaseSensitive());
      if (!expName.empty()) C.M.exportedFunctions.insert(expName);
    }
  }

  // Lower implementation declarations (bodies of procedures/functions).
  {
    const auto* implSection = child_field(node, implField);
    const ::bucle::ast::BaseASTNode* declHead = nullptr;
    if (implSection) implSection->getField("DECLARATIONS", declHead);
    for (const auto* decl : collect_sequence_items(declHead))
      if (C.lowerStmtCallback) C.lowerStmtCallback(decl);
  }

  // Emit a void function for an init or final section. Saves/restores the full
  // lowering context so the outer state (main function, slot map) is undisturbed.
  auto lower_section_fn = [&](const std::string& fnName,
                               const ::bucle::ast::BaseASTNode* sectionNode,
                               bool emitStringsInit) {
    Function& fn = C.B.createFunction(fnName, C.B.typeFn(C.B.typeVoid(), {}));
    auto* sv_BB  = C.B.BB;  auto* sv_F  = C.B.F;  auto* sv_Fn = C.currentFn;
    auto  sv_loops  = std::move(C.loopStack);
    auto  sv_labels = std::move(C.labelBlocks);
    auto  sv_res    = C.resultSlot;  const auto* sv_rty = C.resultType;
    const unsigned sv_cnt = C.blockCounter;
    auto  sv_slots  = std::move(C.slots);
    C.loopStack.clear();  C.labelBlocks.clear();
    C.resultSlot = kNoValue;  C.resultType = nullptr;
    C.blockCounter = 0;  C.slots.clear();

    BasicBlock& entry = C.B.createBlock(fn, "entry");
    C.B.positionAtEnd(&entry);
    C.currentFn = &fn;
    if (emitStringsInit) {
      Function* sf = ensure_fn(C, "pascal_strings_init", C.B.typeVoid(), {});
      (void)C.B.call(*sf, {}, C.B.typeVoid());
    }
    if (C.lowerStmtCallback) C.lowerStmtCallback(sectionNode);
    if (!block_has_terminator(C.B.BB)) C.B.ret_void();

    C.B.BB = sv_BB;  C.B.F = sv_F;  C.currentFn = sv_Fn;
    C.loopStack = std::move(sv_loops);  C.labelBlocks = std::move(sv_labels);
    C.resultSlot = sv_res;  C.resultType = sv_rty;
    C.blockCounter = sv_cnt;  C.slots = std::move(sv_slots);
  };

  const auto* initNode  = child_field(node, initField);
  if (initNode) {
    C.M.exportedFunctions.insert(unitName + "_init");
    lower_section_fn(unitName + "_init", initNode, true);
  }

  const auto* finalNode = child_field(node, finalField);
  if (finalNode) {
    C.M.exportedFunctions.insert(unitName + "_final");
    lower_section_fn(unitName + "_final", finalNode, false);
  }
}

void impl_lower_routine_decl(LoweringContext& C,
                             const ::bucle::ast::BaseASTNode& node,
                             const std::string& routineKind,
                             const std::string& identField,
                             const std::string& parametersField,
                             const std::string& implField,
                             const std::string& returnTypeField) {
  const bool isFunction = (routineKind == "Function");
  const auto* identNode = child_field(node, identField);
  if (!identNode) return;
  std::string fnName;
  identNode->getFieldStr("identifier", fnName);
  fnName = ::bucle::sem::canonicalize_name(fnName, C.identifiersCaseSensitive());
  const auto* sym = resolved_symbol(C, identNode);

  const ::bucle::sem::Type* retSemTy = nullptr;
  if (isFunction && !returnTypeField.empty()) {
    const auto* retNode = child_field(node, returnTypeField);
    retSemTy = resolved_type(C, retNode);
  }
  Type* retBirTy = isFunction ? bir_type(C, retSemTy) : C.B.typeVoid();

  const auto* paramsNode = child_field(node, parametersField);
  std::vector<Type*> paramTypes;
  if (paramsNode) {
    const ::bucle::ast::BaseASTNode* paramsSeqHead = nullptr;
    paramsNode->getField("PARAMETERS", paramsSeqHead);
    for (const auto* item : collect_sequence_items(paramsSeqHead)) {
      const ::bucle::ast::BaseASTNode* identsHead = nullptr;
      item->getField("IDENTIFIERS", identsHead);
      for (const auto* ident : collect_sequence_items(identsHead)) {
        const auto* s = resolved_symbol(C, ident);
        const bool byRef = s && (s->paramMode == ::bucle::sem::ParamMode::Var ||
                                  s->paramMode == ::bucle::sem::ParamMode::Out);
        Type* elemTy = bir_type(C, s ? s->declaredType : nullptr);
        paramTypes.push_back(byRef ? C.B.typePtr(elemTy) : elemTy);
      }
    }
  }

  Type* fnTy = C.B.typeFnV(retBirTy, paramTypes);
  Function* fn = nullptr;
  for (auto& f : C.M.funcs) if (f.name == fnName) { fn = &f; break; }
  if (!fn) fn = &C.B.createFunction(fnName, fnTy);
  if (sym) C.symToFn[sym] = fn;

  const auto* impl = child_field(node, implField);
  if (!is_forward_or_external(impl) && fn->blocks.empty())
    lower_subroutine_body(C, impl, *fn, paramsNode, retSemTy);
}

void impl_lower_deref(LoweringContext& C,
                      const ::bucle::ast::BaseASTNode& node,
                      const std::string& ptrField,
                      const std::string& roleField) {
  const auto* ptrNode = child_field(node, ptrField);
  // The pointer_base identifier was loaded by impl_load_symbol_value;
  // C.val[ptrNode] holds the pointer value.
  ValueId ptrVal = ptrNode && C.val.count(ptrNode) ? C.val[ptrNode] : kNoValue;
  if (ptrVal == kNoValue) return;

  std::string role;
  node.getFieldStr(roleField, role);

  if (role == "deref_lhs") {
    // The pointer value IS the write address; lower_assign reads C.addr[node].
    C.addr[&node] = ptrVal;
  } else {
    // Load the pointee value through the pointer.
    const auto* semPtrTy = resolved_type(C, ptrNode);
    if (!semPtrTy && ptrNode) {
      const auto* sym = resolved_symbol(C, ptrNode);
      if (sym) semPtrTy = sym->declaredType;
    }
    const ::bucle::sem::Type* pointeeSemTy = nullptr;
    if (semPtrTy && semPtrTy->kind == ::bucle::sem::TypeKind::Pointer)
      pointeeSemTy = semPtrTy->pointeeType;
    Type* pointeeBirTy = bir_type(C, pointeeSemTy);
    C.val[&node] = C.B.load_ty(pointeeBirTy, ptrVal);
  }
}

void impl_lower_address_of(LoweringContext& C,
                            const ::bucle::ast::BaseASTNode& node,
                            const std::string& varField) {
  const auto* varNode = child_field(node, varField);
  const auto* sym = resolved_symbol(C, varNode);
  ensure_slot(C, sym);
  ValueId slot = slot_for(C, sym);
  if (slot == kNoValue) return;
  C.val[&node] = slot;
}

void impl_lower_nil(LoweringContext& C,
                    const ::bucle::ast::BaseASTNode& node) {
  const auto* semTy = resolved_type(C, &node);
  Type* birPtrTy = bir_type(C, semTy); // TypeKind::Pointer(void) → typePtr(typeI64())
  C.val[&node] = C.B.ptr_null(birPtrTy);
}

void impl_lower_new_stmt(LoweringContext& C,
                          const ::bucle::ast::BaseASTNode& node,
                          const std::string& ptrVarField) {
  const auto* ptrVarNode = child_field(node, ptrVarField);
  const auto* sym = resolved_symbol(C, ptrVarNode);
  if (!sym || !sym->declaredType) return;
  const auto* ptrSemTy = sym->declaredType;
  if (ptrSemTy->kind != ::bucle::sem::TypeKind::Pointer) return;
  const auto* pointeeSemTy = ptrSemTy->pointeeType;

  ensure_slot(C, sym);
  ValueId slot = slot_for(C, sym);
  if (slot == kNoValue) return;

  Type* pointeeBirTy = bir_type(C, pointeeSemTy);
  Type* ptrBirTy     = bir_type(C, ptrSemTy);
  ValueId newVal = C.B.new_heap(pointeeBirTy);
  C.B.store_ty(ptrBirTy, slot, newVal);
}

void impl_lower_set_literal(LoweringContext& C,
                             const ::bucle::ast::BaseASTNode& node,
                             const std::string& elementsField) {
  const auto* setTy = resolved_type(C, &node);
  if (!setTy || setTy->kind != ::bucle::sem::TypeKind::Set) return;

  const long long W = ::bucle::sem::helpers::setWordCount(setTy);

  // Allocate [W x i64] result and zero all words.
  ValueId result = C.B.alloca_array(C.B.typeI64(), C.B.const_i64(W));
  for (long long wi = 0; wi < W; ++wi)
    C.B.store_ty(C.B.typeI64(),
                 C.B.gep(C.B.typeI64(), result, C.B.const_i64(wi)),
                 C.B.const_i64(0));

  // Process each element — children are pre-evaluated by post-order traversal;
  // only read from C.val, do not call lowerExprCallback again.
  // Bit positions use the element value directly as the absolute bit index
  // (base_low = 0 convention), matching the 'in' operator in impl_emit_binary_op.
  const auto* elemsHead = child_field(node, elementsField);
  for (const auto* elem : collect_sequence_items(elemsHead)) {
    std::string typeName;
    ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(elem->nodeTypeId(), typeName);
    const bool isRange = (typeName.find("SetElementRangeASTNode") != std::string::npos);

    if (isRange) {
      const ::bucle::ast::BaseASTNode* lowNode  = nullptr;
      const ::bucle::ast::BaseASTNode* highNode = nullptr;
      elem->getField("LOW",  lowNode);
      elem->getField("HIGH", highNode);
      ValueId loV = (lowNode  && C.val.count(lowNode))  ? C.val[lowNode]  : C.B.const_i64(0);
      ValueId hiV = (highNode && C.val.count(highNode)) ? C.val[highNode] : C.B.const_i64(0);
      Type* ptrTy = C.B.typePtr(C.B.typeI64());
      Function* fn = ensure_fn(C, "pascal_set_fill_range", C.B.typeVoid(),
                               {ptrTy, C.B.typeI64(), C.B.typeI64(), C.B.typeI64()});
      (void)C.B.call(*fn, {result, loV, hiV, C.B.const_i64(0)}, C.B.typeVoid());
    } else {
      ValueId elemV = C.val.count(elem) ? C.val[elem] : kNoValue;
      if (elemV == kNoValue) continue;
      ValueId wordIdx = C.B.lshr_i64(elemV, C.B.const_i64(6));
      ValueId bitIdx  = C.B.and_i64(elemV, C.B.const_i64(63));
      ValueId mask    = C.B.shl_i64(C.B.const_i64(1), bitIdx);
      ValueId wordPtr = C.B.gep(C.B.typeI64(), result, wordIdx);
      ValueId word    = C.B.load_ty(C.B.typeI64(), wordPtr);
      C.B.store_ty(C.B.typeI64(), wordPtr, C.B.or_i64(word, mask));
    }
  }
  C.val[&node] = result;
}

void impl_lower_dispose_stmt(LoweringContext& C,
                              const ::bucle::ast::BaseASTNode& node,
                              const std::string& ptrVarField) {
  const auto* ptrVarNode = child_field(node, ptrVarField);
  const auto* sym = resolved_symbol(C, ptrVarNode);
  if (!sym || !sym->declaredType) return;
  const auto* ptrSemTy = sym->declaredType;
  if (ptrSemTy->kind != ::bucle::sem::TypeKind::Pointer) return;

  ensure_slot(C, sym);
  ValueId slot = slot_for(C, sym);
  if (slot == kNoValue) return;

  Type* ptrBirTy = bir_type(C, ptrSemTy);
  ValueId ptrVal = C.B.load_ty(ptrBirTy, slot);
  C.B.dispose_heap(ptrVal);
}

// ============================================================
// FOR / NEXT opcodes
// ============================================================

static void for_vacuity_branch(LoweringContext& C,
                               ValueId fromVal, ValueId toVal, ValueId stepVal,
                               long long postLine) {
  // Compute comparisons FIRST (while builder is still in the current line block),
  // then create the target blocks (which would move the builder position).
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

void impl_lower_sm_for(LoweringContext& C,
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

  // Evaluate FROM, TO, STEP.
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
  if (stepVal == kNoValue) stepVal = C.B.const_f64(1.0); // default STEP = 1

  // Ensure var slot exists.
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

void impl_lower_sm_next(LoweringContext& C,
                        const ::bucle::ast::BaseASTNode& node,
                        const std::string& varField) {
  if (!C.currentFn || C.pcSlot == kNoValue) return;
  const auto* varNd = child_field(node, varField);
  if (!varNd) return;
  std::string varName; varNd->getFieldStr("identifier", varName);
  auto it = C.forLoops.find(varName);
  if (it == C.forLoops.end()) {
    // NEXT without matching FOR: compile-time detection — emit error and stop.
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

  // Step.
  ValueId cur  = C.B.load_ty(C.B.typeF64(), varSlot);
  ValueId stp  = C.B.load_ty(C.B.typeF64(), rec.stepSlot);
  ValueId nxt  = C.B.add_f64(cur, stp);
  C.B.store_ty(C.B.typeF64(), varSlot, nxt);

  // Limit check: (step>=0 AND new<=limit) OR (step<0 AND new>=limit).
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
  // Fall-through: lower_sm_program will store postLine pc and br dispatch.
}

// ============================================================
// GOTO-style state-machine opcodes
// ============================================================

void impl_lower_sm_program(LoweringContext& C,
                           const ::bucle::ast::BaseASTNode& node,
                           const std::string& linesField) {
  // Phase 1: collect (lineNumber, lineASTNode) pairs in program order.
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

  // Phase 2: ensure main() exists and record entry block.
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

  // Phase 3: state-machine variables in entry block.
  C.pcSlot   = C.B.alloca_ty(C.B.typeI64());
  C.gosubStk = C.B.alloca_array(C.B.typeI64(), C.B.const_i64(256));
  C.gosubSp  = C.B.alloca_ty(C.B.typeI64());
  C.B.store_ty(C.B.typeI64(), C.pcSlot,  C.B.const_i64(lines[0].num));
  C.B.store_ty(C.B.typeI64(), C.gosubSp, C.B.const_i64(0));
  // Seed the BUBAS RNG once at program entry (deterministic seed via bubas_rng_init).
  {
    Function* rngFn = ensure_fn(C, "bubas_rng_init", C.B.typeVoid(), {});
    (void)C.B.call(*rngFn, {}, C.B.typeVoid());
  }

  // Phase 3.5: FOR/NEXT pre-scan — builder still at entryBB, allocas go there directly.
  {
    struct ForPre { long long bodyLine; };
    std::unordered_map<std::string, ForPre> pending;
    for (size_t i = 0; i < lines.size(); ++i) {
      const auto* stmts = child_field(*lines[i].nd, "STATEMENTS");
      for (const auto* stmt : collect_sequence_items(stmts)) {
        const auto* varNd  = child_field(*stmt, "VARIABLE");
        if (!varNd) continue;
        std::string vn; varNd->getFieldStr("identifier", vn);
        if (vn.empty()) continue;
        if (child_field(*stmt, "FROM")) {
          // FOR: has FROM child
          long long bodyLine = (i + 1 < lines.size()) ? lines[i+1].num : -1LL;
          pending[vn] = {bodyLine};
        } else {
          // NEXT: has VARIABLE but no FROM
          auto pit = pending.find(vn);
          if (pit == pending.end()) continue;
          long long postLine = (i + 1 < lines.size()) ? lines[i+1].num : -1LL;
          LoweringContext::ForLoopRecord rec;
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

  // Phase 4: pre-create all blocks (createBlock advances the builder position).
  auto& dispatchBB = C.B.createBlock(*mainFn, "sm_dispatch");
  C.smDispatch = dispatchBB.name;

  std::vector<BasicBlock*> checkBBs;
  for (size_t i = 1; i < lines.size(); ++i)
    checkBBs.push_back(&C.B.createBlock(*mainFn,
        "sm_check" + std::to_string(lines[i].num)));

  auto& doneBB = C.B.createBlock(*mainFn, "sm_done");

  std::vector<BasicBlock*> lineBBs;
  for (const auto& li : lines)
    lineBBs.push_back(&C.B.createBlock(*mainFn,
        "sm_line" + std::to_string(li.num)));

  // Phase 5: mark entry as alloca insertion point (branch added after phase 9).
  C.allocaBlock = entryBB;

  // Phase 6: fill dispatch (compares pc with line[0]).
  C.B.positionAtEnd(&dispatchBB);
  {
    ValueId pcV = C.B.load_ty(C.B.typeI64(), C.pcSlot);
    ValueId cmp = C.B.icmp_i64(ICmpPred::EQ, pcV, C.B.const_i64(lines[0].num));
    const std::string& nxt = checkBBs.empty() ? doneBB.name : checkBBs[0]->name;
    C.B.cond_br(cmp, lineBBs[0]->name, nxt);
  }

  // Phase 7: fill check blocks (each reloads pc and compares with lines[i+1]).
  for (size_t i = 0; i < checkBBs.size(); ++i) {
    C.B.positionAtEnd(checkBBs[i]);
    ValueId pcV = C.B.load_ty(C.B.typeI64(), C.pcSlot);
    ValueId cmp = C.B.icmp_i64(ICmpPred::EQ, pcV, C.B.const_i64(lines[i+1].num));
    const std::string& nxt = (i + 1 < checkBBs.size())
                           ? checkBBs[i+1]->name : doneBB.name;
    C.B.cond_br(cmp, lineBBs[i+1]->name, nxt);
  }

  // Phase 8: done block — fell off end of program.
  C.B.positionAtEnd(&doneBB);
  if (!block_has_terminator(C.B.BB))
    C.B.ret_i32(C.B.const_i64(0));

  // Phase 9: fill per-line blocks.
  for (size_t i = 0; i < lines.size(); ++i) {
    C.B.positionAtEnd(lineBBs[i]);
    const long long nextPc = (i + 1 < lines.size()) ? lines[i+1].num : -1LL;
    C.smNextLine = nextPc;
    if (C.lowerStmtCallback) C.lowerStmtCallback(lines[i].nd);
    // Add fall-through if the block is still open.
    if (!block_has_terminator(C.B.BB)) {
      if (nextPc >= 0) {
        C.B.store_ty(C.B.typeI64(), C.pcSlot, C.B.const_i64(nextPc));
        C.B.br(dispatchBB.name);
      } else {
        C.B.ret_i32(C.B.const_i64(0));
      }
    }
  }

  // Phase 10: terminate entry block → dispatch (deferred so allocas land here first).
  C.B.positionAtEnd(entryBB);
  C.B.br(dispatchBB.name);
  C.allocaBlock = nullptr;
}

void impl_lower_sm_goto(LoweringContext& C,
                        const ::bucle::ast::BaseASTNode& node,
                        const std::string& targetField) {
  if (C.pcSlot == kNoValue || C.smDispatch.empty()) return;
  const auto* targetNd = child_field(node, targetField);
  if (!targetNd || block_has_terminator(C.B.BB)) return;
  double d = 0.0; targetNd->getField("value", d);
  C.B.store_ty(C.B.typeI64(), C.pcSlot, C.B.const_i64(static_cast<long long>(d)));
  C.B.br(C.smDispatch);
}

void impl_lower_sm_gosub(LoweringContext& C,
                         const ::bucle::ast::BaseASTNode& node,
                         const std::string& targetField) {
  if (C.pcSlot == kNoValue || C.smDispatch.empty()) return;
  const auto* targetNd = child_field(node, targetField);
  if (!targetNd || block_has_terminator(C.B.BB)) return;
  double d = 0.0; targetNd->getField("value", d);
  long long target = static_cast<long long>(d);
  // Push return line onto gosub stack.
  ValueId sp     = C.B.load_ty(C.B.typeI64(), C.gosubSp);
  ValueId stkPtr = C.B.gep(C.B.typeI64(), C.gosubStk, sp);
  C.B.store_ty(C.B.typeI64(), stkPtr, C.B.const_i64(C.smNextLine));
  C.B.store_ty(C.B.typeI64(), C.gosubSp, C.B.add_i64(sp, C.B.const_i64(1)));
  // Jump to target.
  C.B.store_ty(C.B.typeI64(), C.pcSlot, C.B.const_i64(target));
  C.B.br(C.smDispatch);
}

void impl_lower_sm_return(LoweringContext& C,
                          const ::bucle::ast::BaseASTNode& node) {
  (void)node;
  if (!C.currentFn || C.pcSlot == kNoValue || C.smDispatch.empty() || block_has_terminator(C.B.BB)) return;
  // Runtime underflow guard: RETURN without a prior GOSUB.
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

  // Pop gosub stack.
  C.B.positionAtEnd(&popBB);
  ValueId sp     = C.B.load_ty(C.B.typeI64(), C.gosubSp);
  ValueId sp1    = C.B.sub_i64(sp, C.B.const_i64(1));
  C.B.store_ty(C.B.typeI64(), C.gosubSp, sp1);
  ValueId stkPtr = C.B.gep(C.B.typeI64(), C.gosubStk, sp1);
  ValueId retPc  = C.B.load_ty(C.B.typeI64(), stkPtr);
  C.B.store_ty(C.B.typeI64(), C.pcSlot, retPc);
  C.B.br(C.smDispatch);
}

void impl_lower_basic_if(LoweringContext& C,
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

void impl_emit_raw_cstr(LoweringContext& C,
                        const ::bucle::ast::BaseASTNode& node,
                        const std::string& fieldName) {
  std::string text;
  if (!fieldName.empty()) node.getFieldStr(fieldName, text);
  C.val[&node] = C.B.const_cstr(text);
}

// ============================================================
// f64-typed opcodes — no semantic analysis required
// ============================================================

void impl_emit_f64_const(LoweringContext& C,
                         const ::bucle::ast::BaseASTNode& node,
                         const std::string& valueField) {
  double d = 0.0;
  node.getField(valueField, d);
  C.val[&node] = C.B.const_f64(d);
}

// Converts an i1 BIR value to a f64 0.0/1.0 via a conditional branch.
static ValueId f64_from_bool(LoweringContext& C, ValueId cond) {
  if (!C.currentFn) return C.B.const_f64(0.0);
  auto* preBB  = C.B.BB;
  // Hoist the alloca to the function entry block so LLVM mem2reg can promote it.
  // Without this, each re-entry of a loop-body block allocates fresh stack space,
  // causing unbounded stack growth and eventual stack overflow at runtime.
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

void impl_emit_f64_unary(LoweringContext& C,
                         const ::bucle::ast::BaseASTNode& node,
                         const std::string& operField,
                         const std::string& operandField) {
  std::string oper;
  node.getFieldStr(operField, oper);
  const auto* operand = child_field(node, operandField);
  ValueId v = (operand && C.val.count(operand)) ? C.val[operand] : C.B.const_f64(0.0);
  if (oper == "-") {
    C.val[&node] = C.B.sub_f64(C.B.const_f64(0.0), v);
  } else if (oper == "not") {
    ValueId cond = C.B.fcmp_f64(ICmpPred::EQ, v, C.B.const_f64(0.0));
    C.val[&node] = f64_from_bool(C, cond);
  } else {
    C.val[&node] = v; // '+' or unknown: pass-through
  }
}

void impl_emit_f64_binary(LoweringContext& C,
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
  // Arithmetic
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
  // Relational — produce 0.0/1.0
  if (oper == "=")  { C.val[&node] = f64_from_bool(C, C.B.fcmp_f64(ICmpPred::EQ,  L, R)); return; }
  if (oper == "<>") { C.val[&node] = f64_from_bool(C, C.B.fcmp_f64(ICmpPred::NE,  L, R)); return; }
  if (oper == "<")  { C.val[&node] = f64_from_bool(C, C.B.fcmp_f64(ICmpPred::SLT, L, R)); return; }
  if (oper == "<=") { C.val[&node] = f64_from_bool(C, C.B.fcmp_f64(ICmpPred::SLE, L, R)); return; }
  if (oper == ">")  { C.val[&node] = f64_from_bool(C, C.B.fcmp_f64(ICmpPred::SGT, L, R)); return; }
  if (oper == ">=") { C.val[&node] = f64_from_bool(C, C.B.fcmp_f64(ICmpPred::SGE, L, R)); return; }
  // Logical — both operands as booleans, result as 0.0/1.0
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
  C.val[&node] = C.B.const_f64(0.0); // fallback
}

void impl_load_f64_var(LoweringContext& C,
                       const ::bucle::ast::BaseASTNode& node,
                       const std::string& identField,
                       const std::string& roleField,
                       const std::string& addrRole) {
  std::string name;
  node.getFieldStr(identField, name);
  if (name.empty()) return;
  // Get or create the f64 alloca for this variable name.
  // Emit alloca in allocaBlock (entry block) to satisfy LLVM dominance.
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

void impl_lower_f64_assign(LoweringContext& C,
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

void impl_lower_basic_stop(LoweringContext& C,
                           const ::bucle::ast::BaseASTNode& node) {
  (void)node;
  if (!block_has_terminator(C.B.BB))
    C.B.ret_i32(C.B.const_i64(0));
}

void impl_lower_basic_print(LoweringContext& C,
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
      // Expression item: evaluate and print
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
      // Separator item
      std::string sep;
      item->getFieldStr("separator", sep);
      if (sep == "comma")
        (void)C.B.call(*fnTab, {}, voidTy);
      // "semicolon": silent — items abut each other
      lastWasSep = true;
    }
  }
  // Trailing newline unless suppressed by a trailing separator
  if (!lastWasSep)
    (void)C.B.call(*fnNl, {}, voidTy);
}

void impl_lower_basic_program(LoweringContext& C,
                              const ::bucle::ast::BaseASTNode& node,
                              const std::string& linesField) {
  // Find or create main()
  Function* mainFn = nullptr;
  for (auto& f : C.M.funcs) if (f.name == "main") { mainFn = &f; break; }
  if (!mainFn) {
    auto* fnT = C.B.typeFn(C.B.typeI32(), {});
    mainFn = &C.B.createFunction("main", fnT);
    BasicBlock& entry = C.B.createBlock(*mainFn, "entry");
    C.B.positionAtEnd(&entry);
    C.currentFn = mainFn;
  }
  // Iterate program lines as statements
  const auto* linesHead = child_field(node, linesField);
  for (const auto* line : collect_sequence_items(linesHead))
    if (C.lowerStmtCallback) C.lowerStmtCallback(line);
  // Terminate main if needed
  if (!block_has_terminator(C.B.BB))
    C.B.ret_i32(C.B.const_i64(0));
}

// ---- BUBAS array ops (no semantic type system required) ----

void impl_lower_bubas_dim(LoweringContext& C,
                          const ::bucle::ast::BaseASTNode& node,
                          const std::string& identField,
                          const std::string& dimsField) {
  const auto* identNd = child_field(node, identField);
  if (!identNd) return;
  std::string name;
  if (!identNd->getFieldStr("identifier", name)) return;

  // Collect compile-time dimension sizes from the DIMENSIONS chain.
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

  // Allocate in the current block (the dynamic path emits all allocas early).
  auto* savedBB = C.B.BB;
  if (C.allocaBlock) C.B.positionAtEnd(C.allocaBlock);
  ValueId base = C.B.alloca_array(C.B.typeF64(), C.B.const_i64(total));
  if (C.allocaBlock) C.B.positionAtEnd(savedBB);

  C.arraySlots[name] = base;
  C.arrayDims [name] = std::move(dims);
}

void impl_lower_bubas_array_access(LoweringContext& C,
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

  // Evaluate the index chain.
  const auto* indexHead = child_field(node, indexField);
  if (indexHead && C.lowerExprCallback) C.lowerExprCallback(indexHead);

  // Collect evaluated index values from the sequence.
  std::vector<ValueId> idxVals;
  for (const auto* item : collect_sequence_items(indexHead)) {
    ValueId v = C.val.count(item) ? C.val[item] : C.B.const_f64(1.0);
    idxVals.push_back(v);
  }

  // Compute 0-based flat index in row-major order.
  ValueId flat = C.B.const_i64(0);
  for (std::size_t k = 0; k < ndims; ++k) {
    long long stride = 1;
    for (std::size_t j = k + 1; j < ndims; ++j) stride *= dims[j];

    ValueId idx_f64 = (k < idxVals.size()) ? idxVals[k] : C.B.const_f64(1.0);
    ValueId idx_i64 = C.B.fptosi(idx_f64);
    ValueId adj     = C.B.sub_i64(idx_i64, C.B.const_i64(1));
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

// ---- BUBAS string ops (BIR-6) ----

void impl_lower_bubas_string_literal(LoweringContext& C,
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

void impl_lower_bubas_identifier(LoweringContext& C,
                                 const ::bucle::ast::BaseASTNode& node,
                                 const std::string& identField,
                                 const std::string& roleField) {
  std::string name;
  node.getFieldStr(identField, name);
  if (name.empty()) return;

  // Callee of a user-defined FN call: not a variable; handled by lower_bubas_fn_call.
  std::string role;
  node.getFieldStr(roleField, role);
  if (role == "function_callee") return;

  if (C.arraySlots.count(name)) {
    C.val[&node] = kNoValue;
    return;
  }

  const bool isAssignTarget = (role == "assignment_target");

  // Detect string vs numeric: check the "type" child node's "kind" field.
  // StringTypeASTNode.kind == "string"; NumericTypeASTNode.kind == "numeric".
  const auto* typeChild = child_field(node, "type");
  std::string typeKind;
  const bool isStrVar = typeChild &&
      typeChild->getFieldStr("kind", typeKind) && typeKind == "string";

  if (isStrVar) {
    // String variable: alloca i8* on first use, initialise to ptr_null.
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
    // Numeric variable: alloca f64 on first use.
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

void impl_lower_bubas_assign(LoweringContext& C,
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

void impl_lower_bubas_binary_op(LoweringContext& C,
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
  // Numeric path — delegates to the existing f64 binary logic.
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

void impl_lower_bubas_string_unary_fn(LoweringContext& C,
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
  } else {
    C.val[&node] = C.B.const_cstr("");
  }
  C.isStr[&node] = true;
}

void impl_lower_bubas_string_arg_numeric_fn(LoweringContext& C,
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

// ---- BUBAS user-defined functions (BIR-7) ----

void impl_lower_bubas_def_fn(LoweringContext& C,
                             const ::bucle::ast::BaseASTNode& node,
                             const std::string& nameField,
                             const std::string& paramsField,
                             const std::string& bodyField) {
  // Resolve the NAME child to get the function identifier and return type.
  const auto* nameNd = child_field(node, nameField);
  if (!nameNd) return;
  std::string fnName;
  nameNd->getFieldStr("identifier", fnName);
  if (fnName.empty()) return;

  // Determine return type from the TYPE child of the NAME node.
  const auto* typeChild = child_field(*nameNd, "TYPE");
  std::string typeKind;
  const bool isStrFn = typeChild &&
      typeChild->getFieldStr("kind", typeKind) && typeKind == "string";
  auto* f64Ty = C.B.typeF64();
  auto* ptrI8 = C.B.typePtr(C.B.typeI8());
  auto* retTy = isStrFn ? ptrI8 : f64Ty;

  const std::string birName = "bubas_fn_" + fnName;

  // Idempotence: if a function with this name already has a body, skip.
  for (auto& f : C.M.funcs)
    if (f.name == birName && !f.blocks.empty()) return;

  // Collect parameter names from the PARAMETERS chain (each ITEM is an IdentifierASTNode).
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

  // Build the BIR function type: all parameters are f64 in BUBAS.
  std::vector<Type*> paramTys(paramNames.size(), f64Ty);
  auto* fnTy = C.B.typeFnV(retTy, paramTys);

  // Save outer context BEFORE any createBlock/createFunction calls,
  // because createBlock mutates C.B.BB.
  auto*    savedFn         = C.currentFn;
  auto*    savedBB         = C.B.BB;
  auto*    savedAllocaBk   = C.allocaBlock;
  auto     savedNamedSlots = C.namedSlots;
  auto     savedStrSlots   = C.strSlots;

  // Create (or re-use a forward-declared) function.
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

  // Emit parameter alloca slots; outer variable slots remain visible.
  for (int i = 0; i < static_cast<int>(paramNames.size()); ++i) {
    ValueId slot = C.B.alloca_ty(f64Ty);
    ValueId argV = C.B.arg(i, f64Ty);
    C.B.store_ty(f64Ty, slot, argV);
    C.namedSlots[paramNames[i]] = slot;
  }

  // Lower the body expression.
  const auto* bodyNd = child_field(node, bodyField);
  if (bodyNd && C.lowerExprCallback) C.lowerExprCallback(bodyNd);

  // Emit return.
  ValueId retVal = (bodyNd && C.val.count(bodyNd)) ? C.val[bodyNd]
                 : (isStrFn ? C.B.ptr_null(ptrI8) : C.B.const_f64(0.0));
  if (!F.blocks.empty() && !F.blocks.back().insts.empty()) {
    const auto op = F.blocks.back().insts.back().op;
    if (op != Op::Ret) C.B.ret_val(retTy, retVal);
  } else {
    C.B.ret_val(retTy, retVal);
  }

  // Restore outer context.
  C.currentFn   = savedFn;
  C.B.BB        = savedBB;
  C.allocaBlock = savedAllocaBk;
  C.namedSlots  = std::move(savedNamedSlots);
  C.strSlots    = std::move(savedStrSlots);
}

void impl_lower_bubas_fn_call(LoweringContext& C,
                              const ::bucle::ast::BaseASTNode& node,
                              const std::string& calleeField,
                              const std::string& argumentsField) {
  // Resolve callee name and return type.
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

  // Find or forward-declare the BIR function.
  Function* fn = nullptr;
  for (auto& f : C.M.funcs)
    if (f.name == birName) { fn = &f; break; }
  if (!fn) {
    // Forward declaration: actual DEF FN will fill in the body later.
    fn = &C.B.createFunction(birName, C.B.typeFnV(retTy, {}));
  }

  // Collect evaluated argument values from the ARGUMENTS chain.
  // Argument expressions were evaluated post-order before this op runs.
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

// ---- BIR-8: INPUT, numeric unary math functions, RND ----

void impl_lower_bubas_input(LoweringContext& C,
                            const ::bucle::ast::BaseASTNode& node,
                            const std::string& targetField) {
  if (!C.currentFn) return;
  const auto* targetNd = child_field(node, targetField);
  if (!targetNd) return;
  std::string varName;
  targetNd->getFieldStr("identifier", varName);
  if (varName.empty()) return;
  // Lower TARGET to trigger slot allocation (alloca-on-first-use).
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
    // bubas_input_number() reads via scanf and returns the f64 value.
    Function* inFn = ensure_fn(C, "bubas_input_number", f64Ty, {});
    ValueId val = C.B.call(*inFn, {}, f64Ty);
    C.B.store_ty(f64Ty, slot, val);
  }
}

void impl_lower_bubas_numeric_unary_fn(LoweringContext& C,
                                       const ::bucle::ast::BaseASTNode& node,
                                       const std::string& nameField,
                                       const std::string& argField) {
  std::string name;
  node.getFieldStr(nameField, name);
  const auto* argNode = child_field(node, argField);
  if (argNode && C.lowerExprCallback) C.lowerExprCallback(argNode);
  ValueId argV = (argNode && C.val.count(argNode)) ? C.val[argNode] : C.B.const_f64(0.0);
  auto* f64Ty = C.B.typeF64();
  // Map BUBAS name → libm / runtime function name.
  std::string rtName;
  if      (name == "ABS") rtName = "fabs";
  else if (name == "ACS") rtName = "acos";
  else if (name == "ASN") rtName = "asin";
  else if (name == "ATN") rtName = "atan";
  else if (name == "COS") rtName = "cos";
  else if (name == "EXP") rtName = "exp";
  else if (name == "INT") rtName = "floor";
  else if (name == "LN")  rtName = "log";
  else if (name == "SIN") rtName = "sin";
  else if (name == "SQR") rtName = "sqrt";
  else if (name == "TAN") rtName = "tan";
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

void impl_lower_bubas_rnd(LoweringContext& C,
                          const ::bucle::ast::BaseASTNode& node) {
  auto* f64Ty = C.B.typeF64();
  Function* fn   = ensure_fn(C, "bubas_rnd", f64Ty, {});
  C.val[&node]   = C.B.call(*fn, {}, f64Ty);
  C.isStr[&node] = false;
}

} // namespace bucle::lower::ops
