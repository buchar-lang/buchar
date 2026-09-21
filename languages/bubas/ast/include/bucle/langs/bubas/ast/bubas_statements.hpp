// =============================================
// File: languages\bubas\ast\include\bucle\langs\bubas\ast\bubas_statements.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUBAS’s Ultrasimple BUCLE Applied Syntax

#ifndef LANGUAGES_BUBAS_AST_INCLUDE_BUCLE_LANGS_BUBAS_AST_BUBAS_STATEMENTS_HPP
#define LANGUAGES_BUBAS_AST_INCLUDE_BUCLE_LANGS_BUBAS_AST_BUBAS_STATEMENTS_HPP

#include <cstdint>
#include <memory>
#include <string>
#include <vector>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/lang_scoped.hpp>
#include <bucle/langs/bubas/ast/accept_hook.hpp>

namespace bucle::langs::bubas::ast {

class ProgramBlockASTNode : public ::bucle::ast::ReflectableASTNode<ProgramBlockASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> LINES;
public:
    ProgramBlockASTNode() : LINES(nullptr) {}
    explicit ProgramBlockASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> LINES);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_LINES() const noexcept { return LINES.get(); }

    BUBAS_ACCEPT()
};

class ProgramLineASTNode : public ::bucle::ast::ReflectableASTNode<ProgramLineASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> LINE_NUMBER;
    std::unique_ptr<::bucle::ast::BaseASTNode> STATEMENTS;
public:
    ProgramLineASTNode() : LINE_NUMBER(nullptr), STATEMENTS(nullptr) {}
    ProgramLineASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> LINE_NUMBER, std::unique_ptr<::bucle::ast::BaseASTNode> STATEMENTS);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_LINE_NUMBER() const noexcept { return LINE_NUMBER.get(); }
    const ::bucle::ast::BaseASTNode* get_STATEMENTS() const noexcept { return STATEMENTS.get(); }

    BUBAS_ACCEPT()
};

class AssignmentASTNode : public ::bucle::ast::ReflectableASTNode<AssignmentASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> TARGET;
    std::unique_ptr<::bucle::ast::BaseASTNode> VALUE;
public:
    AssignmentASTNode() : TARGET(nullptr), VALUE(nullptr) {}
    AssignmentASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> TARGET, std::unique_ptr<::bucle::ast::BaseASTNode> VALUE);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_TARGET() const noexcept { return TARGET.get(); }
    const ::bucle::ast::BaseASTNode* get_VALUE() const noexcept { return VALUE.get(); }

    BUBAS_ACCEPT()
};

class PrintStatementASTNode : public ::bucle::ast::ReflectableASTNode<PrintStatementASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> SEQUENCE;
public:
    PrintStatementASTNode() : SEQUENCE(nullptr) {}
    explicit PrintStatementASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> SEQUENCE);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_SEQUENCE() const noexcept { return SEQUENCE.get(); }

    BUBAS_ACCEPT()
};

class PrintExpressionItemASTNode : public ::bucle::ast::ReflectableASTNode<PrintExpressionItemASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> EXPRESSION;
public:
    PrintExpressionItemASTNode() : EXPRESSION(nullptr) {}
    explicit PrintExpressionItemASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> EXPRESSION);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_EXPRESSION() const noexcept { return EXPRESSION.get(); }

    BUBAS_ACCEPT()
};

class PrintSeparatorItemASTNode : public ::bucle::ast::ReflectableASTNode<PrintSeparatorItemASTNode> {
    std::string separator;
    std::string symbol;
public:
    PrintSeparatorItemASTNode() : separator(""), symbol("") {}
    PrintSeparatorItemASTNode(const std::string& separator, const std::string& symbol);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_separator() const noexcept { return separator; }
    const std::string& get_symbol() const noexcept { return symbol; }

    BUBAS_ACCEPT()
};

class InputStatementASTNode : public ::bucle::ast::ReflectableASTNode<InputStatementASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> TARGET;
public:
    InputStatementASTNode() : TARGET(nullptr) {}
    explicit InputStatementASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> TARGET);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_TARGET() const noexcept { return TARGET.get(); }

    BUBAS_ACCEPT()
};

class IfStatementASTNode : public ::bucle::ast::ReflectableASTNode<IfStatementASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> CONDITION;
    std::unique_ptr<::bucle::ast::BaseASTNode> THEN_BRANCH;
public:
    IfStatementASTNode() : CONDITION(nullptr), THEN_BRANCH(nullptr) {}
    IfStatementASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> CONDITION, std::unique_ptr<::bucle::ast::BaseASTNode> THEN_BRANCH);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_CONDITION() const noexcept { return CONDITION.get(); }
    const ::bucle::ast::BaseASTNode* get_THEN_BRANCH() const noexcept { return THEN_BRANCH.get(); }

    BUBAS_ACCEPT()
};

class ForStatementASTNode : public ::bucle::ast::ReflectableASTNode<ForStatementASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> VARIABLE;
    std::unique_ptr<::bucle::ast::BaseASTNode> FROM;
    std::unique_ptr<::bucle::ast::BaseASTNode> TO;
    std::unique_ptr<::bucle::ast::BaseASTNode> STEP;
public:
    ForStatementASTNode() : VARIABLE(nullptr), FROM(nullptr), TO(nullptr), STEP(nullptr) {}
    ForStatementASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> VARIABLE, std::unique_ptr<::bucle::ast::BaseASTNode> FROM, std::unique_ptr<::bucle::ast::BaseASTNode> TO, std::unique_ptr<::bucle::ast::BaseASTNode> STEP);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_VARIABLE() const noexcept { return VARIABLE.get(); }
    const ::bucle::ast::BaseASTNode* get_FROM() const noexcept { return FROM.get(); }
    const ::bucle::ast::BaseASTNode* get_TO() const noexcept { return TO.get(); }
    const ::bucle::ast::BaseASTNode* get_STEP() const noexcept { return STEP.get(); }

    BUBAS_ACCEPT()
};

class NextStatementASTNode : public ::bucle::ast::ReflectableASTNode<NextStatementASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> VARIABLE;
public:
    NextStatementASTNode() : VARIABLE(nullptr) {}
    explicit NextStatementASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> VARIABLE);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_VARIABLE() const noexcept { return VARIABLE.get(); }

    BUBAS_ACCEPT()
};

class GotoStatementASTNode : public ::bucle::ast::ReflectableASTNode<GotoStatementASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> TARGET;
public:
    GotoStatementASTNode() : TARGET(nullptr) {}
    explicit GotoStatementASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> TARGET);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_TARGET() const noexcept { return TARGET.get(); }

    BUBAS_ACCEPT()
};

class GosubStatementASTNode : public ::bucle::ast::ReflectableASTNode<GosubStatementASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> TARGET;
public:
    GosubStatementASTNode() : TARGET(nullptr) {}
    explicit GosubStatementASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> TARGET);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_TARGET() const noexcept { return TARGET.get(); }

    BUBAS_ACCEPT()
};

class ReturnStatementASTNode : public ::bucle::ast::ReflectableASTNode<ReturnStatementASTNode> {
public:
    ReturnStatementASTNode() {}
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);


    BUBAS_ACCEPT()
};

class FunctionDeclarationASTNode : public ::bucle::ast::ReflectableASTNode<FunctionDeclarationASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> NAME;
    std::unique_ptr<::bucle::ast::BaseASTNode> PARAMETERS;
    std::unique_ptr<::bucle::ast::BaseASTNode> BODY;
public:
    FunctionDeclarationASTNode() : NAME(nullptr), PARAMETERS(nullptr), BODY(nullptr) {}
    FunctionDeclarationASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> NAME, std::unique_ptr<::bucle::ast::BaseASTNode> PARAMETERS, std::unique_ptr<::bucle::ast::BaseASTNode> BODY);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_NAME() const noexcept { return NAME.get(); }
    const ::bucle::ast::BaseASTNode* get_PARAMETERS() const noexcept { return PARAMETERS.get(); }
    const ::bucle::ast::BaseASTNode* get_BODY() const noexcept { return BODY.get(); }

    BUBAS_ACCEPT()
};

class DimStatementASTNode : public ::bucle::ast::ReflectableASTNode<DimStatementASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> IDENT;
    std::unique_ptr<::bucle::ast::BaseASTNode> DIMENSIONS;
public:
    DimStatementASTNode() : IDENT(nullptr), DIMENSIONS(nullptr) {}
    DimStatementASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> IDENT, std::unique_ptr<::bucle::ast::BaseASTNode> DIMENSIONS);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_IDENT() const noexcept { return IDENT.get(); }
    const ::bucle::ast::BaseASTNode* get_DIMENSIONS() const noexcept { return DIMENSIONS.get(); }

    BUBAS_ACCEPT()
};

class StopStatementASTNode : public ::bucle::ast::ReflectableASTNode<StopStatementASTNode> {
public:
    StopStatementASTNode() {}
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);


    BUBAS_ACCEPT()
};

void registerStatementsNodes(::bucle::ast::LangRegistrar* reg);

} // namespace bucle::langs::bubas::ast

#endif // LANGUAGES_BUBAS_AST_INCLUDE_BUCLE_LANGS_BUBAS_AST_BUBAS_STATEMENTS_HPP
