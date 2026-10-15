// =============================================
// File: languages\pascalli\lowering\include\bucle\langs\pascalli\lowering\visitor_api.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef LANGUAGES_PASCALLI_LOWERING_INCLUDE_BUCLE_LANGS_PASCALLI_LOWERING_VISITOR_API_HPP
#define LANGUAGES_PASCALLI_LOWERING_INCLUDE_BUCLE_LANGS_PASCALLI_LOWERING_VISITOR_API_HPP

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>

namespace bucle::langs::pascalli::ast {
class IdentifierASTNode;
class NumberASTNode;
class StringASTNode;
class BooleanASTNode;
class ArrayAccessASTNode;
class FieldAccessASTNode;
class DereferenceASTNode;
class AddressOfASTNode;
class NilLiteralASTNode;
class UnaryOperatorASTNode;
class BinaryOperatorASTNode;
class IfStatementASTNode;
class CaseStatementItemASTNode;
class CaseStatementASTNode;
class ConstDeclarationItemASTNode;
class ConstDeclarationBlockASTNode;
class ProgramDeclarationASTNode;
class SequenceItemASTNode;
class UsesClauseASTNode;
class UnitDeclarationASTNode;
class InterfaceSectionASTNode;
class ImplementationSectionASTNode;
class LabelDeclarationBlockASTNode;
class LabelEntryPointASTNode;
class WhileStatementASTNode;
class RepeatStatementASTNode;
class LoopControlStatementASTNode;
class ForStatementASTNode;
class ParamDeclarationItemASTNode;
class ParamDeclarationBlockASTNode;
class ProcedureDeclarationASTNode;
class FunctionDeclarationASTNode;
class ProcedureCallStatementASTNode;
class FunctionCallASTNode;
class CompoundStatementASTNode;
class AssignmentStatementASTNode;
class GotoStatementASTNode;
class NewStmtASTNode;
class DisposeStmtASTNode;
class TypeSpecificationItemASTNode;
class FixedStringTypeASTNode;
class ArrayTypeSpecificationASTNode;
class TypeAliasDeclarationItemASTNode;
class TypeAliasDeclarationBlockASTNode;
class RecordTypeSpecificationASTNode;
class FieldDeclarationItemASTNode;
class PointerTypeASTNode;
class EnumTypeASTNode;
class EnumValueASTNode;
class SubrangeTypeASTNode;
class ProcedureTypeSpecASTNode;
class FunctionTypeSpecASTNode;
class SetTypeSpecASTNode;
class SetLiteralASTNode;
class SetElementRangeASTNode;
class VarDeclarationItemASTNode;
class VarDeclarationBlockASTNode;
} // namespace bucle::langs::pascalli::ast

namespace bucle::langs::pascalli::lowering {

struct IPascalliVisitor : ::bucle::ast::IAstVisitor {
    virtual void visit(const ::bucle::langs::pascalli::ast::IdentifierASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::NumberASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::StringASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::BooleanASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::ArrayAccessASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::FieldAccessASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::DereferenceASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::AddressOfASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::NilLiteralASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::UnaryOperatorASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::BinaryOperatorASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::IfStatementASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::CaseStatementItemASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::CaseStatementASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::ConstDeclarationItemASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::ConstDeclarationBlockASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::ProgramDeclarationASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::SequenceItemASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::UsesClauseASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::UnitDeclarationASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::InterfaceSectionASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::ImplementationSectionASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::LabelDeclarationBlockASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::LabelEntryPointASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::WhileStatementASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::RepeatStatementASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::LoopControlStatementASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::ForStatementASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::ParamDeclarationItemASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::ParamDeclarationBlockASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::ProcedureDeclarationASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::FunctionDeclarationASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::ProcedureCallStatementASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::FunctionCallASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::CompoundStatementASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::AssignmentStatementASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::GotoStatementASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::NewStmtASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::DisposeStmtASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::TypeSpecificationItemASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::FixedStringTypeASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::ArrayTypeSpecificationASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::TypeAliasDeclarationItemASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::TypeAliasDeclarationBlockASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::RecordTypeSpecificationASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::FieldDeclarationItemASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::PointerTypeASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::EnumTypeASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::EnumValueASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::SubrangeTypeASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::ProcedureTypeSpecASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::FunctionTypeSpecASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::SetTypeSpecASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::SetLiteralASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::SetElementRangeASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::VarDeclarationItemASTNode&) = 0;
    virtual void visit(const ::bucle::langs::pascalli::ast::VarDeclarationBlockASTNode&) = 0;
};

} // namespace bucle::langs::pascalli::lowering

#endif // LANGUAGES_PASCALLI_LOWERING_INCLUDE_BUCLE_LANGS_PASCALLI_LOWERING_VISITOR_API_HPP
