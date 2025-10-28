// =============================================
// File: languages\pascalli\ast\src\pascalli_variables.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/ast/pascalli_variables.hpp>
#include <bucle/ast/ast_registry.hpp>
#include <algorithm>
#include <cstdlib>
#include <memory>

namespace bucle::langs::pascalli::ast {

// ---------------------------------------------------------------------    
// VarDeclarationItemASTNode
// ---------------------------------------------------------------------    

VarDeclarationItemASTNode::VarDeclarationItemASTNode(std::unique_ptr<BaseASTNode> ident, std::unique_ptr<BaseASTNode> type)
    : IDENTIFIERS(std::move(ident)), TYPE(std::move(type)) {}

void VarDeclarationItemASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    // IDENTIFIERS (child)
    _fields.push_back({
        "IDENTIFIERS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<VarDeclarationItemASTNode*>(obj)->IDENTIFIERS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<VarDeclarationItemASTNode*>(obj)->IDENTIFIERS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    // TYPE (child)
    _fields.push_back({
        "TYPE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<VarDeclarationItemASTNode*>(obj)->TYPE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<VarDeclarationItemASTNode*>(obj)->TYPE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;
}

// ---------------------------------------------------------------------    
// VarDeclarationBlockASTNode
// ---------------------------------------------------------------------    

VarDeclarationBlockASTNode::VarDeclarationBlockASTNode(std::unique_ptr<BaseASTNode> variables)
    : VARIABLES(std::move(variables)) {}

void VarDeclarationBlockASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    // VARIABLES (child)
    _fields.push_back({
        "VARIABLES",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<VarDeclarationBlockASTNode*>(obj)->VARIABLES;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<VarDeclarationBlockASTNode*>(obj)->VARIABLES;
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

void registerVariablesNodes(::bucle::ast::LangRegistrar* reg) {
    if (reg) {
        reg->add<VarDeclarationItemASTNode>("VarDeclarationItemASTNode");
        reg->add<VarDeclarationBlockASTNode>("VarDeclarationBlockASTNode");
    }
}

} // namespace bucle::langs::pascalli::ast
