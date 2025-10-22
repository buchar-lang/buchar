// =============================================
// File: languages\pascalli\ast\src\pascalli_constants.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include <buchar/langs/pascalli/ast/pascalli_constants.hpp>
#include <buchar/ast/ast_registry.hpp>
#include <algorithm>
#include <cstdlib>
#include <memory>

namespace buchar::langs::pascalli::ast {

// ---------------------------------------------------------------------    
// ConstDeclarationItemASTNode
// ---------------------------------------------------------------------    

ConstDeclarationItemASTNode::ConstDeclarationItemASTNode(std::unique_ptr<BaseASTNode> ident, std::unique_ptr<BaseASTNode> val)
    : IDENT(std::move(ident)), VALUE(std::move(val)) {}

void ConstDeclarationItemASTNode::initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields) {
    // IDENT (child)
    _fields.push_back({
        "IDENT",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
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
    _fields.back().role = ::buchar::ast::FieldRole::Child;

    // VALUE (child)
    _fields.push_back({
        "VALUE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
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
    _fields.back().role = ::buchar::ast::FieldRole::Child;
}

// ---------------------------------------------------------------------    
// ConstDeclarationBlockASTNode
// ---------------------------------------------------------------------    

ConstDeclarationBlockASTNode::ConstDeclarationBlockASTNode(std::unique_ptr<BaseASTNode> constants)
    : CONSTANTS(std::move(constants)) {}

void ConstDeclarationBlockASTNode::initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields) {
    // CONSTANTS (child)
    _fields.push_back({
        "CONSTANTS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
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
    _fields.back().role = ::buchar::ast::FieldRole::Child;
}

// ---------------------------------------------------------------------    
// --- Registration helpers ---
// ---------------------------------------------------------------------    

void registerConstantsNodes(::buchar::ast::LangRegistrar* reg) {
    if (reg) {
        reg->add<ConstDeclarationItemASTNode>("ConstDeclarationItemASTNode");
        reg->add<ConstDeclarationBlockASTNode>("ConstDeclarationBlockASTNode");
    }
}

} // namespace buchar::langs::buchar::ast
