// =============================================
// File: languages\pascalli\ast\include\bucle\langs\pascalli\ast\pascalli_values.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef LANGUAGES_PASCALLI_AST_INCLUDE_BUCLE_LANGS_PASCALLI_AST_PASCALLI_VALUES_HPP
#define LANGUAGES_PASCALLI_AST_INCLUDE_BUCLE_LANGS_PASCALLI_AST_PASCALLI_VALUES_HPP

#include <cstdint>
#include <memory>
#include <string>
#include <vector>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/lang_scoped.hpp>
#include <bucle/langs/pascalli/ast/accept_hook.hpp>

namespace bucle::langs::pascalli::ast {

class IdentifierASTNode : public ::bucle::ast::ReflectableASTNode<IdentifierASTNode> {
    std::string identifier;
    std::string role;
public:
    IdentifierASTNode() : identifier(""), role("") {}
    IdentifierASTNode(const std::string& identifier, const std::string& role);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_identifier() const noexcept { return identifier; }
    const std::string& get_role() const noexcept { return role; }

    PASCALLI_ACCEPT()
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

    PASCALLI_ACCEPT()
};

class StringASTNode : public ::bucle::ast::ReflectableASTNode<StringASTNode> {
    std::string text;
public:
    StringASTNode() : text("") {}
    explicit StringASTNode(const std::string& text);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_text() const noexcept { return text; }

    PASCALLI_ACCEPT()
};

class BooleanASTNode : public ::bucle::ast::ReflectableASTNode<BooleanASTNode> {
    bool value;
public:
    BooleanASTNode() : value(false) {}
    explicit BooleanASTNode(bool value);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    bool get_value() const noexcept { return value; }

    PASCALLI_ACCEPT()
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

    PASCALLI_ACCEPT()
};

class FieldAccessASTNode : public ::bucle::ast::ReflectableASTNode<FieldAccessASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> RECORD_VAR;
    std::unique_ptr<::bucle::ast::BaseASTNode> FIELD_NAME;
    std::string role;
public:
    FieldAccessASTNode() : RECORD_VAR(nullptr), FIELD_NAME(nullptr), role("") {}
    FieldAccessASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> RECORD_VAR, std::unique_ptr<::bucle::ast::BaseASTNode> FIELD_NAME, const std::string& role);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_RECORD_VAR() const noexcept { return RECORD_VAR.get(); }
    const ::bucle::ast::BaseASTNode* get_FIELD_NAME() const noexcept { return FIELD_NAME.get(); }
    const std::string& get_role() const noexcept { return role; }

    PASCALLI_ACCEPT()
};

class DereferenceASTNode : public ::bucle::ast::ReflectableASTNode<DereferenceASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> POINTER;
    std::string role;
public:
    DereferenceASTNode() : POINTER(nullptr), role("") {}
    DereferenceASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> POINTER, const std::string& role);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_POINTER() const noexcept { return POINTER.get(); }
    const std::string& get_role() const noexcept { return role; }

    PASCALLI_ACCEPT()
};

class AddressOfASTNode : public ::bucle::ast::ReflectableASTNode<AddressOfASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> VARIABLE;
public:
    AddressOfASTNode() : VARIABLE(nullptr) {}
    explicit AddressOfASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> VARIABLE);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_VARIABLE() const noexcept { return VARIABLE.get(); }

    PASCALLI_ACCEPT()
};

class NilLiteralASTNode : public ::bucle::ast::ReflectableASTNode<NilLiteralASTNode> {
public:
    NilLiteralASTNode() {}
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);


    PASCALLI_ACCEPT()
};

void registerValuesNodes(::bucle::ast::LangRegistrar* reg);

} // namespace bucle::langs::pascalli::ast

#endif // LANGUAGES_PASCALLI_AST_INCLUDE_BUCLE_LANGS_PASCALLI_AST_PASCALLI_VALUES_HPP
