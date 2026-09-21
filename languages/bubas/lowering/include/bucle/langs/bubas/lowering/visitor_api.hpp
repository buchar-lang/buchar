// =============================================
// File: languages\bubas\lowering\include\bucle\langs\bubas\lowering\visitor_api.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUBAS's Ultrasimple BUCLE Applied Syntax

#ifndef BUCLE_LANGS_BUBAS_LOWERING_VISITOR_API_HPP
#define BUCLE_LANGS_BUBAS_LOWERING_VISITOR_API_HPP

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>

namespace bucle::langs::bubas::ast {

// Forward declarations for every BUBAS AST node type.

// bubas_values
class IdentifierASTNode;
class NumberASTNode;
class StringASTNode;
class StringTypeASTNode;
class NumericTypeASTNode;
class RandomNumberASTNode;
class ArrayAccessASTNode;
class LineNumberASTNode;
class SequenceItemASTNode;

// bubas_arithmetics
class UnaryOperatorASTNode;
class BinaryOperatorASTNode;
class NumericUnaryFunctionASTNode;
class FunctionCallASTNode;
class StringArgNumericFunctionASTNode;

// bubas_strings
class StringUnaryFunctionASTNode;
class StringSliceASTNode;

// bubas_statements
class ProgramBlockASTNode;
class ProgramLineASTNode;
class AssignmentASTNode;
class PrintStatementASTNode;
class PrintExpressionItemASTNode;
class PrintSeparatorItemASTNode;
class InputStatementASTNode;
class IfStatementASTNode;
class ForStatementASTNode;
class NextStatementASTNode;
class GotoStatementASTNode;
class GosubStatementASTNode;
class ReturnStatementASTNode;
class FunctionDeclarationASTNode;
class DimStatementASTNode;
class StopStatementASTNode;

} // namespace bucle::langs::bubas::ast

namespace bucle::langs::bubas::lowering {

// Pure-virtual visitor interface for all BUBAS AST node types.
// Inheriting from IAstVisitor lets BaseASTNode::accept() dispatch here.
struct IBubasVisitor : ::bucle::ast::IAstVisitor {

    // ---- Values ----
    virtual void visit(const ::bucle::langs::bubas::ast::IdentifierASTNode&)              = 0;
    virtual void visit(const ::bucle::langs::bubas::ast::NumberASTNode&)                   = 0;
    virtual void visit(const ::bucle::langs::bubas::ast::StringASTNode&)                   = 0;
    virtual void visit(const ::bucle::langs::bubas::ast::StringTypeASTNode&)               = 0;
    virtual void visit(const ::bucle::langs::bubas::ast::NumericTypeASTNode&)              = 0;
    virtual void visit(const ::bucle::langs::bubas::ast::RandomNumberASTNode&)             = 0;
    virtual void visit(const ::bucle::langs::bubas::ast::ArrayAccessASTNode&)              = 0;
    virtual void visit(const ::bucle::langs::bubas::ast::LineNumberASTNode&)               = 0;
    virtual void visit(const ::bucle::langs::bubas::ast::SequenceItemASTNode&)             = 0;

    // ---- Arithmetic ----
    virtual void visit(const ::bucle::langs::bubas::ast::UnaryOperatorASTNode&)            = 0;
    virtual void visit(const ::bucle::langs::bubas::ast::BinaryOperatorASTNode&)           = 0;
    virtual void visit(const ::bucle::langs::bubas::ast::NumericUnaryFunctionASTNode&)     = 0;
    virtual void visit(const ::bucle::langs::bubas::ast::FunctionCallASTNode&)             = 0;
    virtual void visit(const ::bucle::langs::bubas::ast::StringArgNumericFunctionASTNode&) = 0;

    // ---- Strings ----
    virtual void visit(const ::bucle::langs::bubas::ast::StringUnaryFunctionASTNode&)      = 0;
    virtual void visit(const ::bucle::langs::bubas::ast::StringSliceASTNode&)              = 0;

    // ---- Statements ----
    virtual void visit(const ::bucle::langs::bubas::ast::ProgramBlockASTNode&)             = 0;
    virtual void visit(const ::bucle::langs::bubas::ast::ProgramLineASTNode&)              = 0;
    virtual void visit(const ::bucle::langs::bubas::ast::AssignmentASTNode&)               = 0;
    virtual void visit(const ::bucle::langs::bubas::ast::PrintStatementASTNode&)           = 0;
    virtual void visit(const ::bucle::langs::bubas::ast::PrintExpressionItemASTNode&)      = 0;
    virtual void visit(const ::bucle::langs::bubas::ast::PrintSeparatorItemASTNode&)       = 0;
    virtual void visit(const ::bucle::langs::bubas::ast::InputStatementASTNode&)           = 0;
    virtual void visit(const ::bucle::langs::bubas::ast::IfStatementASTNode&)              = 0;
    virtual void visit(const ::bucle::langs::bubas::ast::ForStatementASTNode&)             = 0;
    virtual void visit(const ::bucle::langs::bubas::ast::NextStatementASTNode&)            = 0;
    virtual void visit(const ::bucle::langs::bubas::ast::GotoStatementASTNode&)            = 0;
    virtual void visit(const ::bucle::langs::bubas::ast::GosubStatementASTNode&)           = 0;
    virtual void visit(const ::bucle::langs::bubas::ast::ReturnStatementASTNode&)          = 0;
    virtual void visit(const ::bucle::langs::bubas::ast::FunctionDeclarationASTNode&)      = 0;
    virtual void visit(const ::bucle::langs::bubas::ast::DimStatementASTNode&)             = 0;
    virtual void visit(const ::bucle::langs::bubas::ast::StopStatementASTNode&)            = 0;
};

} // namespace bucle::langs::bubas::lowering
#endif // BUCLE_LANGS_BUBAS_LOWERING_VISITOR_API_HPP
