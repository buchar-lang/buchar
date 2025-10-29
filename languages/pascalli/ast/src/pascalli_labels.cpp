// =============================================
// File: languages\pascalli\ast\src\pascalli_labels.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/ast/pascalli_labels.hpp>
#include <bucle/ast/ast_registry.hpp>
#include <algorithm>
#include <cstdlib>
#include <memory>

namespace bucle::langs::pascalli::ast {

// ---------------------------------------------------------------------    
// LabelDeclarationBlockASTNode
// ---------------------------------------------------------------------    

LabelDeclarationBlockASTNode::LabelDeclarationBlockASTNode(std::unique_ptr<BaseASTNode> labels)
    : LABELS(std::move(labels)) {}

void LabelDeclarationBlockASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    // LABELS (child)
    _fields.push_back({
        "LABELS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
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

// ---------------------------------------------------------------------
// LabelEntryPointASTNode
// ---------------------------------------------------------------------

LabelEntryPointASTNode::LabelEntryPointASTNode(std::unique_ptr<BaseASTNode> label, std::unique_ptr<BaseASTNode> statement)
    : LABEL(std::move(label)), STATEMENT(std::move(statement)) {}

void LabelEntryPointASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    // LABELS (child)
    _fields.push_back({
        "LABEL",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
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

    // STATEMENT (child)
    _fields.push_back({
        "STATEMENT",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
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

// ---------------------------------------------------------------------    
// --- Registration helpers ---
// ---------------------------------------------------------------------    

void registerLabelNodes(::bucle::ast::LangRegistrar* reg) {
    if (reg) {
        reg->add<LabelDeclarationBlockASTNode>("LabelDeclarationBlockASTNode");
        reg->add<LabelEntryPointASTNode>("LabelEntryPointASTNode");
    }
}

} // namespace bucle::langs::bucle::ast
