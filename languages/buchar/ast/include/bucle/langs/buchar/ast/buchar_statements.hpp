// =============================================
// File: languages\buchar\ast\include\bucle\langs\buchar\ast\buchar_statements.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_BUCHAR_STATEMENTS_HPP
#define LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_BUCHAR_STATEMENTS_HPP

#include <cstdint>
#include <memory>
#include <string>
#include <vector>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/lang_scoped.hpp>
#include <bucle/langs/buchar/ast/accept_hook.hpp>

namespace bucle::langs::buchar::ast {

class AssignmentASTNode : public ::bucle::ast::ReflectableASTNode<AssignmentASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> TARGET;
    std::unique_ptr<::bucle::ast::BaseASTNode> VALUE;
public:
    AssignmentASTNode() : TARGET(nullptr), VALUE(nullptr) {}
    AssignmentASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> TARGET, std::unique_ptr<::bucle::ast::BaseASTNode> VALUE);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_TARGET() const noexcept { return TARGET.get(); }
    const ::bucle::ast::BaseASTNode* get_VALUE() const noexcept { return VALUE.get(); }

    BUCHAR_ACCEPT()
};

class IfASTNode : public ::bucle::ast::ReflectableASTNode<IfASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> COND;
    std::unique_ptr<::bucle::ast::BaseASTNode> THEN_BODY;
    std::unique_ptr<::bucle::ast::BaseASTNode> ELSE_BODY;
public:
    IfASTNode() : COND(nullptr), THEN_BODY(nullptr), ELSE_BODY(nullptr) {}
    IfASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> COND, std::unique_ptr<::bucle::ast::BaseASTNode> THEN_BODY, std::unique_ptr<::bucle::ast::BaseASTNode> ELSE_BODY);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_COND() const noexcept { return COND.get(); }
    const ::bucle::ast::BaseASTNode* get_THEN_BODY() const noexcept { return THEN_BODY.get(); }
    const ::bucle::ast::BaseASTNode* get_ELSE_BODY() const noexcept { return ELSE_BODY.get(); }

    BUCHAR_ACCEPT()
};

class WhileASTNode : public ::bucle::ast::ReflectableASTNode<WhileASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> COND;
    std::unique_ptr<::bucle::ast::BaseASTNode> BODY;
public:
    WhileASTNode() : COND(nullptr), BODY(nullptr) {}
    WhileASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> COND, std::unique_ptr<::bucle::ast::BaseASTNode> BODY);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_COND() const noexcept { return COND.get(); }
    const ::bucle::ast::BaseASTNode* get_BODY() const noexcept { return BODY.get(); }

    BUCHAR_ACCEPT()
};

class ForASTNode : public ::bucle::ast::ReflectableASTNode<ForASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> NAME;
    std::string MUTABILITY;
    std::unique_ptr<::bucle::ast::BaseASTNode> INDICES;
    std::unique_ptr<::bucle::ast::BaseASTNode> RANGE;
    std::unique_ptr<::bucle::ast::BaseASTNode> WHERE;
    std::unique_ptr<::bucle::ast::BaseASTNode> BODY;
public:
    ForASTNode() : NAME(nullptr), MUTABILITY(""), INDICES(nullptr), RANGE(nullptr), WHERE(nullptr), BODY(nullptr) {}
    ForASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> NAME, const std::string& MUTABILITY, std::unique_ptr<::bucle::ast::BaseASTNode> INDICES, std::unique_ptr<::bucle::ast::BaseASTNode> RANGE, std::unique_ptr<::bucle::ast::BaseASTNode> WHERE, std::unique_ptr<::bucle::ast::BaseASTNode> BODY);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_NAME() const noexcept { return NAME.get(); }
    const std::string& get_MUTABILITY() const noexcept { return MUTABILITY; }
    const ::bucle::ast::BaseASTNode* get_INDICES() const noexcept { return INDICES.get(); }
    const ::bucle::ast::BaseASTNode* get_RANGE() const noexcept { return RANGE.get(); }
    const ::bucle::ast::BaseASTNode* get_WHERE() const noexcept { return WHERE.get(); }
    const ::bucle::ast::BaseASTNode* get_BODY() const noexcept { return BODY.get(); }

    BUCHAR_ACCEPT()
};

class WithASTNode : public ::bucle::ast::ReflectableASTNode<WithASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> BINDINGS;
    std::unique_ptr<::bucle::ast::BaseASTNode> BODY;
public:
    WithASTNode() : BINDINGS(nullptr), BODY(nullptr) {}
    WithASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> BINDINGS, std::unique_ptr<::bucle::ast::BaseASTNode> BODY);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_BINDINGS() const noexcept { return BINDINGS.get(); }
    const ::bucle::ast::BaseASTNode* get_BODY() const noexcept { return BODY.get(); }

    BUCHAR_ACCEPT()
};

class ReturnASTNode : public ::bucle::ast::ReflectableASTNode<ReturnASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> VALUE;
public:
    ReturnASTNode() : VALUE(nullptr) {}
    explicit ReturnASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> VALUE);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_VALUE() const noexcept { return VALUE.get(); }

    BUCHAR_ACCEPT()
};

class StmtItemASTNode : public ::bucle::ast::ReflectableASTNode<StmtItemASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> STMT;
    std::unique_ptr<::bucle::ast::BaseASTNode> NEXT;
public:
    StmtItemASTNode() : STMT(nullptr), NEXT(nullptr) {}
    StmtItemASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> STMT, std::unique_ptr<::bucle::ast::BaseASTNode> NEXT);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_STMT() const noexcept { return STMT.get(); }
    const ::bucle::ast::BaseASTNode* get_NEXT() const noexcept { return NEXT.get(); }

    BUCHAR_ACCEPT()
};

class LoopControlASTNode : public ::bucle::ast::ReflectableASTNode<LoopControlASTNode> {
    std::string type;
public:
    LoopControlASTNode() : type("") {}
    explicit LoopControlASTNode(const std::string& type);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_type() const noexcept { return type; }

    BUCHAR_ACCEPT()
};

class AugAssignASTNode : public ::bucle::ast::ReflectableASTNode<AugAssignASTNode> {
    std::string op;
    std::unique_ptr<::bucle::ast::BaseASTNode> TARGET;
    std::unique_ptr<::bucle::ast::BaseASTNode> VALUE;
public:
    AugAssignASTNode() : op(""), TARGET(nullptr), VALUE(nullptr) {}
    AugAssignASTNode(const std::string& op, std::unique_ptr<::bucle::ast::BaseASTNode> TARGET, std::unique_ptr<::bucle::ast::BaseASTNode> VALUE);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_op() const noexcept { return op; }
    const ::bucle::ast::BaseASTNode* get_TARGET() const noexcept { return TARGET.get(); }
    const ::bucle::ast::BaseASTNode* get_VALUE() const noexcept { return VALUE.get(); }

    BUCHAR_ACCEPT()
};

class MatchASTNode : public ::bucle::ast::ReflectableASTNode<MatchASTNode> {
    std::string has_else;
    std::unique_ptr<::bucle::ast::BaseASTNode> VALUE;
    std::unique_ptr<::bucle::ast::BaseASTNode> ITEMS;
    std::unique_ptr<::bucle::ast::BaseASTNode> OTHERWISE;
public:
    MatchASTNode() : has_else(""), VALUE(nullptr), ITEMS(nullptr), OTHERWISE(nullptr) {}
    MatchASTNode(const std::string& has_else, std::unique_ptr<::bucle::ast::BaseASTNode> VALUE, std::unique_ptr<::bucle::ast::BaseASTNode> ITEMS, std::unique_ptr<::bucle::ast::BaseASTNode> OTHERWISE);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_has_else() const noexcept { return has_else; }
    const ::bucle::ast::BaseASTNode* get_VALUE() const noexcept { return VALUE.get(); }
    const ::bucle::ast::BaseASTNode* get_ITEMS() const noexcept { return ITEMS.get(); }
    const ::bucle::ast::BaseASTNode* get_OTHERWISE() const noexcept { return OTHERWISE.get(); }

    BUCHAR_ACCEPT()
};

class CaseItemASTNode : public ::bucle::ast::ReflectableASTNode<CaseItemASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> SELECTORS;
    std::unique_ptr<::bucle::ast::BaseASTNode> BODY;
public:
    CaseItemASTNode() : SELECTORS(nullptr), BODY(nullptr) {}
    CaseItemASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> SELECTORS, std::unique_ptr<::bucle::ast::BaseASTNode> BODY);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_SELECTORS() const noexcept { return SELECTORS.get(); }
    const ::bucle::ast::BaseASTNode* get_BODY() const noexcept { return BODY.get(); }

    BUCHAR_ACCEPT()
};

class TypeCaseItemASTNode : public ::bucle::ast::ReflectableASTNode<TypeCaseItemASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> TYPE;
    std::unique_ptr<::bucle::ast::BaseASTNode> NAME;
    std::unique_ptr<::bucle::ast::BaseASTNode> BODY;
public:
    TypeCaseItemASTNode() : TYPE(nullptr), NAME(nullptr), BODY(nullptr) {}
    TypeCaseItemASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> TYPE, std::unique_ptr<::bucle::ast::BaseASTNode> NAME, std::unique_ptr<::bucle::ast::BaseASTNode> BODY);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_TYPE() const noexcept { return TYPE.get(); }
    const ::bucle::ast::BaseASTNode* get_NAME() const noexcept { return NAME.get(); }
    const ::bucle::ast::BaseASTNode* get_BODY() const noexcept { return BODY.get(); }

    BUCHAR_ACCEPT()
};

void registerStatementNodes(::bucle::ast::LangRegistrar* reg);

} // namespace bucle::langs::buchar::ast

#endif // LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_BUCHAR_STATEMENTS_HPP
