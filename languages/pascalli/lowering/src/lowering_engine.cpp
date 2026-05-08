// =============================================
// File: languages\pascalli\lowering\src\lowering_engine.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/lowering/lowering_engine.hpp>

#include <bucle/compiler/frontend/ast/ast_node_factory.hpp>
#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/bir/instruction.hpp>
#include <bucle/compiler/bir/module.hpp>
#include <bucle/compiler/dyn-lower/context.hpp>
#include <bucle/compiler/sem/builtin.hpp>
#include <bucle/compiler/sem/context.hpp>
#include <bucle/compiler/sem/names.hpp>
#include <bucle/compiler/sem/symbol.hpp>
#include <bucle/compiler/sem/type.hpp>

#include <functional>
#include <string>
#include <unordered_set>
#include <vector>

namespace bucle::langs::pascalli::lowering {
namespace {

static const ::bucle::bir::ValueId kNoValue = ::bucle::bir::kNoValue;

static void collect_post_order_impl(
    const ::bucle::ast::BaseASTNode* node,
    std::vector<const ::bucle::ast::BaseASTNode*>& result,
    std::unordered_set<const ::bucle::ast::BaseASTNode*>& seen) {
  if (!node || !seen.insert(node).second) return;
  for (const auto& fd : node->getFieldDescriptors()) {
    ::bucle::ast::FieldRole role = fd.role;
    if (role==::bucle::ast::FieldRole::Auto && fd.getterAny)
      role = ::bucle::ast::FieldRole::Child;
    if (role!=::bucle::ast::FieldRole::Child || !fd.getterAny) continue;
    void* raw = nullptr;
    if (!fd.getterAny(const_cast<::bucle::ast::BaseASTNode*>(node),raw)||!raw) continue;
    collect_post_order_impl(static_cast<const ::bucle::ast::BaseASTNode*>(raw),result,seen);
  }
  result.push_back(node);
}

static std::vector<const ::bucle::ast::BaseASTNode*>
collect_post_order(const ::bucle::ast::BaseASTNode& root) {
  std::vector<const ::bucle::ast::BaseASTNode*> result;
  std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
  collect_post_order_impl(&root,result,seen);
  return result;
}

static std::vector<const ::bucle::ast::BaseASTNode*>
collect_sequence_items(const ::bucle::ast::BaseASTNode* head) {
  std::vector<const ::bucle::ast::BaseASTNode*> items;
  std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
  const ::bucle::ast::BaseASTNode* cur = head;
  while (cur && seen.insert(cur).second) {
    const ::bucle::ast::BaseASTNode* item=nullptr, *next=nullptr;
    (void)cur->getField("ITEM",item); (void)cur->getField("NEXT",next);
    if (item) items.push_back(item); cur=next;
  }
  return items;
}

static const ::bucle::ast::BaseASTNode*
child_field(const ::bucle::ast::BaseASTNode& node, const std::string& field) {
  if (field.empty()) return nullptr;
  const ::bucle::ast::BaseASTNode* child = nullptr;
  (void)node.getField(field,child);
  return child;
}

static bool block_has_terminator(const ::bucle::bir::BasicBlock* BB) {
  if (!BB || BB->insts.empty()) return false;
  const auto op = BB->insts.back().op;
  return op==::bucle::bir::Op::Ret||op==::bucle::bir::Op::Br||op==::bucle::bir::Op::CondBr;
}

static const ::bucle::sem::Type*
resolved_type(const ::bucle::lower::LoweringContext& C,
              const ::bucle::ast::BaseASTNode* n) {
  if (!C.S||!n) return nullptr;
  auto it=C.S->resolvedType.find(n);
  return it!=C.S->resolvedType.end()?it->second:nullptr;
}

static const ::bucle::sem::Symbol*
resolved_symbol(const ::bucle::lower::LoweringContext& C,
                const ::bucle::ast::BaseASTNode* n) {
  if (!C.S||!n) return nullptr;
  auto it=C.S->resolvedSymbol.find(n);
  return it!=C.S->resolvedSymbol.end()?it->second:nullptr;
}

static ::bucle::bir::ValueId
slot_for(const ::bucle::lower::LoweringContext& C,
         const ::bucle::sem::Symbol* sym) {
  if (!sym) return kNoValue;
  auto it=C.slots.find(sym);
  return it!=C.slots.end()?it->second:kNoValue;
}

static ::bucle::bir::Type*
bir_type(::bucle::lower::LoweringContext& C,
         const ::bucle::sem::Type* ty) {
  if (!ty) return C.B.typeI64();
  switch (ty->kind) {
    case ::bucle::sem::TypeKind::Boolean: return C.B.typeI1();
    case ::bucle::sem::TypeKind::Real:    return C.B.typeF64();
    case ::bucle::sem::TypeKind::String:  return C.B.typePtr(C.B.typeI8());
    default:                              return C.B.typeI64();
  }
}

static void ensure_slot(::bucle::lower::LoweringContext& C,
                        const ::bucle::sem::Symbol* sym) {
  if (!sym) return;
  if (slot_for(C,sym)!=kNoValue) return;
  if (sym->kind!=::bucle::sem::SymbolKind::Variable&&
      sym->kind!=::bucle::sem::SymbolKind::Parameter) return;
  const auto* _ty=sym->declaredType;
  if (_ty&&_ty->kind==::bucle::sem::TypeKind::Array&&_ty->elementType) {
    auto* _et=bir_type(C,_ty->elementType);
    long long _cnt=_ty->highBound-_ty->lowBound+1;
    C.slots[sym]=C.B.alloca_array(_et,C.B.const_i64(_cnt));
  } else {
    C.slots[sym]=C.B.alloca_ty(bir_type(C,_ty));
  }
}

static std::string canon_op(std::string_view text) {
  return ::bucle::sem::canonicalize_name(text,false);
}

static ::bucle::bir::BasicBlock&
label_block(::bucle::lower::LoweringContext& C, const std::string& name) {
  auto it=C.labelBlocks.find(name);
  if (it!=C.labelBlocks.end()) return *it->second;
  auto* saved=C.B.BB;
  ::bucle::bir::BasicBlock& bb=C.B.createBlock(*C.currentFn,name);
  C.labelBlocks[name]=&bb;
  C.B.positionAtEnd(saved);
  return bb;
}

static ::bucle::bir::Function*
ensure_fn(::bucle::lower::LoweringContext& C, const std::string& name,
          ::bucle::bir::Type* ret,
          std::initializer_list<::bucle::bir::Type*> params) {
  for (auto& f:C.M.funcs) if (f.name==name) return &f;
  return &C.B.createFunction(name,C.B.typeFn(ret,params));
}

static bool is_forward_or_external(
    const ::bucle::ast::BaseASTNode* impl) {
  if (!impl) return true;
  const ::bucle::ast::BaseASTNode* item=nullptr;
  if (!impl->getField("ITEM",item)||!item) return false;
  std::string text;
  if (!item->getFieldStr("text",text)) return false;
  return text=="forward"||text=="external";
}

static void lower_subroutine_body(
    ::bucle::lower::LoweringContext& C,
    const ::bucle::ast::BaseASTNode* impl,
    ::bucle::bir::Function& fn,
    const ::bucle::ast::BaseASTNode* paramsNode,
    const ::bucle::sem::Type* retType) {
  auto* savedBB=C.B.BB; auto* savedF=C.B.F; auto* savedFn=C.currentFn;
  auto savedLoops=std::move(C.loopStack); auto savedLabels=std::move(C.labelBlocks);
  auto savedResult=C.resultSlot; const auto* savedRetTy=C.resultType;
  const unsigned savedCounter=C.blockCounter;
  C.loopStack.clear(); C.labelBlocks.clear();
  C.resultSlot=kNoValue; C.resultType=retType; C.blockCounter=0;
  ::bucle::bir::BasicBlock& entry=C.B.createBlock(fn,"entry");
  C.B.positionAtEnd(&entry); C.currentFn=&fn;
  int paramIdx=0;
  const ::bucle::ast::BaseASTNode* paramsSeqHead=nullptr;
  if (paramsNode) paramsNode->getField("PARAMETERS",paramsSeqHead);
  for (const auto* item:collect_sequence_items(paramsSeqHead)) {
    const ::bucle::ast::BaseASTNode* identsHead=nullptr;
    item->getField("IDENTIFIERS",identsHead);
    for (const auto* ident:collect_sequence_items(identsHead)) {
      const auto* sym=resolved_symbol(C,ident);
      if (!sym){++paramIdx;continue;}
      ::bucle::bir::Type* paramTy=bir_type(C,sym->declaredType);
      ::bucle::bir::ValueId argVal=C.B.arg(paramIdx++,paramTy);
      ::bucle::bir::ValueId slot=C.B.alloca_ty(paramTy);
      C.slots[sym]=slot; C.B.store_ty(paramTy,slot,argVal);
    }
  }
  if (retType&&retType->kind!=::bucle::sem::TypeKind::Void) {
    ::bucle::bir::Type* rty=bir_type(C,retType);
    C.resultSlot=C.B.alloca_ty(rty);
  }
  for (const auto* stmt:collect_sequence_items(impl))
    if (C.lowerStmtCallback) C.lowerStmtCallback(stmt);
  if (!block_has_terminator(C.B.BB)) {
    if (C.resultSlot!=kNoValue&&retType&&retType->kind!=::bucle::sem::TypeKind::Void) {
      ::bucle::bir::Type* rty=bir_type(C,retType);
      C.B.ret_val(rty,C.B.load_ty(rty,C.resultSlot));
    } else { C.B.ret_void(); }
  }
  C.B.BB=savedBB; C.B.F=savedF; C.currentFn=savedFn;
  C.loopStack=std::move(savedLoops); C.labelBlocks=std::move(savedLabels);
  C.resultSlot=savedResult; C.resultType=savedRetTy; C.blockCounter=savedCounter;
}

static bool node_type_matches(
    const ::bucle::ast::BaseASTNode& node, const std::string& key) {
  std::string actual;
  if (!::bucle::ast::ASTNodeFactory::tryGetTypeNameById(node.nodeTypeId(),actual)) return false;
  if (actual==key) return true;
  const std::string suffix="::"+key;
  if (actual.size()>suffix.size())
    return actual.compare(actual.size()-suffix.size(),suffix.size(),suffix)==0;
  return false;
}

class GeneratedLowerer {
public:
  explicit GeneratedLowerer(::bucle::lower::LoweringContext& C) : C_(C) {
    C_.lowerExprCallback=[this](const ::bucle::ast::BaseASTNode* n){lowerExprTree(n);};
    C_.lowerStmtCallback=[this](const ::bucle::ast::BaseASTNode* n){lowerStatement(n);};
  }
  ~GeneratedLowerer() {
    C_.lowerExprCallback=nullptr; C_.lowerStmtCallback=nullptr;
  }

  void lowerExprTree(const ::bucle::ast::BaseASTNode* root) {
    if (!root) return;
    auto nodes=collect_post_order(*root);
    for (const auto* n:nodes) dispatchExpr(*n);
  }

  void lowerStatement(const ::bucle::ast::BaseASTNode* stmt) {
    if (!stmt) return;
    if (block_has_terminator(C_.B.BB)) {
      if (!node_type_matches(*stmt,"LabelEntryPointASTNode")) return;
    }
    dispatchStmt(*stmt);
  }

  void dispatchExpr(const ::bucle::ast::BaseASTNode& node) {
    if (node_type_matches(node,"UnaryOperatorASTNode")) { exec_UnaryOperatorASTNode(node); return; }
    if (node_type_matches(node,"NumberASTNode")) { exec_NumberASTNode(node); return; }
    if (node_type_matches(node,"ArrayAccessASTNode")) { exec_ArrayAccessASTNode(node); return; }
    if (node_type_matches(node,"FunctionCallASTNode")) { exec_FunctionCallASTNode(node); return; }
    if (node_type_matches(node,"BinaryOperatorASTNode")) { exec_BinaryOperatorASTNode(node); return; }
    if (node_type_matches(node,"BooleanASTNode")) { exec_BooleanASTNode(node); return; }
    if (node_type_matches(node,"IdentifierASTNode")) { exec_IdentifierASTNode(node); return; }
    if (node_type_matches(node,"StringASTNode")) { exec_StringASTNode(node); return; }
  }

  void dispatchStmt(const ::bucle::ast::BaseASTNode& node) {
    if (node_type_matches(node,"AssignmentStatementASTNode")) { exec_AssignmentStatementASTNode(node); return; }
    if (node_type_matches(node,"ProgramDeclarationASTNode")) { exec_ProgramDeclarationASTNode(node); return; }
    if (node_type_matches(node,"ForStatementASTNode")) { exec_ForStatementASTNode(node); return; }
    if (node_type_matches(node,"IfStatementASTNode")) { exec_IfStatementASTNode(node); return; }
    if (node_type_matches(node,"FunctionDeclarationASTNode")) { exec_FunctionDeclarationASTNode(node); return; }
    if (node_type_matches(node,"CaseStatementASTNode")) { exec_CaseStatementASTNode(node); return; }
    if (node_type_matches(node,"CompoundStatementASTNode")) { exec_CompoundStatementASTNode(node); return; }
    if (node_type_matches(node,"GotoStatementASTNode")) { exec_GotoStatementASTNode(node); return; }
    if (node_type_matches(node,"VarDeclarationBlockASTNode")) { exec_VarDeclarationBlockASTNode(node); return; }
    if (node_type_matches(node,"LabelEntryPointASTNode")) { exec_LabelEntryPointASTNode(node); return; }
    if (node_type_matches(node,"LoopControlStatementASTNode")) { exec_LoopControlStatementASTNode(node); return; }
    if (node_type_matches(node,"ProcedureCallStatementASTNode")) { exec_ProcedureCallStatementASTNode(node); return; }
    if (node_type_matches(node,"ProcedureDeclarationASTNode")) { exec_ProcedureDeclarationASTNode(node); return; }
    if (node_type_matches(node,"RepeatStatementASTNode")) { exec_RepeatStatementASTNode(node); return; }
    if (node_type_matches(node,"VarDeclarationItemASTNode")) { exec_VarDeclarationItemASTNode(node); return; }
    if (node_type_matches(node,"WhileStatementASTNode")) { exec_WhileStatementASTNode(node); return; }
  }

  void exec_UnaryOperatorASTNode(const ::bucle::ast::BaseASTNode& node) {
    { std::string _op; node.getFieldStr("oper",_op);
      _op=canon_op(_op);
      const auto* _on=child_field(node,"OPERAND");
      ::bucle::bir::ValueId _v=_on?C_.val[_on]:kNoValue;
      const auto* _ty=resolved_type(C_,&node);
      if (_op=="+") { C_.val[&node]=_v; }
      else if (_op=="-") {
        if (_ty&&_ty->kind==::bucle::sem::TypeKind::Real) C_.val[&node]=C_.B.sub_f64(C_.B.const_f64(0.0),_v);
        else C_.val[&node]=C_.B.sub_i64(C_.B.const_i64(0),_v);
      } else if (_op=="not") {
        if (_ty&&_ty->kind==::bucle::sem::TypeKind::Boolean) C_.val[&node]=C_.B.xor_i64(_v,C_.B.const_i1(true));
        else C_.val[&node]=C_.B.not_i64(_v);
      } else { C_.val[&node]=_v; } }
  }

  void exec_NumberASTNode(const ::bucle::ast::BaseASTNode& node) {
    { double _d=0.0; node.getField("value",_d);
      const auto* _ty=resolved_type(C_,&node);
      if (_ty&&_ty->kind==::bucle::sem::TypeKind::Real) C_.val[&node]=C_.B.const_f64(_d);
      else C_.val[&node]=C_.B.const_i64(static_cast<long long>(_d)); }
  }

  void exec_ArrayAccessASTNode(const ::bucle::ast::BaseASTNode& node) {
    { const auto* _vn=child_field(node,"ARRAY_VAR");
      const auto* _sy=_vn?resolved_symbol(C_,_vn):nullptr;
      const auto* _at=_sy?_sy->declaredType:nullptr;
      if (!_sy||!_at||_at->kind!=::bucle::sem::TypeKind::Array||!_at->elementType) {
        C_.val[&node]=C_.B.const_i64(0); }
      else {
        ensure_slot(C_,_sy);
        ::bucle::bir::ValueId _bp=slot_for(C_,_sy);
        if (_bp==kNoValue) { C_.val[&node]=C_.B.const_i64(0); }
        else {
          const auto* _xn=child_field(node,"INDEX");
          if (_xn&&C_.lowerExprCallback) C_.lowerExprCallback(_xn);
          ::bucle::bir::ValueId _xi=(_xn&&C_.val.count(_xn))?C_.val[_xn]:C_.B.const_i64(0);
          long long _low=_at->lowBound;
          ::bucle::bir::ValueId _off=(_low==0)?_xi:C_.B.sub_i64(_xi,C_.B.const_i64(_low));
          ::bucle::bir::Type* _et=bir_type(C_,_at->elementType);
          ::bucle::bir::ValueId _ep=C_.B.gep(_et,_bp,_off);
          std::string _rl; node.getFieldStr("role",_rl);
          if (_rl=="array_assignment_lhs") C_.addr[&node]=_ep;
          else C_.val[&node]=C_.B.load_ty(_et,_ep); } } }
  }

  void exec_AssignmentStatementASTNode(const ::bucle::ast::BaseASTNode& node) {
    { const auto* _rn=child_field(node,"RHS");
      const auto* _ln=child_field(node,"LHS");
      if (C_.lowerExprCallback) C_.lowerExprCallback(_rn);
      if (C_.lowerExprCallback) C_.lowerExprCallback(_ln);
      if (!_ln||!_rn) return;
      ::bucle::bir::ValueId _av=C_.addr.count(_ln)?C_.addr[_ln]:kNoValue;
      if (_av==kNoValue) { const auto* _sy=resolved_symbol(C_,_ln); ensure_slot(C_,_sy); _av=slot_for(C_,_sy); }
      if (_av==kNoValue) return;
      ::bucle::bir::ValueId _rv=C_.val.count(_rn)?C_.val[_rn]:kNoValue; if(_rv==kNoValue) return;
      const auto* _sy=resolved_symbol(C_,_ln);
      const auto* _sty=_sy?_sy->declaredType:resolved_type(C_,_ln);
      C_.B.store_ty(bir_type(C_,_sty),_av,_rv); }
  }

  void exec_FunctionCallASTNode(const ::bucle::ast::BaseASTNode& node) {
    { const auto* _cn=child_field(node,"CALLEE");
      const auto* _sym=resolved_symbol(C_,_cn); if(!_sym) return;
      auto _fi=C_.symToFn.find(_sym); if(_fi==C_.symToFn.end()) return;
      std::vector<::bucle::bir::ValueId> _ca;
      const auto* _ah=child_field(node,"ARGUMENTS");
      for (const auto* _a:collect_sequence_items(_ah)) {
        auto _vi=C_.val.find(_a); if(_vi!=C_.val.end()) _ca.push_back(_vi->second); }
      const auto* _rty=resolved_type(C_,&node);
      C_.val[&node]=C_.B.call_v(*_fi->second,_ca,bir_type(C_,_rty)); }
  }

  void exec_ProgramDeclarationASTNode(const ::bucle::ast::BaseASTNode& node) {
    { ::bucle::bir::Function* _mf=nullptr;
      for (auto& _f:C_.M.funcs) if (_f.name=="main"){_mf=&_f;break;}
      if (!_mf) { auto* _ft=C_.B.typeFn(C_.B.typeI32(),{});
        _mf=&C_.B.createFunction("main",_ft);
        ::bucle::bir::BasicBlock& _e=C_.B.createBlock(*_mf,"entry");
        C_.B.positionAtEnd(&_e); C_.currentFn=_mf; }
      const auto* _dh=child_field(node,"DECLARATIONS");
      for (const auto* _d:collect_sequence_items(_dh))
        if (C_.lowerStmtCallback) C_.lowerStmtCallback(_d);
      const auto* _mn=child_field(node,"MAIN");
      if (_mn&&C_.lowerStmtCallback) C_.lowerStmtCallback(_mn);
      if (!block_has_terminator(C_.B.BB)) C_.B.ret_i32(C_.B.const_i64(0)); }
  }

  void exec_ForStatementASTNode(const ::bucle::ast::BaseASTNode& node) {
    { const auto* _vn=child_field(node,"VARIABLE");
      const auto* _sy=resolved_symbol(C_,_vn); ensure_slot(C_,_sy);
      ::bucle::bir::ValueId _vsl=slot_for(C_,_sy); if(_vsl==kNoValue) return;
      ::bucle::bir::Type* _vty=bir_type(C_,_sy?_sy->declaredType:nullptr);
      const auto* _sn=child_field(node,"STEP_VALUE");
      double _sv=1.0; if(_sn) _sn->getField("value",_sv);
      const long long _step=(_sv<0.0)?-1LL:1LL;
      const ::bucle::bir::ICmpPred _fp=(_step>0)
        ? ::bucle::bir::ICmpPred::SLE : ::bucle::bir::ICmpPred::SGE;
      const auto* _in=child_field(node,"INITIALIZATION");
      if (C_.lowerExprCallback) C_.lowerExprCallback(_in);
      ::bucle::bir::ValueId _iv=_in&&C_.val.count(_in)?C_.val[_in]:kNoValue;
      if (_iv!=kNoValue) C_.B.store_ty(_vty,_vsl,_iv);
      auto* _pre=C_.B.BB;
      auto& _hdr=C_.B.createBlock(*C_.currentFn,C_.freshLabel("for.header"));
      auto& _bdy=C_.B.createBlock(*C_.currentFn,C_.freshLabel("for.body"));
      auto& _stp=C_.B.createBlock(*C_.currentFn,C_.freshLabel("for.step"));
      auto& _ext=C_.B.createBlock(*C_.currentFn,C_.freshLabel("for.exit"));
      C_.B.positionAtEnd(_pre); C_.B.br(_hdr.name);
      C_.B.positionAtEnd(&_hdr);
      const auto* _codn=child_field(node,"CONDITION");
      if (C_.lowerExprCallback) C_.lowerExprCallback(_codn);
      ::bucle::bir::ValueId _bv=_codn&&C_.val.count(_codn)?C_.val[_codn]:kNoValue;
      ::bucle::bir::ValueId _ci=C_.B.load_ty(_vty,_vsl);
      ::bucle::bir::ValueId _cmp=(_bv!=kNoValue)?C_.B.icmp_i64(_fp,_ci,_bv):C_.B.const_i1(false);
      C_.B.cond_br(_cmp,_bdy.name,_ext.name);
      C_.B.positionAtEnd(&_bdy);
      C_.loopStack.push_back({&_stp,&_ext});
      const auto* _bn=child_field(node,"BODY");
      if (_bn&&C_.lowerStmtCallback) C_.lowerStmtCallback(_bn);
      C_.loopStack.pop_back();
      if (!block_has_terminator(C_.B.BB)) C_.B.br(_stp.name);
      C_.B.positionAtEnd(&_stp);
      ::bucle::bir::ValueId _pi=C_.B.load_ty(_vty,_vsl);
      C_.B.store_ty(_vty,_vsl,C_.B.add_i64(_pi,C_.B.const_i64(_step)));
      C_.B.br(_hdr.name);
      C_.B.positionAtEnd(&_ext); }
  }

  void exec_BinaryOperatorASTNode(const ::bucle::ast::BaseASTNode& node) {
    { std::string _op; node.getFieldStr("oper",_op); _op=canon_op(_op);
      const auto* _ln=child_field(node,"LHS");
      const auto* _rn=child_field(node,"RHS");
      ::bucle::bir::ValueId _L=_ln?C_.val[_ln]:kNoValue, _R=_rn?C_.val[_rn]:kNoValue;
      const auto* _nTy=resolved_type(C_,&node), *_lTy=resolved_type(C_,_ln);
      const bool _fp=_nTy&&_nTy->kind==::bucle::sem::TypeKind::Real;
      const bool _fpc=_lTy&&_lTy->kind==::bucle::sem::TypeKind::Real;
      if (_op=="*"){C_.val[&node]=_fp?C_.B.mul_f64(_L,_R):C_.B.mul_i64(_L,_R);return;}
      if (_op=="/"){C_.val[&node]=_fp?C_.B.fdiv_f64(_L,_R):C_.B.sdiv_i64(_L,_R);return;}
      if (_op=="div"){C_.val[&node]=C_.B.sdiv_i64(_L,_R);return;}
      if (_op=="mod"){C_.val[&node]=C_.B.srem_i64(_L,_R);return;}
      if (_op=="and"){C_.val[&node]=C_.B.and_i64(_L,_R);return;}
      if (_op=="shr"||_op==">>"){C_.val[&node]=C_.B.lshr_i64(_L,_R);return;}
      if (_op=="shl"||_op=="<<"){C_.val[&node]=C_.B.shl_i64(_L,_R);return;}
      if (_op=="+"){C_.val[&node]=_fp?C_.B.add_f64(_L,_R):C_.B.add_i64(_L,_R);return;}
      if (_op=="-"){C_.val[&node]=_fp?C_.B.sub_f64(_L,_R):C_.B.sub_i64(_L,_R);return;}
      if (_op=="or"){C_.val[&node]=C_.B.or_i64(_L,_R);return;}
      if (_op=="xor"){C_.val[&node]=C_.B.xor_i64(_L,_R);return;}
      if (_fpc) {
        using P=::bucle::bir::ICmpPred;
        if (_op=="=") {C_.val[&node]=C_.B.fcmp_f64(P::EQ,_L,_R);return;}
        if (_op=="<>"){C_.val[&node]=C_.B.fcmp_f64(P::NE,_L,_R);return;}
        if (_op=="<") {C_.val[&node]=C_.B.fcmp_f64(P::SLT,_L,_R);return;}
        if (_op=="<="){C_.val[&node]=C_.B.fcmp_f64(P::SLE,_L,_R);return;}
        if (_op==">") {C_.val[&node]=C_.B.fcmp_f64(P::SGT,_L,_R);return;}
        if (_op==">="){C_.val[&node]=C_.B.fcmp_f64(P::SGE,_L,_R);return;}
      } else {
        using P=::bucle::bir::ICmpPred;
        if (_op=="=") {C_.val[&node]=C_.B.icmp_i64(P::EQ,_L,_R);return;}
        if (_op=="<>"){C_.val[&node]=C_.B.icmp_i64(P::NE,_L,_R);return;}
        if (_op=="<") {C_.val[&node]=C_.B.icmp_i64(P::SLT,_L,_R);return;}
        if (_op=="<="){C_.val[&node]=C_.B.icmp_i64(P::SLE,_L,_R);return;}
        if (_op==">") {C_.val[&node]=C_.B.icmp_i64(P::SGT,_L,_R);return;}
        if (_op==">="){C_.val[&node]=C_.B.icmp_i64(P::SGE,_L,_R);return;}
      }
      C_.val[&node]=_L; }
  }

  void exec_IfStatementASTNode(const ::bucle::ast::BaseASTNode& node) {
    { const auto* _cn=child_field(node,"CONDITION");
      if (C_.lowerExprCallback) C_.lowerExprCallback(_cn);
      ::bucle::bir::ValueId _cond=_cn&&C_.val.count(_cn)?C_.val[_cn]:kNoValue;
      if (_cond==kNoValue) _cond=C_.B.const_i1(false);
      auto* _pre=C_.B.BB;
      auto& _th=C_.B.createBlock(*C_.currentFn,C_.freshLabel("if.then"));
      auto& _mg=C_.B.createBlock(*C_.currentFn,C_.freshLabel("if.merge"));
      const auto* _en=child_field(node,"ELSE_BRANCH");
      ::bucle::bir::BasicBlock* _eb=nullptr;
      if (_en) { auto& _e2=C_.B.createBlock(*C_.currentFn,C_.freshLabel("if.else")); _eb=&_e2; }
      C_.B.positionAtEnd(_pre);
      C_.B.cond_br(_cond,_th.name,_eb?_eb->name:_mg.name);
      C_.B.positionAtEnd(&_th);
      const auto* _tn=child_field(node,"THEN_BRANCH");
      if (_tn&&C_.lowerStmtCallback) C_.lowerStmtCallback(_tn);
      if (!block_has_terminator(C_.B.BB)) C_.B.br(_mg.name);
      if (_eb&&_en) { C_.B.positionAtEnd(_eb);
        if (C_.lowerStmtCallback) C_.lowerStmtCallback(_en);
        if (!block_has_terminator(C_.B.BB)) C_.B.br(_mg.name); }
      C_.B.positionAtEnd(&_mg); }
  }

  void exec_FunctionDeclarationASTNode(const ::bucle::ast::BaseASTNode& node) {
    { const auto* _in=child_field(node,"IDENT"); if(!_in) return;
      std::string _fn; _in->getFieldStr("identifier",_fn);
      const auto* _sym=resolved_symbol(C_,_in);
      const auto* _rn=child_field(node,"RETURNTYPE");
      const auto* _rty=resolved_type(C_,_rn);
      ::bucle::bir::Type* _rb=bir_type(C_,_rty);
      const auto* _pn=child_field(node,"PARAMETERS");
      std::vector<::bucle::bir::Type*> _pts;
      if (_pn) { const ::bucle::ast::BaseASTNode* _ph=nullptr; _pn->getField("PARAMETERS",_ph);
        for (const auto* _item:collect_sequence_items(_ph)) {
          const ::bucle::ast::BaseASTNode* _ih=nullptr; _item->getField("IDENTIFIERS",_ih);
          for (const auto* _id:collect_sequence_items(_ih)) {
            const auto* _s=resolved_symbol(C_,_id);
            _pts.push_back(bir_type(C_,_s?_s->declaredType:nullptr)); } } }
      ::bucle::bir::Type* _fty=C_.B.typeFnV(_rb,_pts);
      ::bucle::bir::Function* _ff=nullptr;
      for (auto& _f:C_.M.funcs) if (_f.name==_fn){_ff=&_f;break;}
      if (!_ff) _ff=&C_.B.createFunction(_fn,_fty);
      if (_sym) C_.symToFn[_sym]=_ff;
      const auto* _im=child_field(node,"IMPLEMENTATION");
      if (!is_forward_or_external(_im)&&_ff->blocks.empty())
        lower_subroutine_body(C_,_im,*_ff,_pn,_rty); }
  }

  void exec_BooleanASTNode(const ::bucle::ast::BaseASTNode& node) {
    { std::string _bt; node.getFieldStr("value", _bt); C_.val[&node] = C_.B.const_i1(_bt=="true"||_bt=="1"); }
  }

  void exec_CaseStatementASTNode(const ::bucle::ast::BaseASTNode& node) {
    { const auto* _vn=child_field(node,"VALUE");
      if (C_.lowerExprCallback) C_.lowerExprCallback(_vn);
      ::bucle::bir::ValueId _cv=_vn&&C_.val.count(_vn)?C_.val[_vn]:kNoValue; if(_cv==kNoValue) return;
      auto* _pre=C_.B.BB;
      auto& _mrg=C_.B.createBlock(*C_.currentFn,C_.freshLabel("case.merge"));
      const auto* _own=child_field(node,"OTHERWISE");
      ::bucle::bir::BasicBlock* _obb=nullptr;
      if (_own){auto& _ob=C_.B.createBlock(*C_.currentFn,C_.freshLabel("case.otherwise"));_obb=&_ob;}
      ::bucle::bir::BasicBlock* _fft=_obb?_obb:&_mrg;
      struct _IE{const ::bucle::ast::BaseASTNode* it;::bucle::bir::BasicBlock* bb;};
      std::vector<_IE> _es;
      const auto* _cih=child_field(node,"CASE_ITEMS");
      for (const auto* _ci:collect_sequence_items(_cih)) {
        auto& _bb=C_.B.createBlock(*C_.currentFn,C_.freshLabel("case.body")); _es.push_back({_ci,&_bb}); }
      struct _CE{::bucle::bir::BasicBlock* chk;const ::bucle::ast::BaseASTNode* sel;::bucle::bir::BasicBlock* body,*next;};
      std::vector<_CE> _cs;
      for (const auto& _e:_es) {
        const ::bucle::ast::BaseASTNode* _sh=nullptr; _e.it->getField("SELECTORS",_sh);
        for (const auto* _s:collect_sequence_items(_sh)) {
          auto& _chk=C_.B.createBlock(*C_.currentFn,C_.freshLabel("case.check")); _cs.push_back({&_chk,_s,_e.bb,nullptr}); } }
      for (std::size_t _i=0;_i<_cs.size();++_i) _cs[_i].next=(_i+1<_cs.size())?_cs[_i+1].chk:_fft;
      C_.B.positionAtEnd(_pre); C_.B.br(_cs.empty()?_fft->name:_cs[0].chk->name);
      for (const auto& _c:_cs) { C_.B.positionAtEnd(_c.chk);
        if (C_.lowerExprCallback) C_.lowerExprCallback(_c.sel);
        ::bucle::bir::ValueId _sv=C_.val.count(_c.sel)?C_.val[_c.sel]:kNoValue;
        if (_sv==kNoValue){C_.B.br(_c.next->name);continue;}
        C_.B.cond_br(C_.B.icmp_i64(::bucle::bir::ICmpPred::EQ,_cv,_sv),_c.body->name,_c.next->name); }
      for (const auto& _e:_es) { C_.B.positionAtEnd(_e.bb);
        const ::bucle::ast::BaseASTNode* _sn=nullptr; _e.it->getField("STATEMENT",_sn);
        if (_sn&&C_.lowerStmtCallback) C_.lowerStmtCallback(_sn);
        if (!block_has_terminator(C_.B.BB)) C_.B.br(_mrg.name); }
      if (_obb&&_own){C_.B.positionAtEnd(_obb);
        if (C_.lowerStmtCallback) C_.lowerStmtCallback(_own);
        if (!block_has_terminator(C_.B.BB)) C_.B.br(_mrg.name);}
      C_.B.positionAtEnd(&_mrg); }
  }

  void exec_CompoundStatementASTNode(const ::bucle::ast::BaseASTNode& node) {
    { const auto* _h=child_field(node,"STATEMENTS");
      for (const auto* _s:collect_sequence_items(_h))
        if (C_.lowerStmtCallback) C_.lowerStmtCallback(_s); }
  }

  void exec_GotoStatementASTNode(const ::bucle::ast::BaseASTNode& node) {
    { const auto* _ln=child_field(node,"LABEL"); if(!_ln) return;
      std::string _id; _ln->getFieldStr("identifier",_id);
      ::bucle::bir::BasicBlock& _lbb=label_block(C_,"label."+_id);
      if (!block_has_terminator(C_.B.BB)) C_.B.br(_lbb.name); }
  }

  void exec_IdentifierASTNode(const ::bucle::ast::BaseASTNode& node) {
    if (C_.S) {
      auto _cit=C_.S->resolvedCall.find(&node);
      if (_cit!=C_.S->resolvedCall.end()) {
        if (_cit->second.builtin==::bucle::sem::BuiltinKind::InputLn) {
          std::string _role3; node.getFieldStr("role",_role3);
          if (_role3!="func_callee"&&_role3!="procedure_callee") {
            const auto* _rty=resolved_type(C_,&node);
            ::bucle::bir::Type* _rt=bir_type(C_,_rty);
            ::bucle::bir::Function* _f=ensure_fn(C_,"read_line",_rt,{});
            C_.val[&node]=C_.B.call_v(*_f,{},_rt);
          }
          return;
        }
      }
    }
    { const auto* _sym=resolved_symbol(C_,&node); if(!_sym) return;
      if (_sym->kind==::bucle::sem::SymbolKind::Function) {
        auto _fi=C_.symToFn.find(_sym);
        const bool _icf=(_fi!=C_.symToFn.end()&&_fi->second==C_.currentFn);
        if (_icf&&C_.resultSlot!=kNoValue) {
          std::string _r; node.getFieldStr("role",_r);
          if (_r=="variable_assignment_lhs") C_.addr[&node]=C_.resultSlot;
          else C_.val[&node]=C_.B.load_ty(bir_type(C_,C_.resultType),C_.resultSlot);
        } else if (!_icf&&_fi!=C_.symToFn.end()) {
          std::string _role2; node.getFieldStr("role",_role2);
          if (_role2!="func_callee"&&_role2!="procedure_callee") {
            const auto* _fty=_sym->declaredType;
            ::bucle::bir::Type* _ret=(_fty&&_fty->kind==::bucle::sem::TypeKind::Function
              &&!_fty->params.empty())?bir_type(C_,_fty->params.front()):C_.B.typeVoid();
            C_.val[&node]=C_.B.call_v(*_fi->second,{},_ret);
          }
        } return;
      }
      if (_sym->kind==::bucle::sem::SymbolKind::Constant) {
        if (C_.S) { auto _ci=C_.S->constValue.find(&node);
          if (_ci!=C_.S->constValue.end()&&_ci->second.kind==::bucle::sem::ConstValue::Kind::Int)
            C_.val[&node]=C_.B.const_i64(_ci->second.intValue); } return;
      }
      ensure_slot(C_,_sym);
      ::bucle::bir::ValueId _sl=slot_for(C_,_sym); if(_sl==kNoValue) return;
      std::string _r; node.getFieldStr("role",_r);
      if (_r=="variable_assignment_lhs") C_.addr[&node]=_sl;
      else if (_r!="array_base") C_.val[&node]=C_.B.load_ty(bir_type(C_,_sym->declaredType),_sl); }
  }

  void exec_VarDeclarationBlockASTNode(const ::bucle::ast::BaseASTNode& node) {
    { const auto* _h=child_field(node,"VARIABLES");
      for (const auto* _s:collect_sequence_items(_h))
        if (C_.lowerStmtCallback) C_.lowerStmtCallback(_s); }
  }

  void exec_LabelEntryPointASTNode(const ::bucle::ast::BaseASTNode& node) {
    { const auto* _ln=child_field(node,"LABEL"); if(!_ln) return;
      std::string _id; _ln->getFieldStr("identifier",_id);
      ::bucle::bir::BasicBlock& _lbb=label_block(C_,"label."+_id);
      if (!block_has_terminator(C_.B.BB)) C_.B.br(_lbb.name);
      C_.B.positionAtEnd(&_lbb);
      const auto* _sn=child_field(node,"STATEMENT");
      if (_sn&&C_.lowerStmtCallback) C_.lowerStmtCallback(_sn); }
  }

  void exec_LoopControlStatementASTNode(const ::bucle::ast::BaseASTNode& node) {
    { if (C_.loopStack.empty()) return;
      const auto& _lc=C_.loopStack.back();
      std::string _ct; node.getFieldStr("type",_ct);
      if (_ct=="break"&&_lc.exit) C_.B.br(_lc.exit->name);
      else if (_ct=="continue"&&_lc.header) C_.B.br(_lc.header->name); }
  }

  void exec_ProcedureCallStatementASTNode(const ::bucle::ast::BaseASTNode& node) {
    { const auto* _ah=child_field(node,"ARGUMENTS");
      if (C_.lowerExprCallback) C_.lowerExprCallback(_ah);
      ::bucle::sem::BuiltinKind _bk=::bucle::sem::BuiltinKind::None;
      if (C_.S) { auto _it=C_.S->resolvedCall.find(&node);
        if (_it!=C_.S->resolvedCall.end()) _bk=_it->second.builtin; }
      if (_bk==::bucle::sem::BuiltinKind::None) {
        const auto* _cn=child_field(node,"CALLEE");
        if (_cn) { std::string _nm; _cn->getFieldStr("identifier",_nm);
          const std::string _k=canon_op(_nm);
          if (_k=="write")   _bk=::bucle::sem::BuiltinKind::Write;
          if (_k=="writeln") _bk=::bucle::sem::BuiltinKind::WriteLn;
          if (_k=="read")    _bk=::bucle::sem::BuiltinKind::Read;
          if (_k=="readln")  _bk=::bucle::sem::BuiltinKind::ReadLn; } }
      const bool _iW=_bk==::bucle::sem::BuiltinKind::Write;
      const bool _iWL=_bk==::bucle::sem::BuiltinKind::WriteLn;
      if (_iW||_iWL) {
        for (const auto* _an:collect_sequence_items(_ah)) {
          const auto* _ty=resolved_type(C_,_an);
          const std::string _tn=_ty?_ty->name:"integer";
          std::string _wf;
          if (_tn=="boolean") _wf="write_bool";
          else if (_tn=="integer") _wf="write_i64";
          else if (_tn=="real") _wf="write_f64";
          else if (_tn=="string") _wf="write_cstr";
          if (_wf.empty()) continue;
          ::bucle::bir::Type* _at=bir_type(C_,_ty);
          ::bucle::bir::Function* _ff=ensure_fn(C_,_wf,C_.B.typeVoid(),{_at});
          ::bucle::bir::ValueId _av=C_.val.count(_an)?C_.val[_an]:kNoValue;
          if (_av==kNoValue) _av=C_.B.const_i64(0);
          (void)C_.B.call(*_ff,{_av},C_.B.typeVoid()); }
        if (_iWL) { ::bucle::bir::Function* _nf=ensure_fn(C_,"write_newline",C_.B.typeVoid(),{});
          (void)C_.B.call(*_nf,{},C_.B.typeVoid()); }
        return; }
      if (_bk==::bucle::sem::BuiltinKind::Read||_bk==::bucle::sem::BuiltinKind::ReadLn) return;
      const auto* _cn2=child_field(node,"CALLEE");
      const auto* _sy=resolved_symbol(C_,_cn2); if(!_sy) return;
      auto _fi=C_.symToFn.find(_sy); if(_fi==C_.symToFn.end()) return;
      std::vector<::bucle::bir::ValueId> _ca;
      for (const auto* _a:collect_sequence_items(_ah)) {
        auto _vi=C_.val.find(_a); if(_vi!=C_.val.end()) _ca.push_back(_vi->second); }
      (void)C_.B.call_v(*_fi->second,_ca,C_.B.typeVoid()); }
  }

  void exec_ProcedureDeclarationASTNode(const ::bucle::ast::BaseASTNode& node) {
    { const auto* _in=child_field(node,"IDENT"); if(!_in) return;
      std::string _fn; _in->getFieldStr("identifier",_fn);
      const auto* _sym=resolved_symbol(C_,_in);
      const ::bucle::sem::Type* _rty=nullptr;
      ::bucle::bir::Type* _rb=C_.B.typeVoid();
      const auto* _pn=child_field(node,"PARAMETERS");
      std::vector<::bucle::bir::Type*> _pts;
      if (_pn) { const ::bucle::ast::BaseASTNode* _ph=nullptr; _pn->getField("PARAMETERS",_ph);
        for (const auto* _item:collect_sequence_items(_ph)) {
          const ::bucle::ast::BaseASTNode* _ih=nullptr; _item->getField("IDENTIFIERS",_ih);
          for (const auto* _id:collect_sequence_items(_ih)) {
            const auto* _s=resolved_symbol(C_,_id);
            _pts.push_back(bir_type(C_,_s?_s->declaredType:nullptr)); } } }
      ::bucle::bir::Type* _fty=C_.B.typeFnV(_rb,_pts);
      ::bucle::bir::Function* _ff=nullptr;
      for (auto& _f:C_.M.funcs) if (_f.name==_fn){_ff=&_f;break;}
      if (!_ff) _ff=&C_.B.createFunction(_fn,_fty);
      if (_sym) C_.symToFn[_sym]=_ff;
      const auto* _im=child_field(node,"IMPLEMENTATION");
      if (!is_forward_or_external(_im)&&_ff->blocks.empty())
        lower_subroutine_body(C_,_im,*_ff,_pn,nullptr); }
  }

  void exec_RepeatStatementASTNode(const ::bucle::ast::BaseASTNode& node) {
    { auto* _pre=C_.B.BB;
      auto& _bdy=C_.B.createBlock(*C_.currentFn,C_.freshLabel("repeat.body"));
      auto& _cnd=C_.B.createBlock(*C_.currentFn,C_.freshLabel("repeat.cond"));
      auto& _ext=C_.B.createBlock(*C_.currentFn,C_.freshLabel("repeat.exit"));
      C_.B.positionAtEnd(_pre); C_.B.br(_bdy.name);
      C_.B.positionAtEnd(&_bdy);
      C_.loopStack.push_back({&_cnd,&_ext});
      const auto* _bh=child_field(node,"BODY");
      for (const auto* _s:collect_sequence_items(_bh))
        if (C_.lowerStmtCallback) C_.lowerStmtCallback(_s);
      C_.loopStack.pop_back();
      if (!block_has_terminator(C_.B.BB)) C_.B.br(_cnd.name);
      C_.B.positionAtEnd(&_cnd);
      const auto* _cn=child_field(node,"CONDITION");
      if (C_.lowerExprCallback) C_.lowerExprCallback(_cn);
      ::bucle::bir::ValueId _cond=_cn&&C_.val.count(_cn)?C_.val[_cn]:kNoValue;
      if (_cond==kNoValue) _cond=C_.B.const_i1(true);
      C_.B.cond_br(_cond,_ext.name,_bdy.name);
      C_.B.positionAtEnd(&_ext); }
  }

  void exec_StringASTNode(const ::bucle::ast::BaseASTNode& node) {
    { std::string _t; node.getFieldStr("text", _t); C_.val[&node] = C_.B.const_cstr(_t); }
  }

  void exec_VarDeclarationItemASTNode(const ::bucle::ast::BaseASTNode& node) {
    { const auto* _h=child_field(node,"IDENTIFIERS");
      for (const auto* _i:collect_sequence_items(_h))
        ensure_slot(C_,resolved_symbol(C_,_i)); }
  }

  void exec_WhileStatementASTNode(const ::bucle::ast::BaseASTNode& node) {
    { auto* _pre=C_.B.BB;
      auto& _hdr=C_.B.createBlock(*C_.currentFn,C_.freshLabel("while.header"));
      auto& _bdy=C_.B.createBlock(*C_.currentFn,C_.freshLabel("while.body"));
      auto& _ext=C_.B.createBlock(*C_.currentFn,C_.freshLabel("while.exit"));
      C_.B.positionAtEnd(_pre); C_.B.br(_hdr.name);
      C_.B.positionAtEnd(&_hdr);
      const auto* _cn=child_field(node,"CONDITION");
      if (C_.lowerExprCallback) C_.lowerExprCallback(_cn);
      ::bucle::bir::ValueId _cond=_cn&&C_.val.count(_cn)?C_.val[_cn]:kNoValue;
      if (_cond==kNoValue) _cond=C_.B.const_i1(false);
      C_.B.cond_br(_cond,_bdy.name,_ext.name);
      C_.B.positionAtEnd(&_bdy);
      C_.loopStack.push_back({&_hdr,&_ext});
      const auto* _bn=child_field(node,"BODY");
      if (_bn&&C_.lowerStmtCallback) C_.lowerStmtCallback(_bn);
      C_.loopStack.pop_back();
      if (!block_has_terminator(C_.B.BB)) C_.B.br(_hdr.name);
      C_.B.positionAtEnd(&_ext); }
  }

private:
  ::bucle::lower::LoweringContext& C_;
};

} // namespace

void generated_lower_entry(
    const ::bucle::ast::BaseASTNode& root,
    ::bucle::bir::Module& mod,
    const ::bucle::sem::Context* sem) {
  ::bucle::lower::LoweringContext C(mod, sem);
  GeneratedLowerer lowerer(C);
  lowerer.lowerStatement(&root);
}

} // namespace bucle::langs::pascalli::lowering
