// =============================================
// File: languages\bubas\lowering\src\lowering_engine.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUBAS's Ultrasimple BUCLE Applied Syntax

#include <bucle/langs/bubas/lowering/lowering_engine.hpp>
#include <bucle/compiler/lowering/ops/lower_ops.hpp>
#include <bucle/langs/bubas/lowering/context.hpp>
#include <bucle/langs/bubas/lowering/bubas_lower_ops.hpp>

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

namespace bucle::langs::bubas::lowering {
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
  explicit GeneratedLowerer(::bucle::langs::bubas::lowering::Context& C) : C_(C) {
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
    if (node_type_matches(node,"ArrayAccessASTNode")) { exec_ArrayAccessASTNode(node); return; }
    if (node_type_matches(node,"BinaryOperatorASTNode")) { exec_BinaryOperatorASTNode(node); return; }
    if (node_type_matches(node,"CommandCountASTNode")) { exec_CommandCountASTNode(node); return; }
    if (node_type_matches(node,"FunctionCallASTNode")) { exec_FunctionCallASTNode(node); return; }
    if (node_type_matches(node,"IdentifierASTNode")) { exec_IdentifierASTNode(node); return; }
    if (node_type_matches(node,"MillisecondsASTNode")) { exec_MillisecondsASTNode(node); return; }
    if (node_type_matches(node,"NumberASTNode")) { exec_NumberASTNode(node); return; }
    if (node_type_matches(node,"NumericUnaryFunctionASTNode")) { exec_NumericUnaryFunctionASTNode(node); return; }
    if (node_type_matches(node,"RandomNumberASTNode")) { exec_RandomNumberASTNode(node); return; }
    if (node_type_matches(node,"ShellCallASTNode")) { exec_ShellCallASTNode(node); return; }
    if (node_type_matches(node,"StringASTNode")) { exec_StringASTNode(node); return; }
    if (node_type_matches(node,"StringArgNumericFunctionASTNode")) { exec_StringArgNumericFunctionASTNode(node); return; }
    if (node_type_matches(node,"StringUnaryFunctionASTNode")) { exec_StringUnaryFunctionASTNode(node); return; }
    if (node_type_matches(node,"TicksASTNode")) { exec_TicksASTNode(node); return; }
    if (node_type_matches(node,"TimerASTNode")) { exec_TimerASTNode(node); return; }
    if (node_type_matches(node,"UnaryOperatorASTNode")) { exec_UnaryOperatorASTNode(node); return; }
  }

  void dispatchStmt(const ::bucle::ast::BaseASTNode& node) {
    if (node_type_matches(node,"AssignmentASTNode")) { exec_AssignmentASTNode(node); return; }
    if (node_type_matches(node,"DimStatementASTNode")) { exec_DimStatementASTNode(node); return; }
    if (node_type_matches(node,"ForStatementASTNode")) { exec_ForStatementASTNode(node); return; }
    if (node_type_matches(node,"FunctionDeclarationASTNode")) { exec_FunctionDeclarationASTNode(node); return; }
    if (node_type_matches(node,"GosubStatementASTNode")) { exec_GosubStatementASTNode(node); return; }
    if (node_type_matches(node,"GotoStatementASTNode")) { exec_GotoStatementASTNode(node); return; }
    if (node_type_matches(node,"IfStatementASTNode")) { exec_IfStatementASTNode(node); return; }
    if (node_type_matches(node,"InputStatementASTNode")) { exec_InputStatementASTNode(node); return; }
    if (node_type_matches(node,"NextStatementASTNode")) { exec_NextStatementASTNode(node); return; }
    if (node_type_matches(node,"PrintStatementASTNode")) { exec_PrintStatementASTNode(node); return; }
    if (node_type_matches(node,"ProgramBlockASTNode")) { exec_ProgramBlockASTNode(node); return; }
    if (node_type_matches(node,"ProgramLineASTNode")) { exec_ProgramLineASTNode(node); return; }
    if (node_type_matches(node,"ReturnStatementASTNode")) { exec_ReturnStatementASTNode(node); return; }
    if (node_type_matches(node,"StopStatementASTNode")) { exec_StopStatementASTNode(node); return; }
  }

  void exec_ArrayAccessASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::bubas::lowering::ops::impl_lower_bubas_array_access(C_, node, "ARRAY_VAR", "INDEX", "role");
  }

  void exec_AssignmentASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::bubas::lowering::ops::impl_lower_bubas_assign(C_, node, "TARGET", "VALUE");
  }

  void exec_BinaryOperatorASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::bubas::lowering::ops::impl_lower_bubas_binary_op(C_, node, "oper", "LHS", "RHS");
  }

  void exec_CommandCountASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::bubas::lowering::ops::impl_lower_bubas_command_count(C_, node);
  }

  void exec_DimStatementASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::bubas::lowering::ops::impl_lower_bubas_dim(C_, node, "IDENT", "DIMENSIONS");
  }

  void exec_ForStatementASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::bubas::lowering::ops::impl_lower_sm_for(C_, node, "VARIABLE", "FROM", "TO", "STEP");
  }

  void exec_FunctionCallASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::bubas::lowering::ops::impl_lower_bubas_fn_call(C_, node, "CALLEE", "ARGUMENTS");
  }

  void exec_FunctionDeclarationASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::bubas::lowering::ops::impl_lower_bubas_def_fn(C_, node, "NAME", "PARAMETERS", "BODY");
  }

  void exec_GosubStatementASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::bubas::lowering::ops::impl_lower_sm_gosub(C_, node, "TARGET");
  }

  void exec_GotoStatementASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::bubas::lowering::ops::impl_lower_sm_goto(C_, node, "TARGET");
  }

  void exec_IdentifierASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::bubas::lowering::ops::impl_lower_bubas_identifier(C_, node, "identifier", "role");
  }

  void exec_IfStatementASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::bubas::lowering::ops::impl_lower_basic_if(C_, node, "CONDITION", "THEN_BRANCH");
  }

  void exec_InputStatementASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::bubas::lowering::ops::impl_lower_bubas_input(C_, node, "TARGET");
  }

  void exec_MillisecondsASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::bubas::lowering::ops::impl_lower_bubas_msec(C_, node);
  }

  void exec_NextStatementASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::bubas::lowering::ops::impl_lower_sm_next(C_, node, "VARIABLE");
  }

  void exec_NumberASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::bubas::lowering::ops::impl_emit_f64_const(C_, node, "value");
  }

  void exec_NumericUnaryFunctionASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::bubas::lowering::ops::impl_lower_bubas_numeric_unary_fn(C_, node, "name", "ARG");
  }

  void exec_PrintStatementASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::bubas::lowering::ops::impl_lower_basic_print(C_, node, "SEQUENCE", "bubas_print_number", "bubas_print_string", "bubas_print_newline", "bubas_print_tab");
  }

  void exec_ProgramBlockASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::bubas::lowering::ops::impl_lower_sm_program(C_, node, "LINES");
  }

  void exec_ProgramLineASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::lower::ops::impl_lower_sequence_stmts(C_, node, "STATEMENTS");
  }

  void exec_RandomNumberASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::bubas::lowering::ops::impl_lower_bubas_rnd(C_, node);
  }

  void exec_ReturnStatementASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::bubas::lowering::ops::impl_lower_sm_return(C_, node);
  }

  void exec_ShellCallASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::bubas::lowering::ops::impl_lower_bubas_shell(C_, node, "ARGUMENTS");
  }

  void exec_StopStatementASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::bubas::lowering::ops::impl_lower_basic_stop(C_, node);
  }

  void exec_StringASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::bubas::lowering::ops::impl_lower_bubas_string_literal(C_, node, "text");
  }

  void exec_StringArgNumericFunctionASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::bubas::lowering::ops::impl_lower_bubas_string_arg_numeric_fn(C_, node, "name", "ARG");
  }

  void exec_StringUnaryFunctionASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::bubas::lowering::ops::impl_lower_bubas_string_unary_fn(C_, node, "name", "ARG");
  }

  void exec_TicksASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::bubas::lowering::ops::impl_lower_bubas_ticks(C_, node);
  }

  void exec_TimerASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::bubas::lowering::ops::impl_lower_bubas_timer(C_, node);
  }

  void exec_UnaryOperatorASTNode(const ::bucle::ast::BaseASTNode& node) {
    ::bucle::langs::bubas::lowering::ops::impl_emit_f64_unary(C_, node, "oper", "OPERAND");
  }

private:
  ::bucle::langs::bubas::lowering::Context& C_;
  // BUCHAR/1-11 R1: expression-tree nesting depth; 0 marks an expression root.
  unsigned exprDepth_ = 0;
};

} // namespace

void generated_lower_entry(
    const ::bucle::ast::BaseASTNode& root,
    ::bucle::bir::Module& mod,
    const ::bucle::sem::Context* sem) {
  ::bucle::langs::bubas::lowering::Context C(mod, sem);
  GeneratedLowerer lowerer(C);
  lowerer.lowerStatement(&root);
}

std::string generated_lower_entry_checked(
    const ::bucle::ast::BaseASTNode& root,
    ::bucle::bir::Module& mod,
    const ::bucle::sem::Context* sem,
    const std::string& sourcePath) {
  ::bucle::langs::bubas::lowering::Context C(mod, sem);
  C.sourcePath = sourcePath;
  GeneratedLowerer lowerer(C);
  lowerer.lowerStatement(&root);
  return C.lowerError;
}

} // namespace bucle::langs::bubas::lowering
