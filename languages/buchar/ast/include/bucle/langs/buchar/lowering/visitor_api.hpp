// =============================================
// File: languages\buchar\lowering\include\bucle\langs\buchar\lowering\visitor_api.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef LANGUAGES_BUCHAR_LOWERING_INCLUDE_BUCLE_LANGS_BUCHAR_LOWERING_VISITOR_API_HPP
#define LANGUAGES_BUCHAR_LOWERING_INCLUDE_BUCLE_LANGS_BUCHAR_LOWERING_VISITOR_API_HPP

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>

namespace bucle::langs::buchar::ast {
class ProgramASTNode;
class UsesDeclarationASTNode;
class ModuleDeclarationASTNode;
class InitializationBlockASTNode;
class FinalizationBlockASTNode;
class SequenceItemASTNode;
class NumberLiteralASTNode;
class StringLiteralASTNode;
class CharLiteralASTNode;
class BoolLiteralASTNode;
class IdentifierASTNode;
class UnaryOpASTNode;
class BinaryOpASTNode;
class VariantIsASTNode;
class VariantAsASTNode;
class CallASTNode;
class ArgItemASTNode;
class TupleLiteralASTNode;
class TupleUnpackASTNode;
class MemberExprASTNode;
class SubscriptASTNode;
class ArrayLiteralASTNode;
class ListingLiteralASTNode;
class RefExprASTNode;
class ArrayConstructorASTNode;
class DynArrayConstructorASTNode;
class ListConstructorASTNode;
class SetConstructorASTNode;
class AssocConstructorASTNode;
class SparseMatrixConstructorASTNode;
class PrimitiveTypeASTNode;
class FixedStringTypeASTNode;
class QuantityTypeASTNode;
class QuantityArrayTypeASTNode;
class TupleTypeASTNode;
class ArrayTypeASTNode;
class DynArrayTypeASTNode;
class SparseArrayTypeASTNode;
class SparseMatrixTypeASTNode;
class StaticArrayTypeASTNode;
class ViewTypeASTNode;
class SliceSpecASTNode;
class ViewConstructorASTNode;
class StringSliceASTNode;
class RefTypeASTNode;
class ListTypeASTNode;
class SetTypeASTNode;
class AssocTypeASTNode;
class DefTypeSpecASTNode;
class DimNameASTNode;
class DimBinaryOpASTNode;
class DimUnaryOpASTNode;
class DimPowerASTNode;
class PrefixDeclASTNode;
class DimNumberASTNode;
class UsingDeclASTNode;
class RebaseDeclASTNode;
class ShowDeclASTNode;
class RulesDeclASTNode;
class ConversionRuleASTNode;
class LetValueDeclASTNode;
class ExpressionDeclASTNode;
class ExpressionGroupDeclASTNode;
class DeriveDeclASTNode;
class VarValueDeclASTNode;
class GroupedValueDeclASTNode;
class DefFunctionDeclASTNode;
class FormalParamASTNode;
class DefParamASTNode;
class BasedimDeclASTNode;
class BaseNameItemASTNode;
class DimDeclASTNode;
class UnitDeclASTNode;
class SymbolicASTNode;
class SymbolicParamASTNode;
class TypeDeclASTNode;
class RecordTypeBodyASTNode;
class EnumTypeASTNode;
class EnumValueASTNode;
class FieldDeclASTNode;
class AssignmentASTNode;
class IfASTNode;
class WhileASTNode;
class ForASTNode;
class WithASTNode;
class ReturnASTNode;
class StmtItemASTNode;
class LoopControlASTNode;
class AugAssignASTNode;
class MatchASTNode;
class CaseItemASTNode;
class TypeCaseItemASTNode;
} // namespace bucle::langs::buchar::ast

namespace bucle::langs::buchar::lowering {

struct IBucharVisitor : ::bucle::ast::IAstVisitor {
    virtual void visit(const ::bucle::langs::buchar::ast::ProgramASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::UsesDeclarationASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::ModuleDeclarationASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::InitializationBlockASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::FinalizationBlockASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::SequenceItemASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::NumberLiteralASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::StringLiteralASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::CharLiteralASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::BoolLiteralASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::IdentifierASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::UnaryOpASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::BinaryOpASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::VariantIsASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::VariantAsASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::CallASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::ArgItemASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::TupleLiteralASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::TupleUnpackASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::MemberExprASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::SubscriptASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::ArrayLiteralASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::ListingLiteralASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::RefExprASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::ArrayConstructorASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::DynArrayConstructorASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::ListConstructorASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::SetConstructorASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::AssocConstructorASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::SparseMatrixConstructorASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::PrimitiveTypeASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::FixedStringTypeASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::QuantityTypeASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::QuantityArrayTypeASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::TupleTypeASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::ArrayTypeASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::DynArrayTypeASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::SparseArrayTypeASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::SparseMatrixTypeASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::StaticArrayTypeASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::ViewTypeASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::SliceSpecASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::ViewConstructorASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::StringSliceASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::RefTypeASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::ListTypeASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::SetTypeASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::AssocTypeASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::DefTypeSpecASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::DimNameASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::DimBinaryOpASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::DimUnaryOpASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::DimPowerASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::PrefixDeclASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::DimNumberASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::UsingDeclASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::RebaseDeclASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::ShowDeclASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::RulesDeclASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::ConversionRuleASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::LetValueDeclASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::ExpressionDeclASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::ExpressionGroupDeclASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::DeriveDeclASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::VarValueDeclASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::GroupedValueDeclASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::DefFunctionDeclASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::FormalParamASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::DefParamASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::BasedimDeclASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::BaseNameItemASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::DimDeclASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::UnitDeclASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::SymbolicASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::SymbolicParamASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::TypeDeclASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::RecordTypeBodyASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::EnumTypeASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::EnumValueASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::FieldDeclASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::AssignmentASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::IfASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::WhileASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::ForASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::WithASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::ReturnASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::StmtItemASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::LoopControlASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::AugAssignASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::MatchASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::CaseItemASTNode&) = 0;
    virtual void visit(const ::bucle::langs::buchar::ast::TypeCaseItemASTNode&) = 0;
};

} // namespace bucle::langs::buchar::lowering

#endif // LANGUAGES_BUCHAR_LOWERING_INCLUDE_BUCLE_LANGS_BUCHAR_LOWERING_VISITOR_API_HPP
