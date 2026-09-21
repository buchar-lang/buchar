// =============================================
// File: languages\pascalli\lowering\include\bucle\langs\pascalli\lowering\bir_lowerer.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef BUCLE_LANGUAGES_PASCALLI_BIR_LOWERER_HPP
#define BUCLE_LANGUAGES_PASCALLI_BIR_LOWERER_HPP

#include <bucle/langs/pascalli/ast/pascalli_arithmetic.hpp>
#include <bucle/langs/pascalli/ast/pascalli_conditionals.hpp>
#include <bucle/langs/pascalli/ast/pascalli_constants.hpp>
#include <bucle/langs/pascalli/ast/pascalli_declarations.hpp>
#include <bucle/langs/pascalli/ast/pascalli_labels.hpp>
#include <bucle/langs/pascalli/ast/pascalli_loops.hpp>
#include <bucle/langs/pascalli/ast/pascalli_parameters.hpp>
#include <bucle/langs/pascalli/ast/pascalli_procedures.hpp>
#include <bucle/langs/pascalli/ast/pascalli_statements.hpp>
#include <bucle/langs/pascalli/ast/pascalli_types.hpp>
#include <bucle/langs/pascalli/ast/pascalli_values.hpp>
#include <bucle/langs/pascalli/ast/pascalli_variables.hpp>

#include <bucle/langs/pascalli/lowering/default_visitor.hpp>
#include <bucle/langs/pascalli/lowering/context.hpp>

namespace bucle::langs::pascalli::lowering {

class BirLowererVisitor final : public DefaultPascalliVisitor {
public:
  explicit BirLowererVisitor(Context& c) : C(c) {}

  // Arithmetic
  virtual void visit(const ::bucle::langs::pascalli::ast::UnaryOperatorASTNode& n) override;
  virtual void visit(const ::bucle::langs::pascalli::ast::BinaryOperatorASTNode& n) override;

  // Conditionals
  virtual void visit(const ::bucle::langs::pascalli::ast::IfStatementASTNode& n) override;
  virtual void visit(const ::bucle::langs::pascalli::ast::CaseStatementASTNode& n) override;
  // CaseStatementItemASTNode is handled internally by CaseStatementASTNode::visit

  // Constants
  // virtual void visit(const ::bucle::langs::pascalli::ast::ConstDeclarationItemASTNode& n) override;
  // virtual void visit(const ::bucle::langs::pascalli::ast::ConstDeclarationBlockASTNode& n) override;

  // Declarations
  virtual void visit(const ::bucle::langs::pascalli::ast::ProgramDeclarationASTNode& n) override;
  virtual void visit(const ::bucle::langs::pascalli::ast::SequenceItemASTNode& n) override;

  // Labels
  // LabelDeclarationBlockASTNode is a no-op; blocks are created lazily on first goto/label use
  virtual void visit(const ::bucle::langs::pascalli::ast::LabelEntryPointASTNode& n) override;
  virtual void visit(const ::bucle::langs::pascalli::ast::GotoStatementASTNode& n) override;

  // Loops
  virtual void visit(const ::bucle::langs::pascalli::ast::WhileStatementASTNode& n) override;
  virtual void visit(const ::bucle::langs::pascalli::ast::RepeatStatementASTNode& n) override;
  virtual void visit(const ::bucle::langs::pascalli::ast::LoopControlStatementASTNode& n) override;
  virtual void visit(const ::bucle::langs::pascalli::ast::ForStatementASTNode& n) override;

  // Parameters — handled inside lowerSubroutineBody; no visitor needed
  // virtual void visit(const ::bucle::langs::pascalli::ast::ParamDeclarationItemASTNode& n) override;
  // virtual void visit(const ::bucle::langs::pascalli::ast::ParamDeclarationBlockASTNode& n) override;

  // Procedures
  virtual void visit(const ::bucle::langs::pascalli::ast::ProcedureDeclarationASTNode& n) override;
  virtual void visit(const ::bucle::langs::pascalli::ast::FunctionDeclarationASTNode& n) override;
  virtual void visit(const ::bucle::langs::pascalli::ast::ProcedureCallStatementASTNode& n) override;
  virtual void visit(const ::bucle::langs::pascalli::ast::FunctionCallASTNode& n) override;

  // Statements
  virtual void visit(const ::bucle::langs::pascalli::ast::AssignmentStatementASTNode& n) override;
  virtual void visit(const ::bucle::langs::pascalli::ast::CompoundStatementASTNode& n) override;
  // virtual void visit(const ::bucle::langs::pascalli::ast::GotoStatementASTNode& n) override;

  // Types
  // virtual void visit(const ::bucle::langs::pascalli::ast::TypeSpecificationItemASTNode& n) override;

  // Values
  virtual void visit(const ::bucle::langs::pascalli::ast::NumberASTNode& n) override;
  virtual void visit(const ::bucle::langs::pascalli::ast::StringASTNode& n) override;
  virtual void visit(const ::bucle::langs::pascalli::ast::BooleanASTNode& n) override;
  virtual void visit(const ::bucle::langs::pascalli::ast::IdentifierASTNode& n) override;

  // Variables
  virtual void visit(const ::bucle::langs::pascalli::ast::VarDeclarationItemASTNode& n) override;
  virtual void visit(const ::bucle::langs::pascalli::ast::VarDeclarationBlockASTNode& n) override;

private:
  Context& C;
  ::bucle::bir::Function* ensureMain();

  // Statement-level driver: null/terminator guard then accept(*this).
  void lowerStatement(const ::bucle::ast::BaseASTNode* stmt);

  // Expression subtree driver: collectPostOrder then accept(*this) on each node.
  void lowerExprTree(const ::bucle::ast::BaseASTNode* expr);

  // Lower a procedure/function body: save/restore context, allocate param slots,
  // lower the implementation sequence, emit the return terminator.
  void lowerSubroutineBody(const ::bucle::ast::BaseASTNode* impl,
                           ::bucle::bir::Function& fn,
                           const ::bucle::ast::BaseASTNode* paramsNode,
                           const ::bucle::sem::Type* retType);

  // Get or lazily create the basic block for a named label in the current function.
  ::bucle::bir::BasicBlock& getOrCreateLabelBlock(const std::string& name);
};

} // namespace bucle::langs::pascalli::lowering

#endif // BUCLE_LANGUAGES_PASCALLI_BIR_LOWERER_HPP
