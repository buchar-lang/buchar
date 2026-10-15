// =============================================
// File: languages\pascalli\ast\src\pascalli_constants.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/ast/pascalli_constants.hpp>
#include <bucle/compiler/frontend/ast/ast_registry.hpp>

#include <charconv>
#include <cstdlib>
#include <memory>
#include <string>
#include <utility>

namespace bucle::langs::pascalli::ast {

ConstDeclarationItemASTNode::ConstDeclarationItemASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> IDENT, std::unique_ptr<::bucle::ast::BaseASTNode> VALUE)
    : IDENT(std::move(IDENT)), VALUE(std::move(VALUE)) {}

void ConstDeclarationItemASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "IDENT",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ConstDeclarationItemASTNode*>(obj)->IDENT;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ConstDeclarationItemASTNode*>(obj)->IDENT;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "VALUE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ConstDeclarationItemASTNode*>(obj)->VALUE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ConstDeclarationItemASTNode*>(obj)->VALUE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

ConstDeclarationBlockASTNode::ConstDeclarationBlockASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> CONSTANTS)
    : CONSTANTS(std::move(CONSTANTS)) {}

void ConstDeclarationBlockASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "CONSTANTS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ConstDeclarationBlockASTNode*>(obj)->CONSTANTS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ConstDeclarationBlockASTNode*>(obj)->CONSTANTS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

void registerConstantsNodes(::bucle::ast::LangRegistrar* reg) {
    if (!reg) return;
    reg->add<ConstDeclarationItemASTNode>("ConstDeclarationItemASTNode");
    reg->add<ConstDeclarationBlockASTNode>("ConstDeclarationBlockASTNode");
}

} // namespace bucle::langs::pascalli::ast
