// =============================================
// File: languages\pascalli\ast\src\pascalli_declarations.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/ast/pascalli_declarations.hpp>
#include <bucle/ast/ast_registry.hpp>
#include <algorithm>
#include <cstdlib>
#include <memory>

namespace bucle::langs::pascalli::ast {

// -----------------------------------------------------------------------------
// ProgramDeclarationASTNode AST
// -----------------------------------------------------------------------------

ProgramDeclarationASTNode::ProgramDeclarationASTNode(std::unique_ptr<BaseASTNode> name, 
                                                     std::unique_ptr<BaseASTNode> declarations,
                                                     std::unique_ptr<BaseASTNode> main)
    : NAME(std::move(name)), DECLARATIONS(std::move(declarations)), MAIN(std::move(main)) {}

void ProgramDeclarationASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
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
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    // DECLARATIONS (child)
    _fields.push_back({
        "DECLARATIONS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ProgramDeclarationASTNode*>(obj)->DECLARATIONS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ProgramDeclarationASTNode*>(obj)->DECLARATIONS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    // MAIN (child)
    _fields.push_back({
        "MAIN",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ProgramDeclarationASTNode*>(obj)->MAIN;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ProgramDeclarationASTNode*>(obj)->MAIN;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;
}

// ---------------------------------------------------------------------    
// SequenceItemASTNode
// ---------------------------------------------------------------------    

SequenceItemASTNode::SequenceItemASTNode(std::unique_ptr<BaseASTNode> item, std::unique_ptr<BaseASTNode> next)
    : ITEM(std::move(item)), NEXT(std::move(next)) {}

void SequenceItemASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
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
    _fields.back().role = ::bucle::ast::FieldRole::Child;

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
    _fields.back().role = ::bucle::ast::FieldRole::Child;
}


// ---------------------------------------------------------------------    
// --- Registration helpers ---
// ---------------------------------------------------------------------    

void registerDeclarationsNodes(::bucle::ast::LangRegistrar* reg) {
    if (reg) {
        reg->add<ProgramDeclarationASTNode>("ProgramDeclarationASTNode");
        reg->add<SequenceItemASTNode>("SequenceItemASTNode");
    }
}

} // namespace bucle::langs::pascalli::ast


