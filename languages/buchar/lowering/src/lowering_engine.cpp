// =============================================
// File: languages\buchar\lowering\src\lowering_engine.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/lowering/lowering_engine.hpp>
#include <bucle/compiler/lowering/ops/lower_ops.hpp>
#include <bucle/langs/buchar/lowering/context.hpp>
#include <bucle/langs/buchar/lowering/lower_ops.hpp>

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

namespace bucle::langs::buchar::lowering {
namespace {

// BUCHAR/1-96 (DG-1-96-A): a short-circuit right operand is left out of the
// list; its binary op lowers it inside the operand's own block.
static void collect_post_order_impl(
    ::bucle::lower::LoweringContext& C,
    const ::bucle::ast::BaseASTNode* node,
    std::vector<const ::bucle::ast::BaseASTNode*>& result,
    std::unordered_set<const ::bucle::ast::BaseASTNode*>& seen) {
  if (!node || !seen.insert(node).second) return;
  const ::bucle::ast::BaseASTNode* deferred=
      ::bucle::lower::ops::defer_logical_operand(C,*node);
  for (const auto& fd : node->getFieldDescriptors()) {
    ::bucle::ast::FieldRole role = fd.role;
    if (role==::bucle::ast::FieldRole::Auto && fd.getterAny)
      role = ::bucle::ast::FieldRole::Child;
    if (role!=::bucle::ast::FieldRole::Child || !fd.getterAny) continue;
    void* raw = nullptr;
    if (!fd.getterAny(const_cast<::bucle::ast::BaseASTNode*>(node),raw)||!raw) continue;
    const auto* child=static_cast<const ::bucle::ast::BaseASTNode*>(raw);
    if (child==deferred) continue;
    collect_post_order_impl(C,child,result,seen);
  }
  result.push_back(node);
}

static std::vector<const ::bucle::ast::BaseASTNode*>
collect_post_order(::bucle::lower::LoweringContext& C,
                   const ::bucle::ast::BaseASTNode& root) {
  std::vector<const ::bucle::ast::BaseASTNode*> result;
  std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
  collect_post_order_impl(C,&root,result,seen);
  return result;
}

static bool block_has_terminator(const ::bucle::bir::BasicBlock* BB) {
  if (!BB || BB->insts.empty()) return false;
  const auto op = BB->insts.back().op;
  return op==::bucle::bir::Op::Ret||op==::bucle::bir::Op::Br||op==::bucle::bir::Op::CondBr;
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
  explicit GeneratedLowerer(::bucle::langs::buchar::lowering::Context& C) : C_(C) {
    C_.unsignedIntegers=true;
    C_.shortCircuitNode="BinaryOpASTNode";
    C_.shortCircuitOperField="op";
    C_.shortCircuitRhsField="RHS";
    C_.bigIntFromI64Fn="buchar_bigint_from_i64";
    C_.bigIntFromU64Fn="buchar_bigint_from_u64";
    C_.bigIntFromDecimalFn="buchar_bigint_from_decimal";
    C_.lowerExprCallback=[this](const ::bucle::ast::BaseASTNode* n){lowerExprTree(n);};
    C_.lowerStmtCallback=[this](const ::bucle::ast::BaseASTNode* n){lowerStatement(n);};
  }
  ~GeneratedLowerer() {
    C_.lowerExprCallback=nullptr; C_.lowerStmtCallback=nullptr;
  }

  // BUCHAR/1-11 R1: an outermost expression tree opens its own ARC-temporary
  // frame only when the caller marked it a CONTROL-FLOW TEST, and then drains it
  // into the block that produced it, before any branch is emitted. Every other
  // root leaves its temporaries in the statement frame, so a statement op can
  // still withdraw what it takes ownership of.
  void lowerExprTree(const ::bucle::ast::BaseASTNode* root) {
    if (!root) return;
    const bool isRoot = (exprDepth_++ == 0);
    const bool ownFrame = isRoot && C_.consumeReleaseExprRootTemps();
    if (ownFrame) C_.pushArcTempFrame();
    auto nodes=collect_post_order(C_,*root);
    for (const auto* n:nodes) dispatchExpr(*n);
    if (ownFrame) ::bucle::lower::ops::emit_arc_temp_frame_release(C_);
    --exprDepth_;
  }

  void lowerStatement(const ::bucle::ast::BaseASTNode* stmt) {
    if (!stmt) return;
    if (block_has_terminator(C_.B.BB)) {
      if (!node_type_matches(*stmt,"LabelEntryPointASTNode")) return;
    }
    // The statement frame is the reparent target for a value a construct borrows
    // across its own control flow (the `match` subject, a for-in collection).
    C_.pushArcTempFrame();
    dispatchStmt(*stmt);
    ::bucle::lower::ops::emit_arc_temp_frame_release(C_);
  }

  void dispatchExpr(const ::bucle::ast::BaseASTNode& node) {
    if (node_type_matches(node,"ArrayConstructorASTNode")) { exec_ArrayConstructorASTNode(node); return; }
    if (node_type_matches(node,"ArrayLiteralASTNode")) { exec_ArrayLiteralASTNode(node); return; }
    if (node_type_matches(node,"ArrayTypeASTNode")) { exec_ArrayTypeASTNode(node); return; }
    if (node_type_matches(node,"AssocConstructorASTNode")) { exec_AssocConstructorASTNode(node); return; }
    if (node_type_matches(node,"AssocTypeASTNode")) { exec_AssocTypeASTNode(node); return; }
    if (node_type_matches(node,"BinaryOpASTNode")) { exec_BinaryOpASTNode(node); return; }
    if (node_type_matches(node,"BoolLiteralASTNode")) { exec_BoolLiteralASTNode(node); return; }
    if (node_type_matches(node,"CallASTNode")) { exec_CallASTNode(node); return; }
    if (node_type_matches(node,"CharLiteralASTNode")) { exec_CharLiteralASTNode(node); return; }
    if (node_type_matches(node,"DynArrayConstructorASTNode")) { exec_DynArrayConstructorASTNode(node); return; }
    if (node_type_matches(node,"IdentifierASTNode")) { exec_IdentifierASTNode(node); return; }
    if (node_type_matches(node,"ListConstructorASTNode")) { exec_ListConstructorASTNode(node); return; }
    if (node_type_matches(node,"ListTypeASTNode")) { exec_ListTypeASTNode(node); return; }
    if (node_type_matches(node,"MemberExprASTNode")) { exec_MemberExprASTNode(node); return; }
    if (node_type_matches(node,"NumberLiteralASTNode")) { exec_NumberLiteralASTNode(node); return; }
    if (node_type_matches(node,"QuantityArrayTypeASTNode")) { exec_QuantityArrayTypeASTNode(node); return; }
    if (node_type_matches(node,"RefExprASTNode")) { exec_RefExprASTNode(node); return; }
    if (node_type_matches(node,"SetConstructorASTNode")) { exec_SetConstructorASTNode(node); return; }
    if (node_type_matches(node,"SetTypeASTNode")) { exec_SetTypeASTNode(node); return; }
    if (node_type_matches(node,"SparseMatrixConstructorASTNode")) { exec_SparseMatrixConstructorASTNode(node); return; }
    if (node_type_matches(node,"StaticArrayTypeASTNode")) { exec_StaticArrayTypeASTNode(node); return; }
    if (node_type_matches(node,"StringLiteralASTNode")) { exec_StringLiteralASTNode(node); return; }
    if (node_type_matches(node,"StringSliceASTNode")) { exec_StringSliceASTNode(node); return; }
    if (node_type_matches(node,"SubscriptASTNode")) { exec_SubscriptASTNode(node); return; }
    if (node_type_matches(node,"TupleLiteralASTNode")) { exec_TupleLiteralASTNode(node); return; }
    if (node_type_matches(node,"TupleTypeASTNode")) { exec_TupleTypeASTNode(node); return; }
    if (node_type_matches(node,"UnaryOpASTNode")) { exec_UnaryOpASTNode(node); return; }
    if (node_type_matches(node,"VariantAsASTNode")) { exec_VariantAsASTNode(node); return; }
    if (node_type_matches(node,"VariantIsASTNode")) { exec_VariantIsASTNode(node); return; }
    if (node_type_matches(node,"ViewConstructorASTNode")) { exec_ViewConstructorASTNode(node); return; }
    if (node_type_matches(node,"ViewTypeASTNode")) { exec_ViewTypeASTNode(node); return; }
  }

  void dispatchStmt(const ::bucle::ast::BaseASTNode& node) {
    if (node_type_matches(node,"AssignmentASTNode")) { exec_AssignmentASTNode(node); return; }
    if (node_type_matches(node,"AugAssignASTNode")) { exec_AugAssignASTNode(node); return; }
    if (node_type_matches(node,"BasedimDeclASTNode")) { exec_BasedimDeclASTNode(node); return; }
    if (node_type_matches(node,"ConversionRuleASTNode")) { exec_ConversionRuleASTNode(node); return; }
    if (node_type_matches(node,"DefFunctionDeclASTNode")) { exec_DefFunctionDeclASTNode(node); return; }
    if (node_type_matches(node,"DimDeclASTNode")) { exec_DimDeclASTNode(node); return; }
    if (node_type_matches(node,"EnumTypeASTNode")) { exec_EnumTypeASTNode(node); return; }
    if (node_type_matches(node,"EnumValueASTNode")) { exec_EnumValueASTNode(node); return; }
    if (node_type_matches(node,"ExpressionDeclASTNode")) { exec_ExpressionDeclASTNode(node); return; }
    if (node_type_matches(node,"FieldDeclASTNode")) { exec_FieldDeclASTNode(node); return; }
    if (node_type_matches(node,"ForASTNode")) { exec_ForASTNode(node); return; }
    if (node_type_matches(node,"GroupedValueDeclASTNode")) { exec_GroupedValueDeclASTNode(node); return; }
    if (node_type_matches(node,"IfASTNode")) { exec_IfASTNode(node); return; }
    if (node_type_matches(node,"LetValueDeclASTNode")) { exec_LetValueDeclASTNode(node); return; }
    if (node_type_matches(node,"LoopControlASTNode")) { exec_LoopControlASTNode(node); return; }
    if (node_type_matches(node,"MatchASTNode")) { exec_MatchASTNode(node); return; }
    if (node_type_matches(node,"PrefixDeclASTNode")) { exec_PrefixDeclASTNode(node); return; }
    if (node_type_matches(node,"ProgramASTNode")) { exec_ProgramASTNode(node); return; }
    if (node_type_matches(node,"RebaseDeclASTNode")) { exec_RebaseDeclASTNode(node); return; }
    if (node_type_matches(node,"RecordTypeBodyASTNode")) { exec_RecordTypeBodyASTNode(node); return; }
    if (node_type_matches(node,"ReturnASTNode")) { exec_ReturnASTNode(node); return; }
    if (node_type_matches(node,"RulesDeclASTNode")) { exec_RulesDeclASTNode(node); return; }
    if (node_type_matches(node,"SequenceItemASTNode")) { exec_SequenceItemASTNode(node); return; }
    if (node_type_matches(node,"ShowDeclASTNode")) { exec_ShowDeclASTNode(node); return; }
    if (node_type_matches(node,"StmtItemASTNode")) { exec_StmtItemASTNode(node); return; }
    if (node_type_matches(node,"TupleUnpackASTNode")) { exec_TupleUnpackASTNode(node); return; }
    if (node_type_matches(node,"TypeDeclASTNode")) { exec_TypeDeclASTNode(node); return; }
    if (node_type_matches(node,"UsesDeclarationASTNode")) { exec_UsesDeclarationASTNode(node); return; }
    if (node_type_matches(node,"UsingDeclASTNode")) { exec_UsingDeclASTNode(node); return; }
    if (node_type_matches(node,"VarValueDeclASTNode")) { exec_VarValueDeclASTNode(node); return; }
    if (node_type_matches(node,"WhileASTNode")) { exec_WhileASTNode(node); return; }
    if (node_type_matches(node,"WithASTNode")) { exec_WithASTNode(node); return; }
  }

  void exec_ArrayConstructorASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_array_construct(C_, node, "ARGS");
  }

  void exec_ArrayLiteralASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_list_construct(C_, node, "ELEMENTS");
  }

  void exec_ArrayTypeASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_noop(C_, node);
  }

  void exec_AssignmentASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_assign(C_, node, "TARGET", "VALUE", "",
        {{"assoc", "buchar_assoc_clone"}, {"assoc_assign", "buchar_assoc_assign"}, {"dynarray", "buchar_dynarray_clone"}, {"dynarray_assign", "buchar_dynarray_assign"}, {"dynarray_dimension_or", "buchar_dynarray_dimension_or"}, {"dynarray_flat_addr", "buchar_dynarray_flat_addr"}, {"dynarray_len", "buchar_dynarray_len"}, {"dynarray_length_error", "buchar_collection_convert_length_error"}, {"dynarray_mark_assoc", "buchar_dynarray_mark_assoc"}, {"dynarray_mark_dynarray", "buchar_dynarray_mark_dynarray"}, {"dynarray_mark_list", "buchar_dynarray_mark_list"}, {"dynarray_mark_set", "buchar_dynarray_mark_set"}, {"dynarray_mark_string", "buchar_dynarray_mark_string"}, {"dynarray_mark_witness", "buchar_dynarray_mark_witness"}, {"dynarray_new_shaped", "buchar_dynarray_new_shaped"}, {"list", "buchar_list_clone"}, {"list_assign", "buchar_list_assign"}, {"set", "buchar_set_clone"}, {"set_assign", "buchar_set_assign"}, {"sparsearray", "buchar_sparsearray_clone"}, {"sparsearray_assign", "buchar_sparsearray_assign"}, {"sparsematrix", "buchar_sparsematrix_clone"}, {"sparsematrix_assign", "buchar_sparsematrix_assign"}, {"variant_copyin", "buchar_variant_copyin"}, {"variant_destroy", "buchar_variant_destroy"}, {"variant_retain", "buchar_variant_retain"}});
  }

  void exec_AssocConstructorASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_assoc_construct(C_, node, "ARGS");
  }

  void exec_AssocTypeASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_noop(C_, node);
  }

  void exec_AugAssignASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_aug_assign(C_, node, "op", "TARGET", "VALUE", "",
        {{"assoc", "buchar_assoc_clone"}, {"assoc_assign", "buchar_assoc_assign"}, {"dynarray", "buchar_dynarray_clone"}, {"dynarray_assign", "buchar_dynarray_assign"}, {"dynarray_dimension_or", "buchar_dynarray_dimension_or"}, {"dynarray_flat_addr", "buchar_dynarray_flat_addr"}, {"dynarray_len", "buchar_dynarray_len"}, {"dynarray_length_error", "buchar_collection_convert_length_error"}, {"dynarray_mark_assoc", "buchar_dynarray_mark_assoc"}, {"dynarray_mark_dynarray", "buchar_dynarray_mark_dynarray"}, {"dynarray_mark_list", "buchar_dynarray_mark_list"}, {"dynarray_mark_set", "buchar_dynarray_mark_set"}, {"dynarray_mark_string", "buchar_dynarray_mark_string"}, {"dynarray_mark_witness", "buchar_dynarray_mark_witness"}, {"dynarray_new_shaped", "buchar_dynarray_new_shaped"}, {"list", "buchar_list_clone"}, {"list_assign", "buchar_list_assign"}, {"set", "buchar_set_clone"}, {"set_assign", "buchar_set_assign"}, {"sparsearray", "buchar_sparsearray_clone"}, {"sparsearray_assign", "buchar_sparsearray_assign"}, {"sparsematrix", "buchar_sparsematrix_clone"}, {"sparsematrix_assign", "buchar_sparsematrix_assign"}, {"variant_copyin", "buchar_variant_copyin"}, {"variant_destroy", "buchar_variant_destroy"}, {"variant_retain", "buchar_variant_retain"}});
  }

  void exec_BasedimDeclASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_noop(C_, node);
  }

  void exec_BinaryOpASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_binary_op(C_, node, "op", "LHS", "RHS", "buchar_string_concat", "buchar_string_eq");
  }

  void exec_BoolLiteralASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::lower::ops::impl_emit_const_i1(C_, node, "text", false);
  }

  void exec_CallASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_call(C_, node, "CALLEE", "ARGS",
        {{"Abs", "buchar_abs_i64"}, {"AbsReal", "bucle_math_abs_f64"}, {"Acos", "bucle_math_acos"}, {"ArcDelete", "buchar_string_ref_delete"}, {"ArcInsert", "buchar_string_ref_insert"}, {"ArcReserve", "buchar_string_reserve"}, {"ArgumentCount", "bucle_args_count"}, {"ArgumentString", "bucle_args_get"}, {"Asin", "bucle_math_asin"}, {"Atan", "bucle_math_atan"}, {"Atan2", "bucle_math_atan2"}, {"CastFloat", "buchar_cast_to_f64"}, {"CastInt", "buchar_cast_to_i64"}, {"CastStrBool", "buchar_cast_bool_to_str"}, {"CastStrF64", "buchar_cast_f64_to_str"}, {"CastStrI64", "buchar_cast_i64_to_str"}, {"Ceil", "bucle_math_ceil"}, {"Cos", "bucle_math_cos"}, {"CycleCount", "bucle_time_cycles"}, {"Exp", "bucle_math_exp"}, {"Expm1", "bucle_math_expm1"}, {"Floor", "bucle_math_floor"}, {"FlushOutput", "bucle_stdout_flush"}, {"Input", "buchar_input"}, {"Length", "buchar_string_length"}, {"Ln", "bucle_math_log"}, {"Log10", "bucle_math_log10"}, {"Log1p", "bucle_math_log1p"}, {"Log2", "bucle_math_log2"}, {"Max", "bucle_math_fmax"}, {"MaxInt", "buchar_max_i64"}, {"Min", "bucle_math_fmin"}, {"MinInt", "buchar_min_i64"}, {"MonotonicSeconds", "bucle_time_monotonic_seconds"}, {"Print", "buchar_print_i64"}, {"PrintBigIntNoEol", "buchar_bigint_print_noeol"}, {"PrintBool", "buchar_print_bool"}, {"PrintBoolNoEol", "buchar_print_bool_noeol"}, {"PrintCharNoEol", "write_char_i64"}, {"PrintComplexNoEol", "buchar_print_complex_noeol"}, {"PrintF64", "buchar_print_f64"}, {"PrintF64NoEol", "buchar_print_f64_noeol"}, {"PrintNewline", "write_newline"}, {"PrintNoEol", "buchar_print_i64_noeol"}, {"PrintQuantity", "buchar_print_quantity"}, {"PrintQuantityNoEol", "buchar_print_quantity_noeol"}, {"PrintSep", "buchar_print_sep"}, {"PrintString", "buchar_print_string"}, {"PrintStringNoEol", "buchar_print_string_noeol"}, {"PrintTaggedUnionNoEol", "buchar_variant_print_noeol"}, {"ProcessCapture", "bucle_proc_capture"}, {"ProcessRun", "bucle_proc_run"}, {"Round", "buchar_round_to_i64"}, {"Sin", "bucle_math_sin"}, {"Sqrt", "bucle_math_sqrt"}, {"Tan", "bucle_math_tan"}, {"Trunc", "buchar_trunc_to_i64"}, {"UnixMilliseconds", "bucle_time_unix_ms"}},
        {"bucle_math_sin", "bucle_math_cos", "bucle_math_tan", "bucle_math_asin", "bucle_math_acos", "bucle_math_atan", "bucle_math_atan2", "bucle_math_exp", "bucle_math_log", "bucle_math_log2", "bucle_math_log10", "bucle_math_expm1", "bucle_math_log1p", "bucle_math_sqrt", "bucle_math_abs_f64", "buchar_min_i64", "buchar_max_i64", "bucle_math_fmin", "bucle_math_fmax", "bucle_math_floor", "bucle_math_ceil"});
  }

  void exec_CharLiteralASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::lower::ops::impl_emit_const_char(C_, node, "text", "protect");
  }

  void exec_ConversionRuleASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_noop(C_, node);
  }

  void exec_DefFunctionDeclASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_def_fn(C_, node, "NAME", "PARAMS", "RETURN_TYPE", "BODY");
  }

  void exec_DimDeclASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_noop(C_, node);
  }

  void exec_DynArrayConstructorASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_dynarray_construct(C_, node, "ARGS");
  }

  void exec_EnumTypeASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_noop(C_, node);
  }

  void exec_EnumValueASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_noop(C_, node);
  }

  void exec_ExpressionDeclASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_noop(C_, node);
  }

  void exec_FieldDeclASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_noop(C_, node);
  }

  void exec_ForASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_for_in(C_, node, "NAME", "RANGE", "BODY");
  }

  void exec_GroupedValueDeclASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_grouped_value_decl(C_, node, "NAMES", "TYPE", "VALUES");
  }

  void exec_IdentifierASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_identifier(C_, node, "role", "assignment_target",
        {});
  }

  void exec_IfASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::lower::ops::impl_lower_if(C_, node, "COND", "THEN_BODY", "ELSE_BODY");
  }

  void exec_LetValueDeclASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_value_decl(C_, node, "NAME", "TYPE", "VALUE");
  }

  void exec_ListConstructorASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_list_construct(C_, node, "ARGS");
  }

  void exec_ListTypeASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_noop(C_, node);
  }

  void exec_LoopControlASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::lower::ops::impl_lower_loop_ctrl(C_, node, "type");
  }

  void exec_MatchASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_match(C_, node, "VALUE", "ITEMS", "SELECTORS", "BODY", "OTHERWISE");
  }

  void exec_MemberExprASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_member_expr(C_, node, "OBJECT", "member_name",
        {{"AbsReal", "bucle_math_abs_f64"}, {"Acos", "bucle_math_acos"}, {"Asin", "bucle_math_asin"}, {"Atan", "bucle_math_atan"}, {"Atan2", "bucle_math_atan2"}, {"Ceil", "bucle_math_ceil"}, {"Cos", "bucle_math_cos"}, {"Exp", "bucle_math_exp"}, {"Expm1", "bucle_math_expm1"}, {"Floor", "bucle_math_floor"}, {"Ln", "bucle_math_log"}, {"Log10", "bucle_math_log10"}, {"Log1p", "bucle_math_log1p"}, {"Log2", "bucle_math_log2"}, {"Max", "bucle_math_fmax"}, {"Min", "bucle_math_fmin"}, {"Sin", "bucle_math_sin"}, {"Sqrt", "bucle_math_sqrt"}, {"Tan", "bucle_math_tan"}},
        {"bucle_math_sin", "bucle_math_cos", "bucle_math_tan", "bucle_math_asin", "bucle_math_acos", "bucle_math_atan", "bucle_math_atan2", "bucle_math_exp", "bucle_math_log", "bucle_math_log2", "bucle_math_log10", "bucle_math_expm1", "bucle_math_log1p", "bucle_math_sqrt", "bucle_math_abs_f64", "bucle_math_fmin", "bucle_math_fmax", "bucle_math_floor", "bucle_math_ceil"});
  }

  void exec_NumberLiteralASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::lower::ops::impl_emit_number_const(C_, node, "value");
  }

  void exec_PrefixDeclASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_noop(C_, node);
  }

  void exec_ProgramASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_program(C_, node, "DECLS", {});
  }

  void exec_QuantityArrayTypeASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_noop(C_, node);
  }

  void exec_RebaseDeclASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_rebase(C_, node, "BODY");
  }

  void exec_RecordTypeBodyASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_noop(C_, node);
  }

  void exec_RefExprASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_ref_expr(C_, node, "OPERAND");
  }

  void exec_ReturnASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_return(C_, node, "VALUE");
  }

  void exec_RulesDeclASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_noop(C_, node);
  }

  void exec_SequenceItemASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_seq_item_decl(C_, node, "ITEM", "NEXT");
  }

  void exec_SetConstructorASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_set_construct(C_, node, "ARGS");
  }

  void exec_SetTypeASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_noop(C_, node);
  }

  void exec_ShowDeclASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_show(C_, node, "BODY");
  }

  void exec_SparseMatrixConstructorASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_sparsematrix_construct(C_, node, "ARGS");
  }

  void exec_StaticArrayTypeASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_noop(C_, node);
  }

  void exec_StmtItemASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_stmt_sequence(C_, node, "STMT", "NEXT");
  }

  void exec_StringLiteralASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::lower::ops::impl_emit_const_cstr(C_, node, "text", "", "buchar_string_from_literal", true);
  }

  void exec_StringSliceASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_string_slice(C_, node, "SPECS", "SOURCE");
  }

  void exec_SubscriptASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_subscript(C_, node, "OBJECT", "INDICES");
  }

  void exec_TupleLiteralASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_tuple_literal(C_, node, "ELEMENTS");
  }

  void exec_TupleTypeASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_noop(C_, node);
  }

  void exec_TupleUnpackASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_tuple_unpack(C_, node, "TARGETS", "VALUE");
  }

  void exec_TypeDeclASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_noop(C_, node);
  }

  void exec_UnaryOpASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_unary_op(C_, node, "op", "OPERAND");
  }

  void exec_UsesDeclarationASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_noop(C_, node);
  }

  void exec_UsingDeclASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_using(C_, node, "BODY");
  }

  void exec_VarValueDeclASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_value_decl(C_, node, "NAME", "TYPE", "VALUE");
  }

  void exec_VariantAsASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::lower::ops::impl_lower_tagged_union_as(C_, node, "VALUE", "buchar_variant_type_error");
  }

  void exec_VariantIsASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::lower::ops::impl_lower_tagged_union_is(C_, node, "VALUE");
  }

  void exec_ViewConstructorASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_view_construct(C_, node, "ARGS");
  }

  void exec_ViewTypeASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_noop(C_, node);
  }

  void exec_WhileASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_while(C_, node, "COND", "BODY");
  }

  void exec_WithASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::buchar::lowering::ops::impl_buchar_lower_with(C_, node, "BINDINGS", "BODY");
  }

private:
  ::bucle::langs::buchar::lowering::Context& C_;
  // BUCHAR/1-11 R1: expression-tree nesting depth; 0 marks an expression root.
  unsigned exprDepth_ = 0;
};

} // namespace

void generated_lower_entry(
    const ::bucle::ast::BaseASTNode& root,
    ::bucle::bir::Module& mod,
    const ::bucle::sem::Context* sem) {
  ::bucle::langs::buchar::lowering::Context C(mod, sem);
  GeneratedLowerer lowerer(C);
  lowerer.lowerStatement(&root);
}

std::string generated_lower_entry_checked(
    const ::bucle::ast::BaseASTNode& root,
    ::bucle::bir::Module& mod,
    const ::bucle::sem::Context* sem,
    const std::string& sourcePath) {
  ::bucle::langs::buchar::lowering::Context C(mod, sem);
  C.sourcePath = sourcePath;
  GeneratedLowerer lowerer(C);
  lowerer.lowerStatement(&root);
  return C.lowerError;
}

} // namespace bucle::langs::buchar::lowering
