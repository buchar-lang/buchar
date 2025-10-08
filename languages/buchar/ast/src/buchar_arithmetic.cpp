// =============================================
// File: languages\buchar\ast\src\buchar_arithmetic.cpp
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
NumberASTNode::NumberASTNode(double V) : Value(V) {
    // nothing else    
    //std::cout << "NumberASTNode created with value: " << Value << std::endl;
}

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
    _fields.back().role = ::buchar::ast::FieldRole::Scalar; // NEW
}

// VariableASTNode
VariableASTNode::VariableASTNode(const std::string& N) : Identifier(N) {
    //std::cout << "VariableASTNode created with identifier: " << Identifier << std::endl;
}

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
    _fields.back().role = ::buchar::ast::FieldRole::Scalar; // NEW
}

// UnaryOperatorASTNode
UnaryOperatorASTNode::UnaryOperatorASTNode(const std::string& op, std::unique_ptr<BaseASTNode> operand)
    : Operator(op), Operand(std::move(operand)) {
        //std::cout << "UnaryOperatorASTNode created with operator: " << Operator << std::endl;
    }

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
    _fields.back().role = ::buchar::ast::FieldRole::Scalar; // NEW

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
    _fields.back().role = ::buchar::ast::FieldRole::Child; // NEW
}

// BinaryOperatorASTNode
BinaryOperatorASTNode::BinaryOperatorASTNode(const std::string& op, std::unique_ptr<BaseASTNode> lhs, std::unique_ptr<BaseASTNode> rhs)
    : Operator(op), LHS(std::move(lhs)), RHS(std::move(rhs)) {
       //std::cout << "BinaryOperatorASTNode created with operator: " << Operator << std::endl;
    }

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
    _fields.back().role = ::buchar::ast::FieldRole::Scalar; // NEW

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
    _fields.back().role = ::buchar::ast::FieldRole::Child; // NEW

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
    _fields.back().role = ::buchar::ast::FieldRole::Child; // NEW
}

// Register aritmetic nodes
void registerArithmeticNodes() {
    ::buchar::ast::ASTNodeTypeRegistry<NumberASTNode>::registerType("NumberASTNode");
    ::buchar::ast::ASTNodeTypeRegistry<VariableASTNode>::registerType("VariableASTNode");
    ::buchar::ast::ASTNodeTypeRegistry<UnaryOperatorASTNode>::registerType("UnaryOperatorASTNode");
    ::buchar::ast::ASTNodeTypeRegistry<BinaryOperatorASTNode>::registerType("BinaryOperatorASTNode");
}

} // namespace buchar::lang::buchar::ast