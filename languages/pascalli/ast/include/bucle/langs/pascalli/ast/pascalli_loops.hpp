// =============================================
// File: languages\pascalli\ast\include\bucle\langs\pascalli\ast\pascalli_loops.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef LANGUAGES_PASCALLI_AST_INCLUDE_BUCLE_LANGS_PASCALLI_AST_PASCALLI_LOOPS_HPP
#define LANGUAGES_PASCALLI_AST_INCLUDE_BUCLE_LANGS_PASCALLI_AST_PASCALLI_LOOPS_HPP

#include <cstdint>
#include <memory>
#include <string>
#include <vector>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/lang_scoped.hpp>
#include <bucle/langs/pascalli/ast/accept_hook.hpp>

namespace bucle::langs::pascalli::ast {

class WhileStatementASTNode : public ::bucle::ast::ReflectableASTNode<WhileStatementASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> CONDITION;
    std::unique_ptr<::bucle::ast::BaseASTNode> BODY;
public:
    WhileStatementASTNode() : CONDITION(nullptr), BODY(nullptr) {}
    WhileStatementASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> CONDITION, std::unique_ptr<::bucle::ast::BaseASTNode> BODY);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_CONDITION() const noexcept { return CONDITION.get(); }
    const ::bucle::ast::BaseASTNode* get_BODY() const noexcept { return BODY.get(); }

    PASCALLI_ACCEPT()
};

class RepeatStatementASTNode : public ::bucle::ast::ReflectableASTNode<RepeatStatementASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> BODY;
    std::unique_ptr<::bucle::ast::BaseASTNode> CONDITION;
public:
    RepeatStatementASTNode() : BODY(nullptr), CONDITION(nullptr) {}
    RepeatStatementASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> BODY, std::unique_ptr<::bucle::ast::BaseASTNode> CONDITION);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_BODY() const noexcept { return BODY.get(); }
    const ::bucle::ast::BaseASTNode* get_CONDITION() const noexcept { return CONDITION.get(); }

    PASCALLI_ACCEPT()
};

class LoopControlStatementASTNode : public ::bucle::ast::ReflectableASTNode<LoopControlStatementASTNode> {
    std::string type;
public:
    LoopControlStatementASTNode() : type("") {}
    explicit LoopControlStatementASTNode(const std::string& type);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_type() const noexcept { return type; }

    PASCALLI_ACCEPT()
};

class ForStatementASTNode : public ::bucle::ast::ReflectableASTNode<ForStatementASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> VARIABLE;
    std::unique_ptr<::bucle::ast::BaseASTNode> INITIALIZATION;
    std::unique_ptr<::bucle::ast::BaseASTNode> CONDITION;
    std::unique_ptr<::bucle::ast::BaseASTNode> STEP_VALUE;
    std::unique_ptr<::bucle::ast::BaseASTNode> BODY;
public:
    ForStatementASTNode() : VARIABLE(nullptr), INITIALIZATION(nullptr), CONDITION(nullptr), STEP_VALUE(nullptr), BODY(nullptr) {}
    ForStatementASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> VARIABLE, std::unique_ptr<::bucle::ast::BaseASTNode> INITIALIZATION, std::unique_ptr<::bucle::ast::BaseASTNode> CONDITION, std::unique_ptr<::bucle::ast::BaseASTNode> STEP_VALUE, std::unique_ptr<::bucle::ast::BaseASTNode> BODY);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_VARIABLE() const noexcept { return VARIABLE.get(); }
    const ::bucle::ast::BaseASTNode* get_INITIALIZATION() const noexcept { return INITIALIZATION.get(); }
    const ::bucle::ast::BaseASTNode* get_CONDITION() const noexcept { return CONDITION.get(); }
    const ::bucle::ast::BaseASTNode* get_STEP_VALUE() const noexcept { return STEP_VALUE.get(); }
    const ::bucle::ast::BaseASTNode* get_BODY() const noexcept { return BODY.get(); }

    PASCALLI_ACCEPT()
};

void registerLoopNodes(::bucle::ast::LangRegistrar* reg);

} // namespace bucle::langs::pascalli::ast

#endif // LANGUAGES_PASCALLI_AST_INCLUDE_BUCLE_LANGS_PASCALLI_AST_PASCALLI_LOOPS_HPP
