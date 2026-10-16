// =============================================
// File: languages\pascalli\ast\src\pascalli_parameters.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/ast/pascalli_parameters.hpp>
#include <bucle/compiler/frontend/ast/ast_registry.hpp>

#include <charconv>
#include <cstdlib>
#include <memory>
#include <string>
#include <utility>

namespace bucle::langs::pascalli::ast {

ParamDeclarationItemASTNode::ParamDeclarationItemASTNode(const std::string& mode, std::unique_ptr<::bucle::ast::BaseASTNode> IDENTIFIERS, std::unique_ptr<::bucle::ast::BaseASTNode> TYPE)
    : mode(mode), IDENTIFIERS(std::move(IDENTIFIERS)), TYPE(std::move(TYPE)) {}

void ParamDeclarationItemASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "mode",
        [](void* obj, const std::string& txt) {
            static_cast<ParamDeclarationItemASTNode*>(obj)->mode = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<ParamDeclarationItemASTNode*>(obj)->mode;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<ParamDeclarationItemASTNode*>(obj)->mode = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<ParamDeclarationItemASTNode*>(obj)->mode;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

    _fields.push_back({
        "IDENTIFIERS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ParamDeclarationItemASTNode*>(obj)->IDENTIFIERS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ParamDeclarationItemASTNode*>(obj)->IDENTIFIERS;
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
            auto& fieldPtr = static_cast<ParamDeclarationItemASTNode*>(obj)->TYPE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ParamDeclarationItemASTNode*>(obj)->TYPE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

ParamDeclarationBlockASTNode::ParamDeclarationBlockASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> PARAMETERS)
    : PARAMETERS(std::move(PARAMETERS)) {}

void ParamDeclarationBlockASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "PARAMETERS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ParamDeclarationBlockASTNode*>(obj)->PARAMETERS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ParamDeclarationBlockASTNode*>(obj)->PARAMETERS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

void registerParametersNodes(::bucle::ast::LangRegistrar* reg) {
    if (!reg) return;
    reg->add<ParamDeclarationItemASTNode>("ParamDeclarationItemASTNode");
    reg->add<ParamDeclarationBlockASTNode>("ParamDeclarationBlockASTNode");
}

} // namespace bucle::langs::pascalli::ast
