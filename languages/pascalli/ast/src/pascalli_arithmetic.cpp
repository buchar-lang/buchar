// =============================================
// File: languages\pascalli\ast\src\pascalli_arithmetic.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/ast/pascalli_arithmetic.hpp>
#include <bucle/ast/ast_registry.hpp>
#include <algorithm>
#include <cstdlib>
#include <memory>

namespace bucle::langs::pascalli::ast {

// --------------------------------------------------------    
// UnaryOperatorASTNode
// --------------------------------------------------------
UnaryOperatorASTNode::UnaryOperatorASTNode(const std::string& op, std::unique_ptr<BaseASTNode> operand)
    : Operator(op), Operand(std::move(operand)) {}

void UnaryOperatorASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    // Operator (scalar)
    _fields.push_back({
        "Operator",
        [](void* obj, const std::string& txt) {
            static_cast<UnaryOperatorASTNode*>(obj)->Operator = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<UnaryOperatorASTNode*>(obj)->Operator;
            return true;
        },
        {}, {}
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

    // Operand (child)
    _fields.push_back({
        "Operand",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<UnaryOperatorASTNode*>(obj)->Operand;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<UnaryOperatorASTNode*>(obj)->Operand;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;
}

// BinaryOperatorASTNode
BinaryOperatorASTNode::BinaryOperatorASTNode(const std::string& op, std::unique_ptr<BaseASTNode> lhs, std::unique_ptr<BaseASTNode> rhs)
    : Operator(op), LHS(std::move(lhs)), RHS(std::move(rhs)) {}

void BinaryOperatorASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    // Operator (scalar)
    _fields.push_back({
        "Operator",
        [](void* obj, const std::string& txt) {
            static_cast<BinaryOperatorASTNode*>(obj)->Operator = txt;
        },
        [](void* obj, std::string& out) {
            out = static_cast<BinaryOperatorASTNode*>(obj)->Operator;
            return true;
        },
        {}, {}
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

    // LHS (child)
    _fields.push_back({
        "LHS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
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

    // RHS (child)
    _fields.push_back({
        "RHS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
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

// --- Registration helpers ---
void registerArithmeticNodes(::bucle::ast::LangRegistrar* reg) {
    if (reg) {
        reg->add<UnaryOperatorASTNode>("UnaryOperatorASTNode");
        reg->add<BinaryOperatorASTNode>("BinaryOperatorASTNode");
    }
}

} // namespace bucle::langs::pascalli::ast
