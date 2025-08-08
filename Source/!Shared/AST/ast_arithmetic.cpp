// ast_arithmetic.cpp
#include "ast_arithmetic.hpp"
#include "ast_registry.hpp"
#include <algorithm>
#include <cstdlib>
#include <memory>


// NumberASTNode
NumberASTNode::NumberASTNode(double V) : Value(V) {}

void NumberASTNode::initFieldDescriptors(std::vector<FieldDescriptor>& _fields) {
    _fields.push_back({
        "Value",
        [](void* obj, const std::string& txt) {
            static_cast<NumberASTNode*>(obj)->Value = std::stod(txt);
        },
        [](void* obj, std::string& out) -> bool {
            out = std::to_string(static_cast<NumberASTNode*>(obj)->Value);
            return true;
        },
        /* typed setter */
        [](void* obj, void* vptr) {
            static_cast<NumberASTNode*>(obj)->Value = *static_cast<double*>(vptr);
        },
        /* typed getter */
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<NumberASTNode*>(obj)->Value;
            return true;
        }
    });
}

// VariableASTNode
VariableASTNode::VariableASTNode(const std::string& N) : Identifier(N) {}

void VariableASTNode::initFieldDescriptors(std::vector<FieldDescriptor>& _fields) {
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
}


// UnaryOperatorASTNode
UnaryOperatorASTNode::UnaryOperatorASTNode(const std::string& op, BaseASTNode* operand)
    : Operator(op), Operand(operand) {}

void UnaryOperatorASTNode::initFieldDescriptors(std::vector<FieldDescriptor>& _fields) {
    // Operator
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
    // Operand pointer
    _fields.push_back({
        "Operand",
        // no string setter/getter
        {}, {},
        // setterAny: take address‐of unique_ptr in ASTComputer and move it in
        [](void* obj, void* ValuePtr) {
            // ValuePtr is actually a std::unique_ptr<BaseASTNode>* from ASTComputer
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<UnaryOperatorASTNode*>(obj)->Operand;
            fieldPtr = std::move(incoming);
        },
        // getterAny: hand back the raw pointer
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<UnaryOperatorASTNode*>(obj)->Operand;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
}

// BinaryOperatorASTNode
BinaryOperatorASTNode::BinaryOperatorASTNode(const std::string& op, BaseASTNode* lhs, BaseASTNode* rhs)
    : Operator(op), LHS(lhs), RHS(rhs) {}

void BinaryOperatorASTNode::initFieldDescriptors(std::vector<FieldDescriptor>& _fields) {
    // Operator
    // -- string field --
    _fields.push_back({
        "Operator",
        // setterStr
        [](void* obj, const std::string& txt) {
            static_cast<BinaryOperatorASTNode*>(obj)->Operator = txt;
        },
        // getterStr
        [](void* obj, std::string& out) {
            out = static_cast<BinaryOperatorASTNode*>(obj)->Operator;
            return true;
        },
        // unused for string
        {}, {}
    });

    // -- LHS pointer field --
    _fields.push_back({
        "LHS",
        // no string setter/getter
        {}, {},
        // setterAny: take address‐of unique_ptr in ASTComputer and move it in
        [](void* obj, void* ValuePtr) {
            // ValuePtr is actually a std::unique_ptr<BaseASTNode>* from ASTComputer
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<BinaryOperatorASTNode*>(obj)->LHS;
            fieldPtr = std::move(incoming);
        },
        // getterAny: hand back the raw pointer
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<BinaryOperatorASTNode*>(obj)->LHS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });

    // -- RHS pointer field: same as LHS --
    _fields.push_back({
        "RHS", {}, {},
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
}

// Register aritmetic nodes
void registerArithmeticNodes() {
    ASTNodeTypeRegistry<NumberASTNode>::registerType("NumberASTNode");
    ASTNodeTypeRegistry<VariableASTNode>::registerType("VariableASTNode");
    ASTNodeTypeRegistry<UnaryOperatorASTNode>::registerType("UnaryOperatorASTNode");
    ASTNodeTypeRegistry<BinaryOperatorASTNode>::registerType("BinaryOperatorASTNode");
}
