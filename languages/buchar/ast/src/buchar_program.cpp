// =============================================
// File: languages\buchar\ast\src\buchar_program.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/ast/buchar_program.hpp>
#include <bucle/compiler/frontend/ast/ast_registry.hpp>

#include <charconv>
#include <cstdlib>
#include <memory>
#include <string>
#include <utility>

namespace bucle::langs::buchar::ast {

ProgramASTNode::ProgramASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> DECLS)
    : DECLS(std::move(DECLS)) {}

void ProgramASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "DECLS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ProgramASTNode*>(obj)->DECLS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ProgramASTNode*>(obj)->DECLS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

UsesDeclarationASTNode::UsesDeclarationASTNode(const std::string& module_name, const std::string& alias)
    : module_name(module_name), alias(alias) {}

void UsesDeclarationASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "module_name",
        [](void* obj, const std::string& txt) {
            static_cast<UsesDeclarationASTNode*>(obj)->module_name = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<UsesDeclarationASTNode*>(obj)->module_name;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<UsesDeclarationASTNode*>(obj)->module_name = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<UsesDeclarationASTNode*>(obj)->module_name;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

    _fields.push_back({
        "alias",
        [](void* obj, const std::string& txt) {
            static_cast<UsesDeclarationASTNode*>(obj)->alias = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<UsesDeclarationASTNode*>(obj)->alias;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<UsesDeclarationASTNode*>(obj)->alias = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<UsesDeclarationASTNode*>(obj)->alias;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

}

ModuleDeclarationASTNode::ModuleDeclarationASTNode(const std::string& name)
    : name(name) {}

void ModuleDeclarationASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "name",
        [](void* obj, const std::string& txt) {
            static_cast<ModuleDeclarationASTNode*>(obj)->name = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<ModuleDeclarationASTNode*>(obj)->name;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<ModuleDeclarationASTNode*>(obj)->name = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<ModuleDeclarationASTNode*>(obj)->name;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

}

InitializationBlockASTNode::InitializationBlockASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> BODY)
    : BODY(std::move(BODY)) {}

void InitializationBlockASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "BODY",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<InitializationBlockASTNode*>(obj)->BODY;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<InitializationBlockASTNode*>(obj)->BODY;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

FinalizationBlockASTNode::FinalizationBlockASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> BODY)
    : BODY(std::move(BODY)) {}

void FinalizationBlockASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "BODY",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<FinalizationBlockASTNode*>(obj)->BODY;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<FinalizationBlockASTNode*>(obj)->BODY;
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

void registerProgramNodes(::bucle::ast::LangRegistrar* reg) {
    if (!reg) return;
    reg->add<ProgramASTNode>("ProgramASTNode");
    reg->add<UsesDeclarationASTNode>("UsesDeclarationASTNode");
    reg->add<ModuleDeclarationASTNode>("ModuleDeclarationASTNode");
    reg->add<InitializationBlockASTNode>("InitializationBlockASTNode");
    reg->add<FinalizationBlockASTNode>("FinalizationBlockASTNode");
    reg->add<SequenceItemASTNode>("SequenceItemASTNode");
}

} // namespace bucle::langs::buchar::ast
