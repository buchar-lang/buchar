// =============================================
// File: languages\pascalli\lowering\include\bucle\langs\pascalli\lowering\visitor_api.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef BUCLE_LANGUAGES_PASCALLI_VISITOR_API_HPP
#define BUCLE_LANGUAGES_PASCALLI_VISITOR_API_HPP

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>

/*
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
*/

namespace bucle::langs::pascalli::ast {
// Forward declare ALL Pascalli node classes referenced in the visitor:

// Arithmetic
class UnaryOperatorASTNode;
class BinaryOperatorASTNode;

// Conditionals
class IfStatementASTNode;
class CaseStatementItemASTNode;
class CaseStatementASTNode;

// Constants
class ConstDeclarationItemASTNode;
class ConstDeclarationBlockASTNode;
    
// Declarations
class ProgramDeclarationASTNode;
class SequenceItemASTNode;

// Labels
class LabelDeclarationBlockASTNode;
class LabelEntryPointASTNode;

// Loops
class WhileStatementASTNode;
class RepeatStatementASTNode;
class LoopControlStatementASTNode;
class ForStatementASTNode;

// Parameters
class ParamDeclarationItemASTNode;
class ParamDeclarationBlockASTNode;

// Procedures
class ProcedureDeclarationASTNode;
class FunctionDeclarationASTNode;
class ProcedureCallStatementASTNode;
class FunctionCallASTNode;

// Statements
class AssignmentStatementASTNode;
class CompoundStatementASTNode;
class GotoStatementASTNode;

// Types
class TypeSpecificationItemASTNode;

// Values
class NumberASTNode;
class StringASTNode;
class BooleanASTNode;
class IdentifierASTNode;

// Variables
class VarDeclarationItemASTNode;
class VarDeclarationBlockASTNode;

} // namespace bucle::langs::pascalli::ast

namespace bucle::langs::pascalli::lowering {

// Extend the core visitor with typed Pascalli overloads.
// (We inherit so BaseASTNode::accept can call v.visit(Derived&).)
struct IPascalliVisitor : ::bucle::ast::IAstVisitor {
    // Arithmetic
    virtual void visit(const ::bucle::langs::pascalli::ast::UnaryOperatorASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::BinaryOperatorASTNode&) = 0;

    // Conditionals
    virtual void visit(const ::bucle::langs::pascalli::ast::IfStatementASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::CaseStatementItemASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::CaseStatementASTNode&) = 0;

    // Constants
    virtual void visit(const ::bucle::langs::pascalli::ast::ConstDeclarationItemASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::ConstDeclarationBlockASTNode&) = 0;
    
    // Declarations
    virtual void visit(const ::bucle::langs::pascalli::ast::ProgramDeclarationASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::SequenceItemASTNode&) = 0;

    // Labels
    virtual void visit(const ::bucle::langs::pascalli::ast::LabelDeclarationBlockASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::LabelEntryPointASTNode&) = 0;

    // Loops
    virtual void visit(const ::bucle::langs::pascalli::ast::WhileStatementASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::RepeatStatementASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::LoopControlStatementASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::ForStatementASTNode&) = 0;

    // Parameters
    virtual void visit(const ::bucle::langs::pascalli::ast::ParamDeclarationItemASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::ParamDeclarationBlockASTNode&) = 0;

    // Procedures
    virtual void visit(const ::bucle::langs::pascalli::ast::ProcedureDeclarationASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::FunctionDeclarationASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::ProcedureCallStatementASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::FunctionCallASTNode&) = 0;

    // Statements
    virtual void visit(const ::bucle::langs::pascalli::ast::AssignmentStatementASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::CompoundStatementASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::GotoStatementASTNode&) = 0;

    // Types
    virtual void visit(const ::bucle::langs::pascalli::ast::TypeSpecificationItemASTNode&) = 0;

    // Values
    virtual void visit(const ::bucle::langs::pascalli::ast::NumberASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::StringASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::BooleanASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::IdentifierASTNode&) = 0;

    // Variables
    virtual void visit(const ::bucle::langs::pascalli::ast::VarDeclarationItemASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::VarDeclarationBlockASTNode&) = 0;
};

} // namespace bucle::langs::pascalli::lowering

#endif // BUCLE_LANGUAGES_PASCALLI_VISITOR_API_HPP