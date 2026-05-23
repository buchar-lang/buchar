// =============================================
// File: languages\bubas\lowering\include\bucle\langs\bubas\lowering\bir_lowerer.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUBAS’s Ultrasimple BUCLE Applied Syntax

#ifndef BUCLE_LANGS_BUBAS_LOWERING_BIR_LOWERER_HPP
#define BUCLE_LANGS_BUBAS_LOWERING_BIR_LOWERER_HPP

#include <bucle/langs/bubas/lowering/default_visitor.hpp>
#include <bucle/langs/bubas/lowering/context.hpp>
#include <bucle/langs/bubas/ast/bubas_values.hpp>
#include <bucle/langs/bubas/ast/bubas_arithmetics.hpp>
#include <bucle/langs/bubas/ast/bubas_strings.hpp>
#include <bucle/langs/bubas/ast/bubas_statements.hpp>

#include <functional>
#include <string>

namespace bucle::langs::bubas::lowering {

class BirLowererVisitor final : public DefaultBubasVisitor {
public:
  explicit BirLowererVisitor(Context& c) : C(c) {}

  // ---- BIR-1 overrides ----
  void visit(const ::bucle::langs::bubas::ast::NumberASTNode&)                   override;
  void visit(const ::bucle::langs::bubas::ast::StringASTNode&)                   override;
  void visit(const ::bucle::langs::bubas::ast::IdentifierASTNode&)               override;
  void visit(const ::bucle::langs::bubas::ast::UnaryOperatorASTNode&)            override;
  void visit(const ::bucle::langs::bubas::ast::BinaryOperatorASTNode&)           override;
  void visit(const ::bucle::langs::bubas::ast::ProgramBlockASTNode&)             override;
  void visit(const ::bucle::langs::bubas::ast::ProgramLineASTNode&)              override;
  void visit(const ::bucle::langs::bubas::ast::AssignmentASTNode&)               override;
  void visit(const ::bucle::langs::bubas::ast::PrintStatementASTNode&)           override;
  void visit(const ::bucle::langs::bubas::ast::IfStatementASTNode&)              override;
  void visit(const ::bucle::langs::bubas::ast::ForStatementASTNode&)             override;
  void visit(const ::bucle::langs::bubas::ast::NextStatementASTNode&)            override;
  void visit(const ::bucle::langs::bubas::ast::GotoStatementASTNode&)            override;
  void visit(const ::bucle::langs::bubas::ast::GosubStatementASTNode&)           override;
  void visit(const ::bucle::langs::bubas::ast::ReturnStatementASTNode&)          override;
  void visit(const ::bucle::langs::bubas::ast::StopStatementASTNode&)            override;

  // ---- BUBAS-5b type marker stubs (no BIR value) ----
  void visit(const ::bucle::langs::bubas::ast::StringTypeASTNode&)               override;
  void visit(const ::bucle::langs::bubas::ast::NumericTypeASTNode&)              override;

  // ---- BIR-6: String operations ----
  void visit(const ::bucle::langs::bubas::ast::StringUnaryFunctionASTNode&)      override;
  void visit(const ::bucle::langs::bubas::ast::StringArgNumericFunctionASTNode&) override;
  void visit(const ::bucle::langs::bubas::ast::StringSliceASTNode&)              override;

  // ---- BIR-5: Arrays ----
  void visit(const ::bucle::langs::bubas::ast::DimStatementASTNode&)             override;
  void visit(const ::bucle::langs::bubas::ast::ArrayAccessASTNode&)              override;

  // ---- BIR-7: User-defined functions ----
  void visit(const ::bucle::langs::bubas::ast::FunctionDeclarationASTNode&)      override;
  void visit(const ::bucle::langs::bubas::ast::FunctionCallASTNode&)             override;

  // ---- Helpers ----
  void lowerExprTree(const ::bucle::ast::BaseASTNode* expr);
  void lowerStatement(const ::bucle::ast::BaseASTNode* stmt);
  ::bucle::bir::Function& ensureMain();
  ::bucle::bir::ValueId   ensureVarSlot   (const std::string& name);
  ::bucle::bir::ValueId   ensureStrVarSlot(const std::string& name);

  void forEachSequenceItem(
      const ::bucle::ast::BaseASTNode* chain,
      const std::function<void(const ::bucle::ast::BaseASTNode&)>& fn);

private:
  Context& C;
};

} // namespace bucle::langs::bubas::lowering
#endif // BUCLE_LANGS_BUBAS_LOWERING_BIR_LOWERER_HPP
