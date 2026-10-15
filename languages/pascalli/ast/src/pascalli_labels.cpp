// =============================================
// File: languages\pascalli\ast\src\pascalli_labels.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/ast/pascalli_labels.hpp>
#include <bucle/compiler/frontend/ast/ast_registry.hpp>

#include <charconv>
#include <cstdlib>
#include <memory>
#include <string>
#include <utility>

namespace bucle::langs::pascalli::ast {

LabelDeclarationBlockASTNode::LabelDeclarationBlockASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> LABELS)
    : LABELS(std::move(LABELS)) {}

void LabelDeclarationBlockASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "LABELS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<LabelDeclarationBlockASTNode*>(obj)->LABELS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<LabelDeclarationBlockASTNode*>(obj)->LABELS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

LabelEntryPointASTNode::LabelEntryPointASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> LABEL, std::unique_ptr<::bucle::ast::BaseASTNode> STATEMENT)
    : LABEL(std::move(LABEL)), STATEMENT(std::move(STATEMENT)) {}

void LabelEntryPointASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "LABEL",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<LabelEntryPointASTNode*>(obj)->LABEL;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<LabelEntryPointASTNode*>(obj)->LABEL;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "STATEMENT",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<LabelEntryPointASTNode*>(obj)->STATEMENT;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<LabelEntryPointASTNode*>(obj)->STATEMENT;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

void registerLabelNodes(::bucle::ast::LangRegistrar* reg) {
    if (!reg) return;
    reg->add<LabelDeclarationBlockASTNode>("LabelDeclarationBlockASTNode");
    reg->add<LabelEntryPointASTNode>("LabelEntryPointASTNode");
}

} // namespace bucle::langs::pascalli::ast
