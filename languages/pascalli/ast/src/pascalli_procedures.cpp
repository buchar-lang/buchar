// =============================================
// File: languages\pascalli\ast\src\pascalli_procedures.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/ast/pascalli_procedures.hpp>
#include <bucle/compiler/frontend/ast/ast_registry.hpp>

#include <charconv>
#include <cstdlib>
#include <memory>
#include <string>
#include <utility>

namespace bucle::langs::pascalli::ast {

ProcedureDeclarationASTNode::ProcedureDeclarationASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> IDENT, std::unique_ptr<::bucle::ast::BaseASTNode> PARAMETERS, std::unique_ptr<::bucle::ast::BaseASTNode> IMPLEMENTATION)
    : IDENT(std::move(IDENT)), PARAMETERS(std::move(PARAMETERS)), IMPLEMENTATION(std::move(IMPLEMENTATION)) {}

void ProcedureDeclarationASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "IDENT",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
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

    _fields.push_back({
        "PARAMETERS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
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

    _fields.push_back({
        "IMPLEMENTATION",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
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

FunctionDeclarationASTNode::FunctionDeclarationASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> IDENT, std::unique_ptr<::bucle::ast::BaseASTNode> PARAMETERS, std::unique_ptr<::bucle::ast::BaseASTNode> RETURNTYPE, std::unique_ptr<::bucle::ast::BaseASTNode> IMPLEMENTATION)
    : IDENT(std::move(IDENT)), PARAMETERS(std::move(PARAMETERS)), RETURNTYPE(std::move(RETURNTYPE)), IMPLEMENTATION(std::move(IMPLEMENTATION)) {}

void FunctionDeclarationASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "IDENT",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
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

    _fields.push_back({
        "PARAMETERS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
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

    _fields.push_back({
        "RETURNTYPE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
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

    _fields.push_back({
        "IMPLEMENTATION",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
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

ProcedureCallStatementASTNode::ProcedureCallStatementASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> CALLEE, std::unique_ptr<::bucle::ast::BaseASTNode> ARGUMENTS)
    : CALLEE(std::move(CALLEE)), ARGUMENTS(std::move(ARGUMENTS)) {}

void ProcedureCallStatementASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "CALLEE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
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

    _fields.push_back({
        "ARGUMENTS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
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

FunctionCallASTNode::FunctionCallASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> CALLEE, std::unique_ptr<::bucle::ast::BaseASTNode> ARGUMENTS)
    : CALLEE(std::move(CALLEE)), ARGUMENTS(std::move(ARGUMENTS)) {}

void FunctionCallASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "CALLEE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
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

    _fields.push_back({
        "ARGUMENTS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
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

void registerProceduresNodes(::bucle::ast::LangRegistrar* reg) {
    if (!reg) return;
    reg->add<ProcedureDeclarationASTNode>("ProcedureDeclarationASTNode");
    reg->add<FunctionDeclarationASTNode>("FunctionDeclarationASTNode");
    reg->add<ProcedureCallStatementASTNode>("ProcedureCallStatementASTNode");
    reg->add<FunctionCallASTNode>("FunctionCallASTNode");
}

} // namespace bucle::langs::pascalli::ast
