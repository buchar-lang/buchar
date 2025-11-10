// =============================================
// File: languages\pascalli\ast\include\bucle\langs\pascalli\ast\pascalli_statements.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef BUCLE_LANGUAGES_PASCALLI_AST_STATEMENTS_HPP
#define BUCLE_LANGUAGES_PASCALLI_AST_STATEMENTS_HPP

#include <memory>
#include <bucle/ast/ast_kernel.hpp>     // BaseASTNode, ReflectableASTNode, FieldDescriptor, FieldRole
#include <bucle/ast/lang_scoped.hpp>    // LangRegistrar (prefix helper)

#include <bucle/langs/pascalli/ast/accept_hook.hpp>

namespace bucle::langs::pascalli::ast {

// -----------------------------------------------------------------------------
// CompoundStatement AST
// -----------------------------------------------------------------------------
class CompoundStatementASTNode : public ::bucle::ast::ReflectableASTNode<CompoundStatementASTNode> {
    std::unique_ptr<BaseASTNode> STATEMENTS;
public:
    CompoundStatementASTNode() : STATEMENTS(nullptr) {}
    explicit CompoundStatementASTNode(std::unique_ptr<BaseASTNode> stmt);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const BaseASTNode* get_STATEMENTS() const noexcept { return STATEMENTS.get(); }

    // Route accept() to IPascalliVisitor if the visitor supports Pascalli
    PASCALLI_ACCEPT()
};

// -----------------------------------------------------------------------------
// AssignmentStatement AST
// -----------------------------------------------------------------------------
class AssignmentStatementASTNode : public ::bucle::ast::ReflectableASTNode<AssignmentStatementASTNode> {
    std::unique_ptr<BaseASTNode> LHS;
    std::unique_ptr<BaseASTNode> RHS;
public:
    AssignmentStatementASTNode() : LHS(nullptr), RHS(nullptr) {}
    AssignmentStatementASTNode(std::unique_ptr<BaseASTNode> lhs, std::unique_ptr<BaseASTNode> rhs);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const BaseASTNode* get_LHS() const noexcept { return LHS.get(); }
    const BaseASTNode* get_RHS() const noexcept { return RHS.get(); }

    // Route accept() to IPascalliVisitor if the visitor supports Pascalli
    PASCALLI_ACCEPT()
};

// -----------------------------------------------------------------------------
// GotoStatement AST
// -----------------------------------------------------------------------------
class GotoStatementASTNode : public ::bucle::ast::ReflectableASTNode<GotoStatementASTNode> {
    std::unique_ptr<BaseASTNode> LABEL;
public:
    GotoStatementASTNode() : LABEL(nullptr) {}
    explicit GotoStatementASTNode(std::unique_ptr<BaseASTNode> label);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const BaseASTNode* get_LABEL() const noexcept { return LABEL.get(); }

    // Route accept() to IPascalliVisitor if the visitor supports Pascalli
    PASCALLI_ACCEPT()
};

// -----------------------------------------------------------------------------
// Registration of all AST nodes in this module
// -----------------------------------------------------------------------------
void registerStatementsNodes(::bucle::ast::LangRegistrar* reg);

} // namespace bucle::langs::pascalli::ast

#endif // BUCLE_LANGUAGES_PASCALLI_AST_STATEMENTS_HPP
