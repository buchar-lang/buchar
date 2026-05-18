// =============================================
// File: languages\pascalli\ast\src\pascalli_declarations.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/ast/pascalli_declarations.hpp>
#include <bucle/compiler/frontend/ast/ast_registry.hpp>

#include <cstdlib>
#include <memory>
#include <string>
#include <utility>

namespace bucle::langs::pascalli::ast {

ProgramDeclarationASTNode::ProgramDeclarationASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> NAME, std::unique_ptr<::bucle::ast::BaseASTNode> USES, std::unique_ptr<::bucle::ast::BaseASTNode> DECLARATIONS, std::unique_ptr<::bucle::ast::BaseASTNode> MAIN)
    : NAME(std::move(NAME)), USES(std::move(USES)), DECLARATIONS(std::move(DECLARATIONS)), MAIN(std::move(MAIN)) {}

void ProgramDeclarationASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "NAME",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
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

    _fields.push_back({
        "USES",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ProgramDeclarationASTNode*>(obj)->USES;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ProgramDeclarationASTNode*>(obj)->USES;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "DECLARATIONS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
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

    _fields.push_back({
        "MAIN",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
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

SequenceItemASTNode::SequenceItemASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> ITEM, std::unique_ptr<::bucle::ast::BaseASTNode> NEXT)
    : ITEM(std::move(ITEM)), NEXT(std::move(NEXT)) {}

void SequenceItemASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "ITEM",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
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

    _fields.push_back({
        "NEXT",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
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

UsesClauseASTNode::UsesClauseASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> UNITS)
    : UNITS(std::move(UNITS)) {}

void UsesClauseASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "UNITS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<UsesClauseASTNode*>(obj)->UNITS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<UsesClauseASTNode*>(obj)->UNITS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

void registerDeclarationsNodes(::bucle::ast::LangRegistrar* reg) {
    if (!reg) return;
    reg->add<ProgramDeclarationASTNode>("ProgramDeclarationASTNode");
    reg->add<SequenceItemASTNode>("SequenceItemASTNode");
    reg->add<UsesClauseASTNode>("UsesClauseASTNode");
}

} // namespace bucle::langs::pascalli::ast
