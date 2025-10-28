// =============================================
// File: languages\pascalli\ast\src\pascalli_parameters.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/ast/pascalli_parameters.hpp>
#include <bucle/ast/ast_registry.hpp>
#include <algorithm>
#include <cstdlib>
#include <memory>

namespace bucle::langs::pascalli::ast {

// ---------------------------------------------------------------------    
// ParamDeclarationItemASTNode
// ---------------------------------------------------------------------    

ParamDeclarationItemASTNode::ParamDeclarationItemASTNode(std::unique_ptr<BaseASTNode> ident, std::unique_ptr<BaseASTNode> type)
    : IDENTIFIERS(std::move(ident)), TYPE(std::move(type)) {}

void ParamDeclarationItemASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    // IDENTIFIERS (child)
    _fields.push_back({
        "IDENTIFIERS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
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

    // TYPE (child)
    _fields.push_back({
        "TYPE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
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

// ---------------------------------------------------------------------    
// ParamDeclarationBlockASTNode
// ---------------------------------------------------------------------    

ParamDeclarationBlockASTNode::ParamDeclarationBlockASTNode(std::unique_ptr<BaseASTNode> parameters)
    : PARAMETERS(std::move(parameters)) {}

void ParamDeclarationBlockASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    // PARAMETERS (child)
    _fields.push_back({
        "PARAMETERS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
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

// ---------------------------------------------------------------------    
// --- Registration helpers ---
// ---------------------------------------------------------------------    

void registerParametersNodes(::bucle::ast::LangRegistrar* reg) {
    if (reg) {
        reg->add<ParamDeclarationItemASTNode>("ParamDeclarationItemASTNode");
        reg->add<ParamDeclarationBlockASTNode>("ParamDeclarationBlockASTNode");
    }
}

} // namespace bucle::langs::pascalli::ast
