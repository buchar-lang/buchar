// =============================================
// File: languages\pascalli\ast\include\bucle\langs\pascalli\ast\pascalli_conditionals.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef BUCLE_LANGUAGES_PASCALLI_AST_CONDITIONALS_HPP
#define BUCLE_LANGUAGES_PASCALLI_AST_CONDITIONALS_HPP

#include <memory>
#include <bucle/ast/ast_kernel.hpp>     // BaseASTNode, ReflectableASTNode, FieldDescriptor, FieldRole
#include <bucle/ast/lang_scoped.hpp>    // LangRegistrar (prefix helper)

#include <bucle/langs/pascalli/ast/accept_hook.hpp>

namespace bucle::langs::pascalli::ast {

// -----------------------------------------------------------------------------
// IfStatementASTNode 
// -----------------------------------------------------------------------------
class IfStatementASTNode : public ::bucle::ast::ReflectableASTNode<IfStatementASTNode> {
    std::unique_ptr<BaseASTNode> CONDITION;
    std::unique_ptr<BaseASTNode> THEN_BRANCH;
    std::unique_ptr<BaseASTNode> ELSE_BRANCH;
public:
    IfStatementASTNode() : CONDITION(nullptr), THEN_BRANCH(nullptr), ELSE_BRANCH(nullptr) {}
    explicit IfStatementASTNode(std::unique_ptr<BaseASTNode> condition, std::unique_ptr<BaseASTNode> then_branch, std::unique_ptr<BaseASTNode> else_branch);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const BaseASTNode* get_CONDITION() const noexcept { return CONDITION.get(); }
    const BaseASTNode* get_THEN_BRANCH() const noexcept { return THEN_BRANCH.get(); }
    const BaseASTNode* get_ELSE_BRANCH() const noexcept { return ELSE_BRANCH.get(); }

    // Route accept() to IPascalliVisitor if the visitor supports Pascalli
    PASCALLI_ACCEPT()
};

// -----------------------------------------------------------------------------
// CaseStatementItemASTNode
// -----------------------------------------------------------------------------
class CaseStatementItemASTNode : public ::bucle::ast::ReflectableASTNode<CaseStatementItemASTNode> {
    std::unique_ptr<BaseASTNode> SELECTORS;
    std::unique_ptr<BaseASTNode> STATEMENT;
public:
    CaseStatementItemASTNode() : SELECTORS(nullptr), STATEMENT(nullptr) {}
    explicit CaseStatementItemASTNode(std::unique_ptr<BaseASTNode> selectors, std::unique_ptr<BaseASTNode> statement);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const BaseASTNode* get_SELECTORS() const noexcept { return SELECTORS.get(); }
    const BaseASTNode* get_STATEMENT() const noexcept { return STATEMENT.get(); }

    // Route accept() to IPascalliVisitor if the visitor supports Pascalli
    PASCALLI_ACCEPT()
};

// -----------------------------------------------------------------------------
// CaseStatementASTNode
// -----------------------------------------------------------------------------
class CaseStatementASTNode : public ::bucle::ast::ReflectableASTNode<CaseStatementASTNode> {
    std::unique_ptr<BaseASTNode> VALUE;
    std::unique_ptr<BaseASTNode> CASE_ITEMS;
    std::unique_ptr<BaseASTNode> OTHERWISE;
public:
    CaseStatementASTNode() : VALUE(nullptr), CASE_ITEMS(nullptr), OTHERWISE(nullptr) {}
    explicit CaseStatementASTNode(std::unique_ptr<BaseASTNode> value, std::unique_ptr<BaseASTNode> case_items, std::unique_ptr<BaseASTNode> otherwise);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const BaseASTNode* get_VALUE() const noexcept { return VALUE.get(); }
    const BaseASTNode* get_CASE_ITEMS() const noexcept { return CASE_ITEMS.get(); }
    const BaseASTNode* get_OTHERWISE() const noexcept { return OTHERWISE.get(); }

    // Route accept() to IPascalliVisitor if the visitor supports Pascalli
    PASCALLI_ACCEPT()
};

// -----------------------------------------------------------------------------
// Registration of all AST nodes in this module
// -----------------------------------------------------------------------------
void registerConditionalNodes(::bucle::ast::LangRegistrar* reg);

} // namespace bucle::langs::pascalli::ast

#endif // BUCLE_LANGUAGES_PASCALLI_AST_CONDITIONALS_HPP
