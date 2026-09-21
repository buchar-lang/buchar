// =============================================
// File: languages\bubas\lowering\include\bucle\langs\bubas\lowering\default_visitor.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUBAS's Ultrasimple BUCLE Applied Syntax

#ifndef BUCLE_LANGS_BUBAS_LOWERING_DEFAULT_VISITOR_HPP
#define BUCLE_LANGS_BUBAS_LOWERING_DEFAULT_VISITOR_HPP

#include <bucle/langs/bubas/lowering/visitor_api.hpp>

namespace bucle::langs::bubas::lowering {

// No-op implementations of every visit() overload in IBubasVisitor.
// BirLowererVisitor inherits from this and overrides only the nodes it lowers.
class DefaultBubasVisitor : public IBubasVisitor {
public:
    // Values
    void visit(const ::bucle::langs::bubas::ast::IdentifierASTNode&)              override {}
    void visit(const ::bucle::langs::bubas::ast::NumberASTNode&)                   override {}
    void visit(const ::bucle::langs::bubas::ast::StringASTNode&)                   override {}
    void visit(const ::bucle::langs::bubas::ast::StringTypeASTNode&)               override {}
    void visit(const ::bucle::langs::bubas::ast::NumericTypeASTNode&)              override {}
    void visit(const ::bucle::langs::bubas::ast::RandomNumberASTNode&)             override {}
    void visit(const ::bucle::langs::bubas::ast::ArrayAccessASTNode&)              override {}
    void visit(const ::bucle::langs::bubas::ast::LineNumberASTNode&)               override {}
    void visit(const ::bucle::langs::bubas::ast::SequenceItemASTNode&)             override {}
    // Arithmetic
    void visit(const ::bucle::langs::bubas::ast::UnaryOperatorASTNode&)            override {}
    void visit(const ::bucle::langs::bubas::ast::BinaryOperatorASTNode&)           override {}
    void visit(const ::bucle::langs::bubas::ast::NumericUnaryFunctionASTNode&)     override {}
    void visit(const ::bucle::langs::bubas::ast::FunctionCallASTNode&)             override {}
    void visit(const ::bucle::langs::bubas::ast::StringArgNumericFunctionASTNode&) override {}
    // Strings
    void visit(const ::bucle::langs::bubas::ast::StringUnaryFunctionASTNode&)      override {}
    void visit(const ::bucle::langs::bubas::ast::StringSliceASTNode&)              override {}
    // Statements
    void visit(const ::bucle::langs::bubas::ast::ProgramBlockASTNode&)          override {}
    void visit(const ::bucle::langs::bubas::ast::ProgramLineASTNode&)           override {}
    void visit(const ::bucle::langs::bubas::ast::AssignmentASTNode&)            override {}
    void visit(const ::bucle::langs::bubas::ast::PrintStatementASTNode&)        override {}
    void visit(const ::bucle::langs::bubas::ast::PrintExpressionItemASTNode&)   override {}
    void visit(const ::bucle::langs::bubas::ast::PrintSeparatorItemASTNode&)    override {}
    void visit(const ::bucle::langs::bubas::ast::InputStatementASTNode&)        override {}
    void visit(const ::bucle::langs::bubas::ast::IfStatementASTNode&)           override {}
    void visit(const ::bucle::langs::bubas::ast::ForStatementASTNode&)          override {}
    void visit(const ::bucle::langs::bubas::ast::NextStatementASTNode&)         override {}
    void visit(const ::bucle::langs::bubas::ast::GotoStatementASTNode&)         override {}
    void visit(const ::bucle::langs::bubas::ast::GosubStatementASTNode&)        override {}
    void visit(const ::bucle::langs::bubas::ast::ReturnStatementASTNode&)       override {}
    void visit(const ::bucle::langs::bubas::ast::FunctionDeclarationASTNode&)   override {}
    void visit(const ::bucle::langs::bubas::ast::DimStatementASTNode&)          override {}
    void visit(const ::bucle::langs::bubas::ast::StopStatementASTNode&)         override {}
};

} // namespace bucle::langs::bubas::lowering
#endif // BUCLE_LANGS_BUBAS_LOWERING_DEFAULT_VISITOR_HPP
