// =============================================
// File: languages\pascalli\ast\src\pascalli_procedures.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/ast/pascalli_procedures.hpp>
#include <bucle/ast/ast_registry.hpp>
#include <algorithm>
#include <cstdlib>
#include <memory>

namespace bucle::langs::pascalli::ast {

// ---------------------------------------------------------------------    
// ProcedureDeclarationASTNode
// ---------------------------------------------------------------------    

ProcedureDeclarationASTNode::ProcedureDeclarationASTNode(std::unique_ptr<BaseASTNode> ident, std::unique_ptr<BaseASTNode> parameters, std::unique_ptr<BaseASTNode> implementation)
    : IDENT(std::move(ident)), PARAMETERS(std::move(parameters)), IMPLEMENTATION(std::move(implementation)) {}

void ProcedureDeclarationASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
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
    _fields.back().role = ::bucle::ast::FieldRole::Child;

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
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    // IMPLEMENTATION (child)
    _fields.push_back({
        "IMPLEMENTATION",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ProcedureDeclarationASTNode*>(obj)->IMPLEMENTATION;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ProcedureDeclarationASTNode*>(obj)->IMPLEMENTATION;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;
}

// ---------------------------------------------------------------------    
// FunctionDeclarationASTNode
// ---------------------------------------------------------------------    

FunctionDeclarationASTNode::FunctionDeclarationASTNode(std::unique_ptr<BaseASTNode> ident, std::unique_ptr<BaseASTNode> parameters, std::unique_ptr<BaseASTNode> returnType, std::unique_ptr<BaseASTNode> implementation)
    : IDENT(std::move(ident)), PARAMETERS(std::move(parameters)), RETURNTYPE(std::move(returnType)), IMPLEMENTATION(std::move(implementation)) {}

void FunctionDeclarationASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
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
    _fields.back().role = ::bucle::ast::FieldRole::Child;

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
    _fields.back().role = ::bucle::ast::FieldRole::Child;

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
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    // IMPLEMENTATION (child)
    _fields.push_back({
        "IMPLEMENTATION",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<FunctionDeclarationASTNode*>(obj)->IMPLEMENTATION;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<FunctionDeclarationASTNode*>(obj)->IMPLEMENTATION;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;
}

// ---------------------------------------------------------------------
// ProcedureCallStatementASTNode AST
// ---------------------------------------------------------------------
ProcedureCallStatementASTNode::ProcedureCallStatementASTNode(std::unique_ptr<BaseASTNode> callee, std::unique_ptr<BaseASTNode> args)
    : CALLEE(std::move(callee)), ARGUMENTS(std::move(args)) {}

void ProcedureCallStatementASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    // CALLEE (child)
    _fields.push_back({
        "CALLEE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ProcedureCallStatementASTNode*>(obj)->CALLEE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ProcedureCallStatementASTNode*>(obj)->CALLEE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    // ARGS (child)
    _fields.push_back({
        "ARGUMENTS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ProcedureCallStatementASTNode*>(obj)->ARGUMENTS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ProcedureCallStatementASTNode*>(obj)->ARGUMENTS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;
}

// ---------------------------------------------------------------------
// FunctionCallStatementASTNode AST
// ---------------------------------------------------------------------

FunctionCallASTNode::FunctionCallASTNode(std::unique_ptr<BaseASTNode> callee, std::unique_ptr<BaseASTNode> args)
    : CALLEE(std::move(callee)), ARGUMENTS(std::move(args)) {}

void FunctionCallASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    // CALLEE (child)
    _fields.push_back({
        "CALLEE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<FunctionCallASTNode*>(obj)->CALLEE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<FunctionCallASTNode*>(obj)->CALLEE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    // ARGS (child)
    _fields.push_back({
        "ARGUMENTS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<FunctionCallASTNode*>(obj)->ARGUMENTS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<FunctionCallASTNode*>(obj)->ARGUMENTS;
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

void registerProceduresNodes(::bucle::ast::LangRegistrar* reg) {
    if (reg) {
        reg->add<ProcedureDeclarationASTNode>("ProcedureDeclarationASTNode");
        reg->add<FunctionDeclarationASTNode>("FunctionDeclarationASTNode");
        reg->add<ProcedureCallStatementASTNode>("ProcedureCallStatementASTNode");
        reg->add<FunctionCallASTNode>("FunctionCallASTNode");
    }
}

} // namespace bucle::langs::pascalli::ast
