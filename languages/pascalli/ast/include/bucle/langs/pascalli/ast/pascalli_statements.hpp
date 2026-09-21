// =============================================
// File: languages\pascalli\ast\include\bucle\langs\pascalli\ast\pascalli_statements.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef LANGUAGES_PASCALLI_AST_INCLUDE_BUCLE_LANGS_PASCALLI_AST_PASCALLI_STATEMENTS_HPP
#define LANGUAGES_PASCALLI_AST_INCLUDE_BUCLE_LANGS_PASCALLI_AST_PASCALLI_STATEMENTS_HPP

#include <cstdint>
#include <memory>
#include <string>
#include <vector>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/lang_scoped.hpp>
#include <bucle/langs/pascalli/ast/accept_hook.hpp>

namespace bucle::langs::pascalli::ast {

class CompoundStatementASTNode : public ::bucle::ast::ReflectableASTNode<CompoundStatementASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> STATEMENTS;
public:
    CompoundStatementASTNode() : STATEMENTS(nullptr) {}
    explicit CompoundStatementASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> STATEMENTS);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_STATEMENTS() const noexcept { return STATEMENTS.get(); }

    PASCALLI_ACCEPT()
};

class AssignmentStatementASTNode : public ::bucle::ast::ReflectableASTNode<AssignmentStatementASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> LHS;
    std::unique_ptr<::bucle::ast::BaseASTNode> RHS;
public:
    AssignmentStatementASTNode() : LHS(nullptr), RHS(nullptr) {}
    AssignmentStatementASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> LHS, std::unique_ptr<::bucle::ast::BaseASTNode> RHS);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_LHS() const noexcept { return LHS.get(); }
    const ::bucle::ast::BaseASTNode* get_RHS() const noexcept { return RHS.get(); }

    PASCALLI_ACCEPT()
};

class GotoStatementASTNode : public ::bucle::ast::ReflectableASTNode<GotoStatementASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> LABEL;
public:
    GotoStatementASTNode() : LABEL(nullptr) {}
    explicit GotoStatementASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> LABEL);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_LABEL() const noexcept { return LABEL.get(); }

    PASCALLI_ACCEPT()
};

class NewStmtASTNode : public ::bucle::ast::ReflectableASTNode<NewStmtASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> POINTER_VAR;
public:
    NewStmtASTNode() : POINTER_VAR(nullptr) {}
    explicit NewStmtASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> POINTER_VAR);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_POINTER_VAR() const noexcept { return POINTER_VAR.get(); }

    PASCALLI_ACCEPT()
};

class DisposeStmtASTNode : public ::bucle::ast::ReflectableASTNode<DisposeStmtASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> POINTER_VAR;
public:
    DisposeStmtASTNode() : POINTER_VAR(nullptr) {}
    explicit DisposeStmtASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> POINTER_VAR);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_POINTER_VAR() const noexcept { return POINTER_VAR.get(); }

    PASCALLI_ACCEPT()
};

void registerStatementsNodes(::bucle::ast::LangRegistrar* reg);

} // namespace bucle::langs::pascalli::ast

#endif // LANGUAGES_PASCALLI_AST_INCLUDE_BUCLE_LANGS_PASCALLI_AST_PASCALLI_STATEMENTS_HPP
