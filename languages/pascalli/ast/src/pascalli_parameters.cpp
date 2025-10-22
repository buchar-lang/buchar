// =============================================
// File: languages\pascalli\ast\src\pascalli_parameters.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include <buchar/langs/pascalli/ast/pascalli_parameters.hpp>
#include <buchar/ast/ast_registry.hpp>
#include <algorithm>
#include <cstdlib>
#include <memory>

namespace buchar::langs::pascalli::ast {

// ---------------------------------------------------------------------    
// ParamDeclarationItemASTNode
// ---------------------------------------------------------------------    

ParamDeclarationItemASTNode::ParamDeclarationItemASTNode(std::unique_ptr<BaseASTNode> ident, std::unique_ptr<BaseASTNode> type)
    : IDENTIFIERS(std::move(ident)), TYPE(std::move(type)) {}

void ParamDeclarationItemASTNode::initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields) {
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
    _fields.back().role = ::buchar::ast::FieldRole::Child;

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
    _fields.back().role = ::buchar::ast::FieldRole::Child;
}

// ---------------------------------------------------------------------    
// ParamDeclarationBlockASTNode
// ---------------------------------------------------------------------    

ParamDeclarationBlockASTNode::ParamDeclarationBlockASTNode(std::unique_ptr<BaseASTNode> parameters)
    : PARAMETERS(std::move(parameters)) {}

void ParamDeclarationBlockASTNode::initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields) {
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
    _fields.back().role = ::buchar::ast::FieldRole::Child;
}

// ---------------------------------------------------------------------    
// --- Registration helpers ---
// ---------------------------------------------------------------------    

void registerParametersNodes(::buchar::ast::LangRegistrar* reg) {
    if (reg) {
        reg->add<ParamDeclarationItemASTNode>("ParamDeclarationItemASTNode");
        reg->add<ParamDeclarationBlockASTNode>("ParamDeclarationBlockASTNode");
    }
}

} // namespace buchar::langs::pascalli::ast
