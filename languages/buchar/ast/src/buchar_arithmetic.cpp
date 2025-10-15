// =============================================
// File: languages/buchar/ast/src/buchar_arithmetic.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include <buchar/langs/buchar/ast/buchar_arithmetic.hpp>
#include <buchar/ast/ast_registry.hpp>
#include <algorithm>
#include <cstdlib>
#include <memory>

namespace buchar::langs::buchar::ast {

// NumberASTNode
NumberASTNode::NumberASTNode(double V) : Value(V) {}

void NumberASTNode::initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "Value",
        [](void* obj, const std::string& txt) {
            static_cast<NumberASTNode*>(obj)->Value = std::stod(txt);
        },
        [](void* obj, std::string& out) -> bool {
            out = std::to_string(static_cast<NumberASTNode*>(obj)->Value);
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<NumberASTNode*>(obj)->Value = *static_cast<double*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<NumberASTNode*>(obj)->Value;
            return true;
        }
    });
    _fields.back().role = ::buchar::ast::FieldRole::Scalar;
}

// VariableASTNode
VariableASTNode::VariableASTNode(const std::string& N) : Identifier(N) {}

void VariableASTNode::initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "Identifier",
        [](void* obj, const std::string& txt) {
            static_cast<VariableASTNode*>(obj)->Identifier = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<VariableASTNode*>(obj)->Identifier;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<VariableASTNode*>(obj)->Identifier = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<VariableASTNode*>(obj)->Identifier;
            return true;
        }
    });
    _fields.back().role = ::buchar::ast::FieldRole::Scalar;
}

// UnaryOperatorASTNode
UnaryOperatorASTNode::UnaryOperatorASTNode(const std::string& op, std::unique_ptr<BaseASTNode> operand)
    : Operator(op), Operand(std::move(operand)) {}

void UnaryOperatorASTNode::initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields) {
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
    _fields.back().role = ::buchar::ast::FieldRole::Scalar;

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
    _fields.back().role = ::buchar::ast::FieldRole::Child;
}

// BinaryOperatorASTNode
BinaryOperatorASTNode::BinaryOperatorASTNode(const std::string& op, std::unique_ptr<BaseASTNode> lhs, std::unique_ptr<BaseASTNode> rhs)
    : Operator(op), LHS(std::move(lhs)), RHS(std::move(rhs)) {}

void BinaryOperatorASTNode::initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields) {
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
    _fields.back().role = ::buchar::ast::FieldRole::Scalar;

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
    _fields.back().role = ::buchar::ast::FieldRole::Child;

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
    _fields.back().role = ::buchar::ast::FieldRole::Child;
}

// --- Registration helpers ---

// Legacy: register plain names only
void registerArithmeticNodes() {
    ::buchar::ast::ASTNodeTypeRegistry<NumberASTNode>::registerType("NumberASTNode");
    ::buchar::ast::ASTNodeTypeRegistry<VariableASTNode>::registerType("VariableASTNode");
    ::buchar::ast::ASTNodeTypeRegistry<UnaryOperatorASTNode>::registerType("UnaryOperatorASTNode");
    ::buchar::ast::ASTNodeTypeRegistry<BinaryOperatorASTNode>::registerType("BinaryOperatorASTNode");
}

// New: also allow prefixed names via LangRegistrar.
// Strategy: always register legacy plain names (back-compat), then if reg != nullptr,
// register prefixed aliases ("buchar::NumberASTNode", etc.). Registering prefixed *last*
// makes ASTNodeFactory's id->name map prefer the prefixed name for diagnostics.
void registerArithmeticNodes(::buchar::ast::LangRegistrar* reg) {
    // Always keep legacy names
    registerArithmeticNodes();

    if (reg) {
        reg->add<NumberASTNode>("NumberASTNode");
        reg->add<VariableASTNode>("VariableASTNode");
        reg->add<UnaryOperatorASTNode>("UnaryOperatorASTNode");
        reg->add<BinaryOperatorASTNode>("BinaryOperatorASTNode");
    }
}

} // namespace buchar::langs::buchar::ast
