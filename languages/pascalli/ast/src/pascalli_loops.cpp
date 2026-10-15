// =============================================
// File: languages\pascalli\ast\src\pascalli_loops.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/ast/pascalli_loops.hpp>
#include <bucle/compiler/frontend/ast/ast_registry.hpp>

#include <charconv>
#include <cstdlib>
#include <memory>
#include <string>
#include <utility>

namespace bucle::langs::pascalli::ast {

WhileStatementASTNode::WhileStatementASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> CONDITION, std::unique_ptr<::bucle::ast::BaseASTNode> BODY)
    : CONDITION(std::move(CONDITION)), BODY(std::move(BODY)) {}

void WhileStatementASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "CONDITION",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<WhileStatementASTNode*>(obj)->CONDITION;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<WhileStatementASTNode*>(obj)->CONDITION;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "BODY",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<WhileStatementASTNode*>(obj)->BODY;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<WhileStatementASTNode*>(obj)->BODY;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

RepeatStatementASTNode::RepeatStatementASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> BODY, std::unique_ptr<::bucle::ast::BaseASTNode> CONDITION)
    : BODY(std::move(BODY)), CONDITION(std::move(CONDITION)) {}

void RepeatStatementASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "BODY",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<RepeatStatementASTNode*>(obj)->BODY;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<RepeatStatementASTNode*>(obj)->BODY;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "CONDITION",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<RepeatStatementASTNode*>(obj)->CONDITION;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<RepeatStatementASTNode*>(obj)->CONDITION;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

LoopControlStatementASTNode::LoopControlStatementASTNode(const std::string& type)
    : type(type) {}

void LoopControlStatementASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "type",
        [](void* obj, const std::string& txt) {
            static_cast<LoopControlStatementASTNode*>(obj)->type = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<LoopControlStatementASTNode*>(obj)->type;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<LoopControlStatementASTNode*>(obj)->type = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<LoopControlStatementASTNode*>(obj)->type;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

}

ForStatementASTNode::ForStatementASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> VARIABLE, std::unique_ptr<::bucle::ast::BaseASTNode> INITIALIZATION, std::unique_ptr<::bucle::ast::BaseASTNode> CONDITION, std::unique_ptr<::bucle::ast::BaseASTNode> STEP_VALUE, std::unique_ptr<::bucle::ast::BaseASTNode> BODY)
    : VARIABLE(std::move(VARIABLE)), INITIALIZATION(std::move(INITIALIZATION)), CONDITION(std::move(CONDITION)), STEP_VALUE(std::move(STEP_VALUE)), BODY(std::move(BODY)) {}

void ForStatementASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "VARIABLE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ForStatementASTNode*>(obj)->VARIABLE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ForStatementASTNode*>(obj)->VARIABLE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "INITIALIZATION",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ForStatementASTNode*>(obj)->INITIALIZATION;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ForStatementASTNode*>(obj)->INITIALIZATION;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "CONDITION",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ForStatementASTNode*>(obj)->CONDITION;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ForStatementASTNode*>(obj)->CONDITION;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "STEP_VALUE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ForStatementASTNode*>(obj)->STEP_VALUE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ForStatementASTNode*>(obj)->STEP_VALUE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "BODY",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ForStatementASTNode*>(obj)->BODY;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ForStatementASTNode*>(obj)->BODY;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

void registerLoopNodes(::bucle::ast::LangRegistrar* reg) {
    if (!reg) return;
    reg->add<WhileStatementASTNode>("WhileStatementASTNode");
    reg->add<RepeatStatementASTNode>("RepeatStatementASTNode");
    reg->add<LoopControlStatementASTNode>("LoopControlStatementASTNode");
    reg->add<ForStatementASTNode>("ForStatementASTNode");
}

} // namespace bucle::langs::pascalli::ast
