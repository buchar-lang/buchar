// =============================================
// File: languages\pascalli\ast\src\pascalli_declarations.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include <buchar/langs/pascalli/ast/pascalli_declarations.hpp>
#include <buchar/ast/ast_registry.hpp>
#include <algorithm>
#include <cstdlib>
#include <memory>

namespace buchar::langs::pascalli::ast {

// -----------------------------------------------------------------------------
// ProgramDeclarationASTNode AST
// -----------------------------------------------------------------------------

ProgramDeclarationASTNode::ProgramDeclarationASTNode(std::unique_ptr<BaseASTNode> name)
    : NAME(std::move(name)) {}

void ProgramDeclarationASTNode::initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields) {
    // NAME (child)
    _fields.push_back({
        "NAME",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ProgramDeclarationASTNode*>(obj)->NAME;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ProgramDeclarationASTNode*>(obj)->NAME;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::buchar::ast::FieldRole::Child;
}

// ---------------------------------------------------------------------    
// SequenceItemASTNode
// ---------------------------------------------------------------------    

SequenceItemASTNode::SequenceItemASTNode(std::unique_ptr<BaseASTNode> item, std::unique_ptr<BaseASTNode> next)
    : ITEM(std::move(item)), NEXT(std::move(next)) {}

void SequenceItemASTNode::initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields) {
    // ITEM (child)
    _fields.push_back({
        "ITEM",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<SequenceItemASTNode*>(obj)->ITEM;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SequenceItemASTNode*>(obj)->ITEM;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::buchar::ast::FieldRole::Child;

    // NEXT (child)
    _fields.push_back({
        "NEXT",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<SequenceItemASTNode*>(obj)->NEXT;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SequenceItemASTNode*>(obj)->NEXT;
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

void registerDeclarationsNodes(::buchar::ast::LangRegistrar* reg) {
    if (reg) {
        reg->add<ProgramDeclarationASTNode>("ProgramDeclarationASTNode");
        reg->add<SequenceItemASTNode>("SequenceItemASTNode");
    }
}

} // namespace buchar::langs::pascalli::ast


