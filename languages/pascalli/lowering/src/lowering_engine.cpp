// =============================================
// File: languages\pascalli\lowering\src\lowering_engine.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/lowering/lowering_engine.hpp>
#include <bucle/compiler/lowering/ops/lower_ops.hpp>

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
  explicit GeneratedLowerer(::bucle::lower::LoweringContext& C) : C_(C) {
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
    auto nodes=collect_post_order(*root);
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
    if (node_type_matches(node,"AddressOfASTNode")) { exec_AddressOfASTNode(node); return; }
    if (node_type_matches(node,"UnaryOperatorASTNode")) { exec_UnaryOperatorASTNode(node); return; }
    if (node_type_matches(node,"NumberASTNode")) { exec_NumberASTNode(node); return; }
    if (node_type_matches(node,"ArrayAccessASTNode")) { exec_ArrayAccessASTNode(node); return; }
    if (node_type_matches(node,"FunctionCallASTNode")) { exec_FunctionCallASTNode(node); return; }
    if (node_type_matches(node,"BinaryOperatorASTNode")) { exec_BinaryOperatorASTNode(node); return; }
    if (node_type_matches(node,"DereferenceASTNode")) { exec_DereferenceASTNode(node); return; }
    if (node_type_matches(node,"BooleanASTNode")) { exec_BooleanASTNode(node); return; }
    if (node_type_matches(node,"FieldAccessASTNode")) { exec_FieldAccessASTNode(node); return; }
    if (node_type_matches(node,"IdentifierASTNode")) { exec_IdentifierASTNode(node); return; }
    if (node_type_matches(node,"NilLiteralASTNode")) { exec_NilLiteralASTNode(node); return; }
    if (node_type_matches(node,"SetLiteralASTNode")) { exec_SetLiteralASTNode(node); return; }
    if (node_type_matches(node,"StringASTNode")) { exec_StringASTNode(node); return; }
  }

  void dispatchStmt(const ::bucle::ast::BaseASTNode& node) {
    if (node_type_matches(node,"ProcedureDeclarationASTNode")) { exec_ProcedureDeclarationASTNode(node); return; }
    if (node_type_matches(node,"AssignmentStatementASTNode")) { exec_AssignmentStatementASTNode(node); return; }
    if (node_type_matches(node,"WhileStatementASTNode")) { exec_WhileStatementASTNode(node); return; }
    if (node_type_matches(node,"IfStatementASTNode")) { exec_IfStatementASTNode(node); return; }
    if (node_type_matches(node,"FunctionDeclarationASTNode")) { exec_FunctionDeclarationASTNode(node); return; }
    if (node_type_matches(node,"CaseStatementASTNode")) { exec_CaseStatementASTNode(node); return; }
    if (node_type_matches(node,"CompoundStatementASTNode")) { exec_CompoundStatementASTNode(node); return; }
    if (node_type_matches(node,"DisposeStmtASTNode")) { exec_DisposeStmtASTNode(node); return; }
    if (node_type_matches(node,"ProgramDeclarationASTNode")) { exec_ProgramDeclarationASTNode(node); return; }
    if (node_type_matches(node,"ForStatementASTNode")) { exec_ForStatementASTNode(node); return; }
    if (node_type_matches(node,"GotoStatementASTNode")) { exec_GotoStatementASTNode(node); return; }
    if (node_type_matches(node,"VarDeclarationBlockASTNode")) { exec_VarDeclarationBlockASTNode(node); return; }
    if (node_type_matches(node,"LabelEntryPointASTNode")) { exec_LabelEntryPointASTNode(node); return; }
    if (node_type_matches(node,"LoopControlStatementASTNode")) { exec_LoopControlStatementASTNode(node); return; }
    if (node_type_matches(node,"NewStmtASTNode")) { exec_NewStmtASTNode(node); return; }
    if (node_type_matches(node,"ProcedureCallStatementASTNode")) { exec_ProcedureCallStatementASTNode(node); return; }
    if (node_type_matches(node,"RepeatStatementASTNode")) { exec_RepeatStatementASTNode(node); return; }
    if (node_type_matches(node,"UnitDeclarationASTNode")) { exec_UnitDeclarationASTNode(node); return; }
    if (node_type_matches(node,"VarDeclarationItemASTNode")) { exec_VarDeclarationItemASTNode(node); return; }
  }

  void exec_ProcedureDeclarationASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::lower::ops::impl_lower_routine_decl(C_, node, "Procedure", "IDENT", "PARAMETERS", "IMPLEMENTATION", "", "pascal_fixed_string_copy");
  }

  void exec_AddressOfASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::lower::ops::impl_lower_address_of(C_, node, "VARIABLE");
  }

  void exec_UnaryOperatorASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::lower::ops::impl_emit_unary_op(C_, node, "oper", "OPERAND");
  }

  void exec_NumberASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::lower::ops::impl_emit_number_const(C_, node, "value");
  }

  void exec_ArrayAccessASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::lower::ops::impl_lower_array_access(C_, node, "ARRAY_VAR", "INDEX", "role");
  }

  void exec_FunctionCallASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::lower::ops::impl_emit_call(C_, node, "CALLEE", "ARGUMENTS",
        {{"Abs", "pascal_abs_i64"}, {"AbsReal", "pascal_abs_f64"}, {"ArcCapacity", "pascal_string_ref_capacity"}, {"ArcData", "pascal_string_view_data"}, {"ArcFromLiteral", "pascal_string_from_literal"}, {"ArcLength", "pascal_string_view_length"}, {"ArcLengthAddress", "pascal_string_ref_length_address"}, {"Concat", "pascal_string_concat"}, {"Copy", "pascal_string_copy"}, {"Delete", "pascal_string_delete"}, {"FixedCopy", "pascal_fixed_string_copy"}, {"FixedData", "pascal_fixed_string_view_data"}, {"FixedDelete", "pascal_fixed_string_ref_delete"}, {"FixedFromArc", "pascal_fixed_string_from_arc"}, {"FixedInitLiteral", "pascal_fixed_string_init_literal"}, {"FixedInsert", "pascal_fixed_string_ref_insert"}, {"FixedLength", "pascal_fixed_string_view_length"}, {"FixedLengthAddress", "pascal_fixed_string_ref_length_address"}, {"FixedToArc", "pascal_fixed_string_to_arc"}, {"Insert", "pascal_string_insert"}, {"Length", "pascal_string_length"}, {"Ord", "pascal_ord_bool"}, {"Pos", "pascal_string_pos"}, {"Round", "pascal_round"}, {"Sqrt", "pascal_sqrt"}, {"Trunc", "pascal_trunc"}, {"ViewConcat", "pascal_string_view_concat"}, {"ViewCopy", "pascal_string_view_copy"}, {"ViewPos", "pascal_string_view_pos"}}, {}, false);
  }

  void exec_AssignmentStatementASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::lower::ops::impl_lower_assign(C_, node, "LHS", "RHS", "pascal_set_fill_range", "pascal_fixed_string_init_literal", "pascal_fixed_string_copy", "pascal_fixed_string_from_arc", "pascal_fixed_string_to_arc");
  }

  void exec_BinaryOperatorASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::lower::ops::impl_emit_binary_op(C_, node, "oper", "LHS", "RHS", "", "pascal_string_eq",
        {{"ArcData", "pascal_string_view_data"}, {"ArcFromLiteral", "pascal_string_from_literal"}, {"ArcLength", "pascal_string_view_length"}, {"Concat", "pascal_string_view_concat"}, {"Equal", "pascal_string_view_equal"}, {"FixedData", "pascal_fixed_string_view_data"}, {"FixedLength", "pascal_fixed_string_view_length"}}, "", "", false);
  }

  void exec_WhileStatementASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::lower::ops::impl_lower_while(C_, node, "CONDITION", "BODY");
  }

  void exec_DereferenceASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::lower::ops::impl_lower_deref(C_, node, "POINTER", "role");
  }

  void exec_IfStatementASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::lower::ops::impl_lower_if(C_, node, "CONDITION", "THEN_BRANCH", "ELSE_BRANCH");
  }

  void exec_FunctionDeclarationASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::lower::ops::impl_lower_routine_decl(C_, node, "Function", "IDENT", "PARAMETERS", "IMPLEMENTATION", "RETURNTYPE", "pascal_fixed_string_copy");
  }

  void exec_BooleanASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::lower::ops::impl_emit_const_i1(C_, node, "value", false);
  }

  void exec_CaseStatementASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::lower::ops::impl_lower_case(C_, node, "VALUE", "CASE_ITEMS", "SELECTORS", "STATEMENT", "OTHERWISE");
  }

  void exec_CompoundStatementASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::lower::ops::impl_lower_sequence_stmts(C_, node, "STATEMENTS");
  }

  void exec_DisposeStmtASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::lower::ops::impl_lower_dispose_stmt(C_, node, "POINTER_VAR");
  }

  void exec_FieldAccessASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::lower::ops::impl_lower_field_access(C_, node, "RECORD_VAR", "FIELD_NAME", "role");
  }

  void exec_ProgramDeclarationASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::lower::ops::impl_lower_program(C_, node, "DECLARATIONS", "MAIN",
        {"pascal_strings_init"});
  }

  void exec_ForStatementASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::lower::ops::impl_lower_for(C_, node, "VARIABLE", "INITIALIZATION", "CONDITION", "BODY", "STEP_VALUE");
  }

  void exec_GotoStatementASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::lower::ops::impl_emit_goto(C_, node, "LABEL");
  }

  void exec_IdentifierASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::lower::ops::impl_load_symbol_value(C_, node, "role", "variable_assignment_lhs",
        {{::bucle::sem::BuiltinKind::InputLn, "read_line"}},
        "pascal_string_from_literal");
  }

  void exec_VarDeclarationBlockASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::lower::ops::impl_lower_sequence_stmts(C_, node, "VARIABLES");
  }

  void exec_LabelEntryPointASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::lower::ops::impl_lower_label_entry(C_, node, "LABEL", "STATEMENT");
  }

  void exec_LoopControlStatementASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::lower::ops::impl_lower_loop_ctrl(C_, node, "type");
  }

  void exec_NewStmtASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::lower::ops::impl_lower_new_stmt(C_, node, "POINTER_VAR");
  }

  void exec_NilLiteralASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::lower::ops::impl_lower_nil(C_, node);
  }

  void exec_ProcedureCallStatementASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::lower::ops::impl_lower_call_stmt(C_, node, "CALLEE", "ARGUMENTS",
        {{"boolean", "write_bool"}, {"byte", "write_i64"}, {"cardinal", "write_i64"}, {"char", "write_char_i64"}, {"fixed-string", "write_fixed_cstr"}, {"integer", "write_i64"}, {"longword", "write_i64"}, {"real", "write_f64"}, {"shortint", "write_i64"}, {"string", "write_cstr"}, {"subrange", "write_i64"}, {"word", "write_i64"}},
        "write_newline",
        {{"fixed-string", "read_line"}, {"integer", "read_i64"}, {"real", "read_f64"}, {"string", "read_line"}},
        {{"ArcCapacity", "pascal_string_ref_capacity"}, {"ArcData", "pascal_string_view_data"}, {"ArcLength", "pascal_string_view_length"}, {"ArcLengthAddress", "pascal_string_ref_length_address"}, {"Delete", "pascal_string_delete"}, {"FixedCopy", "pascal_fixed_string_copy"}, {"FixedData", "pascal_fixed_string_view_data"}, {"FixedDelete", "pascal_fixed_string_ref_delete"}, {"FixedFromArc", "pascal_fixed_string_from_arc"}, {"FixedInitLiteral", "pascal_fixed_string_init_literal"}, {"FixedInsert", "pascal_fixed_string_ref_insert"}, {"FixedLength", "pascal_fixed_string_view_length"}, {"FixedLengthAddress", "pascal_fixed_string_ref_length_address"}, {"FixedToArc", "pascal_fixed_string_to_arc"}, {"Insert", "pascal_string_insert"}, {"ViewConcat", "pascal_string_view_concat"}, {"ViewCopy", "pascal_string_view_copy"}, {"ViewPos", "pascal_string_view_pos"}}, false);
  }

  void exec_RepeatStatementASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::lower::ops::impl_lower_repeat(C_, node, "BODY", "CONDITION");
  }

  void exec_SetLiteralASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::lower::ops::impl_lower_set_literal(C_, node, "ELEMENTS", "pascal_set_fill_range");
  }

  void exec_StringASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::lower::ops::impl_emit_const_cstr(C_, node, "text", "", "pascal_string_from_literal");
  }

  void exec_UnitDeclarationASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::lower::ops::impl_lower_unit(C_, node, "NAME", "IMPLEMENTATION", "INITIALIZATION", "FINALIZATION",
        {"pascal_strings_init"});
  }

  void exec_VarDeclarationItemASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::lower::ops::impl_alloca_decl_idents(C_, node, "IDENTIFIERS");
  }

private:
  ::bucle::lower::LoweringContext& C_;
  // BUCHAR/1-11 R1: expression-tree nesting depth; 0 marks an expression root.
  unsigned exprDepth_ = 0;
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

std::string generated_lower_entry_checked(
    const ::bucle::ast::BaseASTNode& root,
    ::bucle::bir::Module& mod,
    const ::bucle::sem::Context* sem,
    const std::string& sourcePath) {
  ::bucle::lower::LoweringContext C(mod, sem);
  C.sourcePath = sourcePath;
  GeneratedLowerer lowerer(C);
  lowerer.lowerStatement(&root);
  return C.lowerError;
}

} // namespace bucle::langs::pascalli::lowering
