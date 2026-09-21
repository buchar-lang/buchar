// =============================================
// File: languages\pascalli\lowering\include\bucle\langs\pascalli\lowering\default_visitor.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation
    
#ifndef BUCLE_LANGUAGES_PASCALLI_DEFAULT_VISITOR_HPP
#define BUCLE_LANGUAGES_PASCALLI_DEFAULT_VISITOR_HPP

#include <bucle/langs/pascalli/lowering/visitor_api.hpp>

namespace bucle::langs::pascalli::lowering {

class DefaultPascalliVisitor : public IPascalliVisitor {
public:
  // Values
  void visit(const ::bucle::langs::pascalli::ast::NumberASTNode&) override {}
  void visit(const ::bucle::langs::pascalli::ast::StringASTNode&) override {}
  void visit(const ::bucle::langs::pascalli::ast::BooleanASTNode&) override {}
  void visit(const ::bucle::langs::pascalli::ast::IdentifierASTNode&) override {}

  // Expr
  void visit(const ::bucle::langs::pascalli::ast::UnaryOperatorASTNode&) override {}
  void visit(const ::bucle::langs::pascalli::ast::BinaryOperatorASTNode&) override {}

  // Stmt
  void visit(const ::bucle::langs::pascalli::ast::AssignmentStatementASTNode&) override {}
  void visit(const ::bucle::langs::pascalli::ast::ProcedureCallStatementASTNode&) override {}
  void visit(const ::bucle::langs::pascalli::ast::CompoundStatementASTNode&) override {}
  void visit(const ::bucle::langs::pascalli::ast::GotoStatementASTNode&) override {}
  void visit(const ::bucle::langs::pascalli::ast::IfStatementASTNode&) override {}
  void visit(const ::bucle::langs::pascalli::ast::WhileStatementASTNode&) override {}
  void visit(const ::bucle::langs::pascalli::ast::RepeatStatementASTNode&) override {}
  void visit(const ::bucle::langs::pascalli::ast::LoopControlStatementASTNode&) override {}
  void visit(const ::bucle::langs::pascalli::ast::ForStatementASTNode&) override {}

  // Calls / decls
  void visit(const ::bucle::langs::pascalli::ast::FunctionCallASTNode&) override {}
  void visit(const ::bucle::langs::pascalli::ast::ProcedureDeclarationASTNode&) override {}
  void visit(const ::bucle::langs::pascalli::ast::FunctionDeclarationASTNode&) override {}

  // Decls (const/vars/params/types)
  void visit(const ::bucle::langs::pascalli::ast::ConstDeclarationItemASTNode&) override {}
  void visit(const ::bucle::langs::pascalli::ast::ConstDeclarationBlockASTNode&) override {}
  void visit(const ::bucle::langs::pascalli::ast::VarDeclarationItemASTNode&) override {}
  void visit(const ::bucle::langs::pascalli::ast::VarDeclarationBlockASTNode&) override {}
  void visit(const ::bucle::langs::pascalli::ast::ParamDeclarationItemASTNode&) override {}
  void visit(const ::bucle::langs::pascalli::ast::ParamDeclarationBlockASTNode&) override {}
  void visit(const ::bucle::langs::pascalli::ast::TypeSpecificationItemASTNode&) override {}

  // Labels
  void visit(const ::bucle::langs::pascalli::ast::LabelDeclarationBlockASTNode&) override {}
  void visit(const ::bucle::langs::pascalli::ast::LabelEntryPointASTNode&) override {}

  // Structure
  void visit(const ::bucle::langs::pascalli::ast::ProgramDeclarationASTNode&) override {}
  void visit(const ::bucle::langs::pascalli::ast::CaseStatementItemASTNode&) override {}
  void visit(const ::bucle::langs::pascalli::ast::CaseStatementASTNode&) override {}
  void visit(const ::bucle::langs::pascalli::ast::SequenceItemASTNode&) override {}
};

} // namespace

#endif // BUCLE_LANGUAGES_PASCALLI_DEFAULT_VISITOR_HPP