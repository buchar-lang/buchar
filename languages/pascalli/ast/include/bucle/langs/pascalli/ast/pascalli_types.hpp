// =============================================
// File: languages\pascalli\ast\include\bucle\langs\pascalli\ast\pascalli_types.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef LANGUAGES_PASCALLI_AST_INCLUDE_BUCLE_LANGS_PASCALLI_AST_PASCALLI_TYPES_HPP
#define LANGUAGES_PASCALLI_AST_INCLUDE_BUCLE_LANGS_PASCALLI_AST_PASCALLI_TYPES_HPP

#include <cstdint>
#include <memory>
#include <string>
#include <vector>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/lang_scoped.hpp>
#include <bucle/langs/pascalli/ast/accept_hook.hpp>

namespace bucle::langs::pascalli::ast {

class TypeSpecificationItemASTNode : public ::bucle::ast::ReflectableASTNode<TypeSpecificationItemASTNode> {
    std::string tname;
public:
    TypeSpecificationItemASTNode() : tname("") {}
    explicit TypeSpecificationItemASTNode(const std::string& tname);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_tname() const noexcept { return tname; }

    PASCALLI_ACCEPT()
};

class FixedStringTypeASTNode : public ::bucle::ast::ReflectableASTNode<FixedStringTypeASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> CAPACITY;
public:
    FixedStringTypeASTNode() : CAPACITY(nullptr) {}
    explicit FixedStringTypeASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> CAPACITY);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_CAPACITY() const noexcept { return CAPACITY.get(); }

    PASCALLI_ACCEPT()
};

class ArrayTypeSpecificationASTNode : public ::bucle::ast::ReflectableASTNode<ArrayTypeSpecificationASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> LOW;
    std::unique_ptr<::bucle::ast::BaseASTNode> HIGH;
    std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE;
public:
    ArrayTypeSpecificationASTNode() : LOW(nullptr), HIGH(nullptr), ELEMENT_TYPE(nullptr) {}
    ArrayTypeSpecificationASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> LOW, std::unique_ptr<::bucle::ast::BaseASTNode> HIGH, std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_LOW() const noexcept { return LOW.get(); }
    const ::bucle::ast::BaseASTNode* get_HIGH() const noexcept { return HIGH.get(); }
    const ::bucle::ast::BaseASTNode* get_ELEMENT_TYPE() const noexcept { return ELEMENT_TYPE.get(); }

    PASCALLI_ACCEPT()
};

class TypeAliasDeclarationItemASTNode : public ::bucle::ast::ReflectableASTNode<TypeAliasDeclarationItemASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> IDENT;
    std::unique_ptr<::bucle::ast::BaseASTNode> TYPE;
public:
    TypeAliasDeclarationItemASTNode() : IDENT(nullptr), TYPE(nullptr) {}
    TypeAliasDeclarationItemASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> IDENT, std::unique_ptr<::bucle::ast::BaseASTNode> TYPE);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_IDENT() const noexcept { return IDENT.get(); }
    const ::bucle::ast::BaseASTNode* get_TYPE() const noexcept { return TYPE.get(); }

    PASCALLI_ACCEPT()
};

class TypeAliasDeclarationBlockASTNode : public ::bucle::ast::ReflectableASTNode<TypeAliasDeclarationBlockASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> ALIASES;
public:
    TypeAliasDeclarationBlockASTNode() : ALIASES(nullptr) {}
    explicit TypeAliasDeclarationBlockASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> ALIASES);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_ALIASES() const noexcept { return ALIASES.get(); }

    PASCALLI_ACCEPT()
};

class RecordTypeSpecificationASTNode : public ::bucle::ast::ReflectableASTNode<RecordTypeSpecificationASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> FIELDS;
public:
    RecordTypeSpecificationASTNode() : FIELDS(nullptr) {}
    explicit RecordTypeSpecificationASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> FIELDS);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_FIELDS() const noexcept { return FIELDS.get(); }

    PASCALLI_ACCEPT()
};

class FieldDeclarationItemASTNode : public ::bucle::ast::ReflectableASTNode<FieldDeclarationItemASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> IDENT;
    std::unique_ptr<::bucle::ast::BaseASTNode> TYPE;
public:
    FieldDeclarationItemASTNode() : IDENT(nullptr), TYPE(nullptr) {}
    FieldDeclarationItemASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> IDENT, std::unique_ptr<::bucle::ast::BaseASTNode> TYPE);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_IDENT() const noexcept { return IDENT.get(); }
    const ::bucle::ast::BaseASTNode* get_TYPE() const noexcept { return TYPE.get(); }

    PASCALLI_ACCEPT()
};

class PointerTypeASTNode : public ::bucle::ast::ReflectableASTNode<PointerTypeASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE;
public:
    PointerTypeASTNode() : ELEMENT_TYPE(nullptr) {}
    explicit PointerTypeASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_ELEMENT_TYPE() const noexcept { return ELEMENT_TYPE.get(); }

    PASCALLI_ACCEPT()
};

class EnumTypeASTNode : public ::bucle::ast::ReflectableASTNode<EnumTypeASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> VALUES;
public:
    EnumTypeASTNode() : VALUES(nullptr) {}
    explicit EnumTypeASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> VALUES);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_VALUES() const noexcept { return VALUES.get(); }

    PASCALLI_ACCEPT()
};

class EnumValueASTNode : public ::bucle::ast::ReflectableASTNode<EnumValueASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> IDENT;
public:
    EnumValueASTNode() : IDENT(nullptr) {}
    explicit EnumValueASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> IDENT);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_IDENT() const noexcept { return IDENT.get(); }

    PASCALLI_ACCEPT()
};

class SubrangeTypeASTNode : public ::bucle::ast::ReflectableASTNode<SubrangeTypeASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> LOW;
    std::unique_ptr<::bucle::ast::BaseASTNode> HIGH;
public:
    SubrangeTypeASTNode() : LOW(nullptr), HIGH(nullptr) {}
    SubrangeTypeASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> LOW, std::unique_ptr<::bucle::ast::BaseASTNode> HIGH);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_LOW() const noexcept { return LOW.get(); }
    const ::bucle::ast::BaseASTNode* get_HIGH() const noexcept { return HIGH.get(); }

    PASCALLI_ACCEPT()
};

class ProcedureTypeSpecASTNode : public ::bucle::ast::ReflectableASTNode<ProcedureTypeSpecASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> PARAMETERS;
public:
    ProcedureTypeSpecASTNode() : PARAMETERS(nullptr) {}
    explicit ProcedureTypeSpecASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> PARAMETERS);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_PARAMETERS() const noexcept { return PARAMETERS.get(); }

    PASCALLI_ACCEPT()
};

class FunctionTypeSpecASTNode : public ::bucle::ast::ReflectableASTNode<FunctionTypeSpecASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> PARAMETERS;
    std::unique_ptr<::bucle::ast::BaseASTNode> RETURN_TYPE;
public:
    FunctionTypeSpecASTNode() : PARAMETERS(nullptr), RETURN_TYPE(nullptr) {}
    FunctionTypeSpecASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> PARAMETERS, std::unique_ptr<::bucle::ast::BaseASTNode> RETURN_TYPE);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_PARAMETERS() const noexcept { return PARAMETERS.get(); }
    const ::bucle::ast::BaseASTNode* get_RETURN_TYPE() const noexcept { return RETURN_TYPE.get(); }

    PASCALLI_ACCEPT()
};

class SetTypeSpecASTNode : public ::bucle::ast::ReflectableASTNode<SetTypeSpecASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE;
public:
    SetTypeSpecASTNode() : ELEMENT_TYPE(nullptr) {}
    explicit SetTypeSpecASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_ELEMENT_TYPE() const noexcept { return ELEMENT_TYPE.get(); }

    PASCALLI_ACCEPT()
};

class SetLiteralASTNode : public ::bucle::ast::ReflectableASTNode<SetLiteralASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENTS;
public:
    SetLiteralASTNode() : ELEMENTS(nullptr) {}
    explicit SetLiteralASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENTS);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_ELEMENTS() const noexcept { return ELEMENTS.get(); }

    PASCALLI_ACCEPT()
};

class SetElementRangeASTNode : public ::bucle::ast::ReflectableASTNode<SetElementRangeASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> LOW;
    std::unique_ptr<::bucle::ast::BaseASTNode> HIGH;
public:
    SetElementRangeASTNode() : LOW(nullptr), HIGH(nullptr) {}
    SetElementRangeASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> LOW, std::unique_ptr<::bucle::ast::BaseASTNode> HIGH);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_LOW() const noexcept { return LOW.get(); }
    const ::bucle::ast::BaseASTNode* get_HIGH() const noexcept { return HIGH.get(); }

    PASCALLI_ACCEPT()
};

void registerTypesNodes(::bucle::ast::LangRegistrar* reg);

} // namespace bucle::langs::pascalli::ast

#endif // LANGUAGES_PASCALLI_AST_INCLUDE_BUCLE_LANGS_PASCALLI_AST_PASCALLI_TYPES_HPP
