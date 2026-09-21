// =============================================
// File: languages\buchar\ast\src\buchar_record_types.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/ast/buchar_record_types.hpp>
#include <bucle/compiler/frontend/ast/ast_registry.hpp>

#include <charconv>
#include <cstdlib>
#include <memory>
#include <string>
#include <utility>

namespace bucle::langs::buchar::ast {

TypeDeclASTNode::TypeDeclASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> NAME, std::unique_ptr<::bucle::ast::BaseASTNode> BODY)
    : NAME(std::move(NAME)), BODY(std::move(BODY)) {}

void TypeDeclASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "NAME",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<TypeDeclASTNode*>(obj)->NAME;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<TypeDeclASTNode*>(obj)->NAME;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "BODY",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<TypeDeclASTNode*>(obj)->BODY;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<TypeDeclASTNode*>(obj)->BODY;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

RecordTypeBodyASTNode::RecordTypeBodyASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> FIELDS)
    : FIELDS(std::move(FIELDS)) {}

void RecordTypeBodyASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "FIELDS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<RecordTypeBodyASTNode*>(obj)->FIELDS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<RecordTypeBodyASTNode*>(obj)->FIELDS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

EnumTypeASTNode::EnumTypeASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> VALUES)
    : VALUES(std::move(VALUES)) {}

void EnumTypeASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "VALUES",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<EnumTypeASTNode*>(obj)->VALUES;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<EnumTypeASTNode*>(obj)->VALUES;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

EnumValueASTNode::EnumValueASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> IDENT)
    : IDENT(std::move(IDENT)) {}

void EnumValueASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "IDENT",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<EnumValueASTNode*>(obj)->IDENT;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<EnumValueASTNode*>(obj)->IDENT;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

FieldDeclASTNode::FieldDeclASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> NAME, std::unique_ptr<::bucle::ast::BaseASTNode> TYPE, std::unique_ptr<::bucle::ast::BaseASTNode> DEFAULT, std::unique_ptr<::bucle::ast::BaseASTNode> NEXT)
    : NAME(std::move(NAME)), TYPE(std::move(TYPE)), DEFAULT(std::move(DEFAULT)), NEXT(std::move(NEXT)) {}

void FieldDeclASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "NAME",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<FieldDeclASTNode*>(obj)->NAME;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<FieldDeclASTNode*>(obj)->NAME;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "TYPE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<FieldDeclASTNode*>(obj)->TYPE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<FieldDeclASTNode*>(obj)->TYPE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "DEFAULT",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<FieldDeclASTNode*>(obj)->DEFAULT;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<FieldDeclASTNode*>(obj)->DEFAULT;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "NEXT",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<FieldDeclASTNode*>(obj)->NEXT;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<FieldDeclASTNode*>(obj)->NEXT;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

void registerRecordTypeNodes(::bucle::ast::LangRegistrar* reg) {
    if (!reg) return;
    reg->add<TypeDeclASTNode>("TypeDeclASTNode");
    reg->add<RecordTypeBodyASTNode>("RecordTypeBodyASTNode");
    reg->add<EnumTypeASTNode>("EnumTypeASTNode");
    reg->add<EnumValueASTNode>("EnumValueASTNode");
    reg->add<FieldDeclASTNode>("FieldDeclASTNode");
}

} // namespace bucle::langs::buchar::ast
