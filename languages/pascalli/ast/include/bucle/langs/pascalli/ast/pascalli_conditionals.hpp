// =============================================
// File: languages\pascalli\ast\include\bucle\langs\pascalli\ast\pascalli_conditionals.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef LANGUAGES_PASCALLI_AST_INCLUDE_BUCLE_LANGS_PASCALLI_AST_PASCALLI_CONDITIONALS_HPP
#define LANGUAGES_PASCALLI_AST_INCLUDE_BUCLE_LANGS_PASCALLI_AST_PASCALLI_CONDITIONALS_HPP

#include <cstdint>
#include <memory>
#include <string>
#include <vector>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/lang_scoped.hpp>
#include <bucle/langs/pascalli/ast/accept_hook.hpp>

namespace bucle::langs::pascalli::ast {

class IfStatementASTNode : public ::bucle::ast::ReflectableASTNode<IfStatementASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> CONDITION;
    std::unique_ptr<::bucle::ast::BaseASTNode> THEN_BRANCH;
    std::unique_ptr<::bucle::ast::BaseASTNode> ELSE_BRANCH;
public:
    IfStatementASTNode() : CONDITION(nullptr), THEN_BRANCH(nullptr), ELSE_BRANCH(nullptr) {}
    IfStatementASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> CONDITION, std::unique_ptr<::bucle::ast::BaseASTNode> THEN_BRANCH, std::unique_ptr<::bucle::ast::BaseASTNode> ELSE_BRANCH);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_CONDITION() const noexcept { return CONDITION.get(); }
    const ::bucle::ast::BaseASTNode* get_THEN_BRANCH() const noexcept { return THEN_BRANCH.get(); }
    const ::bucle::ast::BaseASTNode* get_ELSE_BRANCH() const noexcept { return ELSE_BRANCH.get(); }

    PASCALLI_ACCEPT()
};

class CaseStatementItemASTNode : public ::bucle::ast::ReflectableASTNode<CaseStatementItemASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> SELECTORS;
    std::unique_ptr<::bucle::ast::BaseASTNode> STATEMENT;
public:
    CaseStatementItemASTNode() : SELECTORS(nullptr), STATEMENT(nullptr) {}
    CaseStatementItemASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> SELECTORS, std::unique_ptr<::bucle::ast::BaseASTNode> STATEMENT);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_SELECTORS() const noexcept { return SELECTORS.get(); }
    const ::bucle::ast::BaseASTNode* get_STATEMENT() const noexcept { return STATEMENT.get(); }

    PASCALLI_ACCEPT()
};

class CaseStatementASTNode : public ::bucle::ast::ReflectableASTNode<CaseStatementASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> VALUE;
    std::unique_ptr<::bucle::ast::BaseASTNode> CASE_ITEMS;
    std::unique_ptr<::bucle::ast::BaseASTNode> OTHERWISE;
public:
    CaseStatementASTNode() : VALUE(nullptr), CASE_ITEMS(nullptr), OTHERWISE(nullptr) {}
    CaseStatementASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> VALUE, std::unique_ptr<::bucle::ast::BaseASTNode> CASE_ITEMS, std::unique_ptr<::bucle::ast::BaseASTNode> OTHERWISE);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_VALUE() const noexcept { return VALUE.get(); }
    const ::bucle::ast::BaseASTNode* get_CASE_ITEMS() const noexcept { return CASE_ITEMS.get(); }
    const ::bucle::ast::BaseASTNode* get_OTHERWISE() const noexcept { return OTHERWISE.get(); }

    PASCALLI_ACCEPT()
};

void registerConditionalNodes(::bucle::ast::LangRegistrar* reg);

} // namespace bucle::langs::pascalli::ast

#endif // LANGUAGES_PASCALLI_AST_INCLUDE_BUCLE_LANGS_PASCALLI_AST_PASCALLI_CONDITIONALS_HPP
