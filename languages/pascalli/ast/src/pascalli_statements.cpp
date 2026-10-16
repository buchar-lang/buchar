// =============================================
// File: languages\pascalli\ast\src\pascalli_statements.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/ast/pascalli_statements.hpp>
#include <bucle/compiler/frontend/ast/ast_registry.hpp>

#include <charconv>
#include <cstdlib>
#include <memory>
#include <string>
#include <utility>

namespace bucle::langs::pascalli::ast {

CompoundStatementASTNode::CompoundStatementASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> STATEMENTS)
    : STATEMENTS(std::move(STATEMENTS)) {}

void CompoundStatementASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "STATEMENTS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<CompoundStatementASTNode*>(obj)->STATEMENTS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<CompoundStatementASTNode*>(obj)->STATEMENTS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

AssignmentStatementASTNode::AssignmentStatementASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> LHS, std::unique_ptr<::bucle::ast::BaseASTNode> RHS)
    : LHS(std::move(LHS)), RHS(std::move(RHS)) {}

void AssignmentStatementASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "LHS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<AssignmentStatementASTNode*>(obj)->LHS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<AssignmentStatementASTNode*>(obj)->LHS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "RHS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<AssignmentStatementASTNode*>(obj)->RHS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<AssignmentStatementASTNode*>(obj)->RHS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

GotoStatementASTNode::GotoStatementASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> LABEL)
    : LABEL(std::move(LABEL)) {}

void GotoStatementASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "LABEL",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<GotoStatementASTNode*>(obj)->LABEL;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<GotoStatementASTNode*>(obj)->LABEL;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

NewStmtASTNode::NewStmtASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> POINTER_VAR)
    : POINTER_VAR(std::move(POINTER_VAR)) {}

void NewStmtASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "POINTER_VAR",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<NewStmtASTNode*>(obj)->POINTER_VAR;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<NewStmtASTNode*>(obj)->POINTER_VAR;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

DisposeStmtASTNode::DisposeStmtASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> POINTER_VAR)
    : POINTER_VAR(std::move(POINTER_VAR)) {}

void DisposeStmtASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "POINTER_VAR",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<DisposeStmtASTNode*>(obj)->POINTER_VAR;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<DisposeStmtASTNode*>(obj)->POINTER_VAR;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

void registerStatementsNodes(::bucle::ast::LangRegistrar* reg) {
    if (!reg) return;
    reg->add<CompoundStatementASTNode>("CompoundStatementASTNode");
    reg->add<AssignmentStatementASTNode>("AssignmentStatementASTNode");
    reg->add<GotoStatementASTNode>("GotoStatementASTNode");
    reg->add<NewStmtASTNode>("NewStmtASTNode");
    reg->add<DisposeStmtASTNode>("DisposeStmtASTNode");
}

} // namespace bucle::langs::pascalli::ast
