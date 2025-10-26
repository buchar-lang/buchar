// =============================================
// File: languages\pascalli\ast\include\buchar\langs\pascalli\ast\pascalli_statements.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_LANGUAGES_PASCALLI_AST_STATEMENTS_HPP
#define BUCHAR_LANGUAGES_PASCALLI_AST_STATEMENTS_HPP

#include <memory>
#include <buchar/ast/ast_kernel.hpp>     // BaseASTNode, ReflectableASTNode, FieldDescriptor, FieldRole
#include <buchar/ast/lang_scoped.hpp>    // LangRegistrar (prefix helper)

namespace buchar::langs::pascalli::ast {

// -----------------------------------------------------------------------------
// CompoundStatement AST
// -----------------------------------------------------------------------------
class CompoundStatementASTNode : public ::buchar::ast::ReflectableASTNode<CompoundStatementASTNode> {
    std::unique_ptr<BaseASTNode> STATEMENTS;
public:
    CompoundStatementASTNode() : STATEMENTS(nullptr) {}
    explicit CompoundStatementASTNode(std::unique_ptr<BaseASTNode> stmt);
    static void initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields);
};

// -----------------------------------------------------------------------------
// AssignmentStatement AST
// -----------------------------------------------------------------------------
class AssignmentStatementASTNode : public ::buchar::ast::ReflectableASTNode<AssignmentStatementASTNode> {
    std::unique_ptr<BaseASTNode> LHS;
    std::unique_ptr<BaseASTNode> RHS;
public:
    AssignmentStatementASTNode() : LHS(nullptr), RHS(nullptr) {}
    AssignmentStatementASTNode(std::unique_ptr<BaseASTNode> lhs, std::unique_ptr<BaseASTNode> rhs);
    static void initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields);
};

// New: if 'reg' is provided, also register prefixed names via reg.add<>().
void registerStatementsNodes(::buchar::ast::LangRegistrar* reg);

} // namespace buchar::langs::pascalli::ast

#endif // BUCHAR_LANGUAGES_PASCALLI_AST_STATEMENTS_HPP
