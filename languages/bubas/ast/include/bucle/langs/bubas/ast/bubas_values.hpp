// =============================================
// File: languages\bubas\ast\include\bucle\langs\bubas\ast\bubas_values.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUBAS’s Ultrasimple BUCLE Applied Syntax

#ifndef LANGUAGES_BUBAS_AST_INCLUDE_BUCLE_LANGS_BUBAS_AST_BUBAS_VALUES_HPP
#define LANGUAGES_BUBAS_AST_INCLUDE_BUCLE_LANGS_BUBAS_AST_BUBAS_VALUES_HPP

#include <cstdint>
#include <memory>
#include <string>
#include <vector>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/lang_scoped.hpp>
#include <bucle/langs/bubas/ast/accept_hook.hpp>

namespace bucle::langs::bubas::ast {

class IdentifierASTNode : public ::bucle::ast::ReflectableASTNode<IdentifierASTNode> {
    std::string identifier;
    std::string role;
    std::unique_ptr<::bucle::ast::BaseASTNode> TYPE;
public:
    IdentifierASTNode() : identifier(""), role(""), TYPE(nullptr) {}
    IdentifierASTNode(const std::string& identifier, const std::string& role, std::unique_ptr<::bucle::ast::BaseASTNode> TYPE);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_identifier() const noexcept { return identifier; }
    const std::string& get_role() const noexcept { return role; }
    const ::bucle::ast::BaseASTNode* get_TYPE() const noexcept { return TYPE.get(); }

    BUBAS_ACCEPT()
};

class NumberASTNode : public ::bucle::ast::ReflectableASTNode<NumberASTNode> {
    double value;
    std::string text;
public:
    NumberASTNode() : value(0.0), text("") {}
    NumberASTNode(double value, const std::string& text);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    double get_value() const noexcept { return value; }
    const std::string& get_text() const noexcept { return text; }

    BUBAS_ACCEPT()
};

class StringASTNode : public ::bucle::ast::ReflectableASTNode<StringASTNode> {
    std::string text;
public:
    StringASTNode() : text("") {}
    explicit StringASTNode(const std::string& text);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_text() const noexcept { return text; }

    BUBAS_ACCEPT()
};

class StringTypeASTNode : public ::bucle::ast::ReflectableASTNode<StringTypeASTNode> {
public:
    StringTypeASTNode() {}
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);


    BUBAS_ACCEPT()
};

class NumericTypeASTNode : public ::bucle::ast::ReflectableASTNode<NumericTypeASTNode> {
public:
    NumericTypeASTNode() {}
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);


    BUBAS_ACCEPT()
};

class RandomNumberASTNode : public ::bucle::ast::ReflectableASTNode<RandomNumberASTNode> {
public:
    RandomNumberASTNode() {}
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);


    BUBAS_ACCEPT()
};

class TimerASTNode : public ::bucle::ast::ReflectableASTNode<TimerASTNode> {
public:
    TimerASTNode() {}
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);


    BUBAS_ACCEPT()
};

class TicksASTNode : public ::bucle::ast::ReflectableASTNode<TicksASTNode> {
public:
    TicksASTNode() {}
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);


    BUBAS_ACCEPT()
};

class MillisecondsASTNode : public ::bucle::ast::ReflectableASTNode<MillisecondsASTNode> {
public:
    MillisecondsASTNode() {}
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);


    BUBAS_ACCEPT()
};

class CommandCountASTNode : public ::bucle::ast::ReflectableASTNode<CommandCountASTNode> {
public:
    CommandCountASTNode() {}
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);


    BUBAS_ACCEPT()
};

class ArrayAccessASTNode : public ::bucle::ast::ReflectableASTNode<ArrayAccessASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> ARRAY_VAR;
    std::unique_ptr<::bucle::ast::BaseASTNode> INDEX;
    std::string role;
public:
    ArrayAccessASTNode() : ARRAY_VAR(nullptr), INDEX(nullptr), role("") {}
    ArrayAccessASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> ARRAY_VAR, std::unique_ptr<::bucle::ast::BaseASTNode> INDEX, const std::string& role);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_ARRAY_VAR() const noexcept { return ARRAY_VAR.get(); }
    const ::bucle::ast::BaseASTNode* get_INDEX() const noexcept { return INDEX.get(); }
    const std::string& get_role() const noexcept { return role; }

    BUBAS_ACCEPT()
};

class LineNumberASTNode : public ::bucle::ast::ReflectableASTNode<LineNumberASTNode> {
    double value;
    std::string text;
public:
    LineNumberASTNode() : value(0.0), text("") {}
    LineNumberASTNode(double value, const std::string& text);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    double get_value() const noexcept { return value; }
    const std::string& get_text() const noexcept { return text; }

    BUBAS_ACCEPT()
};

class SequenceItemASTNode : public ::bucle::ast::ReflectableASTNode<SequenceItemASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> ITEM;
    std::unique_ptr<::bucle::ast::BaseASTNode> NEXT;
public:
    SequenceItemASTNode() : ITEM(nullptr), NEXT(nullptr) {}
    SequenceItemASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> ITEM, std::unique_ptr<::bucle::ast::BaseASTNode> NEXT);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_ITEM() const noexcept { return ITEM.get(); }
    const ::bucle::ast::BaseASTNode* get_NEXT() const noexcept { return NEXT.get(); }

    BUBAS_ACCEPT()
};

void registerValuesNodes(::bucle::ast::LangRegistrar* reg);

} // namespace bucle::langs::bubas::ast

#endif // LANGUAGES_BUBAS_AST_INCLUDE_BUCLE_LANGS_BUBAS_AST_BUBAS_VALUES_HPP
