// =============================================
// File: languages\buchar\ast\include\bucle\langs\buchar\ast\buchar_record_types.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_BUCHAR_RECORD_TYPES_HPP
#define LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_BUCHAR_RECORD_TYPES_HPP

#include <cstdint>
#include <memory>
#include <string>
#include <vector>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/lang_scoped.hpp>
#include <bucle/langs/buchar/ast/accept_hook.hpp>

namespace bucle::langs::buchar::ast {

class TypeDeclASTNode : public ::bucle::ast::ReflectableASTNode<TypeDeclASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> NAME;
    std::unique_ptr<::bucle::ast::BaseASTNode> BODY;
public:
    TypeDeclASTNode() : NAME(nullptr), BODY(nullptr) {}
    TypeDeclASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> NAME, std::unique_ptr<::bucle::ast::BaseASTNode> BODY);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_NAME() const noexcept { return NAME.get(); }
    const ::bucle::ast::BaseASTNode* get_BODY() const noexcept { return BODY.get(); }

    BUCHAR_ACCEPT()
};

class RecordTypeBodyASTNode : public ::bucle::ast::ReflectableASTNode<RecordTypeBodyASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> FIELDS;
public:
    RecordTypeBodyASTNode() : FIELDS(nullptr) {}
    explicit RecordTypeBodyASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> FIELDS);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_FIELDS() const noexcept { return FIELDS.get(); }

    BUCHAR_ACCEPT()
};

class EnumTypeASTNode : public ::bucle::ast::ReflectableASTNode<EnumTypeASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> VALUES;
public:
    EnumTypeASTNode() : VALUES(nullptr) {}
    explicit EnumTypeASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> VALUES);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_VALUES() const noexcept { return VALUES.get(); }

    BUCHAR_ACCEPT()
};

class EnumValueASTNode : public ::bucle::ast::ReflectableASTNode<EnumValueASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> IDENT;
public:
    EnumValueASTNode() : IDENT(nullptr) {}
    explicit EnumValueASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> IDENT);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_IDENT() const noexcept { return IDENT.get(); }

    BUCHAR_ACCEPT()
};

class FieldDeclASTNode : public ::bucle::ast::ReflectableASTNode<FieldDeclASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> NAME;
    std::unique_ptr<::bucle::ast::BaseASTNode> TYPE;
    std::unique_ptr<::bucle::ast::BaseASTNode> DEFAULT;
    std::unique_ptr<::bucle::ast::BaseASTNode> NEXT;
public:
    FieldDeclASTNode() : NAME(nullptr), TYPE(nullptr), DEFAULT(nullptr), NEXT(nullptr) {}
    FieldDeclASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> NAME, std::unique_ptr<::bucle::ast::BaseASTNode> TYPE, std::unique_ptr<::bucle::ast::BaseASTNode> DEFAULT, std::unique_ptr<::bucle::ast::BaseASTNode> NEXT);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_NAME() const noexcept { return NAME.get(); }
    const ::bucle::ast::BaseASTNode* get_TYPE() const noexcept { return TYPE.get(); }
    const ::bucle::ast::BaseASTNode* get_DEFAULT() const noexcept { return DEFAULT.get(); }
    const ::bucle::ast::BaseASTNode* get_NEXT() const noexcept { return NEXT.get(); }

    BUCHAR_ACCEPT()
};

void registerRecordTypeNodes(::bucle::ast::LangRegistrar* reg);

} // namespace bucle::langs::buchar::ast

#endif // LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_BUCHAR_RECORD_TYPES_HPP
