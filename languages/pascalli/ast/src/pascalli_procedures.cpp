// =============================================
// File: languages\pascalli\ast\src\pascalli_procedures.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include <buchar/langs/pascalli/ast/pascalli_procedures.hpp>
#include <buchar/ast/ast_registry.hpp>
#include <algorithm>
#include <cstdlib>
#include <memory>

namespace buchar::langs::pascalli::ast {

// ---------------------------------------------------------------------    
// ProcedureDeclarationASTNode
// ---------------------------------------------------------------------    

ProcedureDeclarationASTNode::ProcedureDeclarationASTNode(std::unique_ptr<BaseASTNode> ident, std::unique_ptr<BaseASTNode> parameters)
    : IDENT(std::move(ident)), PARAMETERS(std::move(parameters)) {}

void ProcedureDeclarationASTNode::initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields) {
    // IDENT (child)
    _fields.push_back({
        "IDENT",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ProcedureDeclarationASTNode*>(obj)->IDENT;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ProcedureDeclarationASTNode*>(obj)->IDENT;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::buchar::ast::FieldRole::Child;

    // PARAMETERS (child)
    _fields.push_back({
        "PARAMETERS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ProcedureDeclarationASTNode*>(obj)->PARAMETERS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ProcedureDeclarationASTNode*>(obj)->PARAMETERS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::buchar::ast::FieldRole::Child;
}

// ---------------------------------------------------------------------    
// FunctionDeclarationASTNode
// ---------------------------------------------------------------------    

FunctionDeclarationASTNode::FunctionDeclarationASTNode(std::unique_ptr<BaseASTNode> ident, std::unique_ptr<BaseASTNode> parameters, std::unique_ptr<BaseASTNode> returnType)
    : IDENT(std::move(ident)), PARAMETERS(std::move(parameters)), RETURNTYPE(std::move(returnType)) {}

void FunctionDeclarationASTNode::initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields) {
    // IDENT (child)
    _fields.push_back({
        "IDENT",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<FunctionDeclarationASTNode*>(obj)->IDENT;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<FunctionDeclarationASTNode*>(obj)->IDENT;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::buchar::ast::FieldRole::Child;

    // PARAMETERS (child)
    _fields.push_back({
        "PARAMETERS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<FunctionDeclarationASTNode*>(obj)->PARAMETERS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<FunctionDeclarationASTNode*>(obj)->PARAMETERS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::buchar::ast::FieldRole::Child;

    // RETURNTYPE (child)
    _fields.push_back({
        "RETURNTYPE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<FunctionDeclarationASTNode*>(obj)->RETURNTYPE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<FunctionDeclarationASTNode*>(obj)->RETURNTYPE;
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

void registerProceduresNodes(::buchar::ast::LangRegistrar* reg) {
    if (reg) {
        reg->add<ProcedureDeclarationASTNode>("ProcedureDeclarationASTNode");
        reg->add<FunctionDeclarationASTNode>("FunctionDeclarationASTNode");
    }
}

} // namespace buchar::langs::pascalli::ast
