// =============================================
// File: languages\pascalli\ast\src\pascalli_arithmetic.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/ast/pascalli_arithmetic.hpp>
#include <bucle/compiler/frontend/ast/ast_registry.hpp>

#include <charconv>
#include <cstdlib>
#include <memory>
#include <string>
#include <utility>

namespace bucle::langs::pascalli::ast {

UnaryOperatorASTNode::UnaryOperatorASTNode(const std::string& oper, std::unique_ptr<::bucle::ast::BaseASTNode> OPERAND)
    : oper(oper), OPERAND(std::move(OPERAND)) {}

void UnaryOperatorASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "oper",
        [](void* obj, const std::string& txt) {
            static_cast<UnaryOperatorASTNode*>(obj)->oper = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<UnaryOperatorASTNode*>(obj)->oper;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<UnaryOperatorASTNode*>(obj)->oper = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<UnaryOperatorASTNode*>(obj)->oper;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

    _fields.push_back({
        "OPERAND",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<UnaryOperatorASTNode*>(obj)->OPERAND;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<UnaryOperatorASTNode*>(obj)->OPERAND;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

BinaryOperatorASTNode::BinaryOperatorASTNode(const std::string& oper, std::unique_ptr<::bucle::ast::BaseASTNode> LHS, std::unique_ptr<::bucle::ast::BaseASTNode> RHS)
    : oper(oper), LHS(std::move(LHS)), RHS(std::move(RHS)) {}

void BinaryOperatorASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "oper",
        [](void* obj, const std::string& txt) {
            static_cast<BinaryOperatorASTNode*>(obj)->oper = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<BinaryOperatorASTNode*>(obj)->oper;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<BinaryOperatorASTNode*>(obj)->oper = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<BinaryOperatorASTNode*>(obj)->oper;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

    _fields.push_back({
        "LHS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<BinaryOperatorASTNode*>(obj)->LHS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<BinaryOperatorASTNode*>(obj)->LHS;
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
            auto& fieldPtr = static_cast<BinaryOperatorASTNode*>(obj)->RHS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<BinaryOperatorASTNode*>(obj)->RHS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

void registerArithmeticNodes(::bucle::ast::LangRegistrar* reg) {
    if (!reg) return;
    reg->add<UnaryOperatorASTNode>("UnaryOperatorASTNode");
    reg->add<BinaryOperatorASTNode>("BinaryOperatorASTNode");
}

} // namespace bucle::langs::pascalli::ast
