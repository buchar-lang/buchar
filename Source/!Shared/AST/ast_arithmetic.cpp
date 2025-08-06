// ast_arithmetic.cpp
#include "ast_arithmetic.hpp"
#include "ast_registry.hpp"
#include <algorithm>
#include <cstdlib>


// NumberASTNode
NumberASTNode::NumberASTNode(double V) : Val(V) {}

void NumberASTNode::initFieldDescriptors(std::vector<FieldDescriptor>& _fields) {
    _fields.push_back({
        "Val",
        [](void* obj, const std::string& txt) {
            static_cast<NumberASTNode*>(obj)->Val = std::stod(txt);
        },
        [](void* obj, std::string& out) -> bool {
            out = std::to_string(static_cast<NumberASTNode*>(obj)->Val);
            return true;
        },
        /* typed setter */
        [](void* obj, void* vptr) {
            static_cast<NumberASTNode*>(obj)->Val = *static_cast<double*>(vptr);
        },
        /* typed getter */
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<NumberASTNode*>(obj)->Val;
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
        [](void* obj, void* vptr) {
            static_cast<UnaryOperatorASTNode*>(obj)->Operator = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<UnaryOperatorASTNode*>(obj)->Operator;
            return true;
        }
    });
    // Operand pointer
    _fields.push_back({
        "Operand",
        /* ignore string setter */
        [](void* obj, const std::string&) {
            static_cast<UnaryOperatorASTNode*>(obj)->Operand = nullptr;
        },
        [](void* obj, std::string& out) -> bool {
            BaseASTNode* p = static_cast<UnaryOperatorASTNode*>(obj)->Operand;
            out = p ? "<expr>" : "null";
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<UnaryOperatorASTNode*>(obj)->Operand = static_cast<BaseASTNode*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = static_cast<UnaryOperatorASTNode*>(obj)->Operand;
            return true;
        }
    });
}

// BinaryOperatorASTNode
BinaryOperatorASTNode::BinaryOperatorASTNode(const std::string& op, BaseASTNode* lhs, BaseASTNode* rhs)
    : Operator(op), LHS(lhs), RHS(rhs) {}

void BinaryOperatorASTNode::initFieldDescriptors(std::vector<FieldDescriptor>& _fields) {
    // Operator
    _fields.push_back({
        "Operator",
        [](void* obj, const std::string& txt) {
            static_cast<BinaryOperatorASTNode*>(obj)->Operator = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<BinaryOperatorASTNode*>(obj)->Operator;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<BinaryOperatorASTNode*>(obj)->Operator = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<BinaryOperatorASTNode*>(obj)->Operator;
            return true;
        }
    });
    // LHS pointer
    _fields.push_back({
        "LHS",
        /* ignore string setter */
        [](void* obj, const std::string&) {
            static_cast<BinaryOperatorASTNode*>(obj)->LHS = nullptr;
        },
        [](void* obj, std::string& out) -> bool {
            BaseASTNode* p = static_cast<BinaryOperatorASTNode*>(obj)->LHS;
            out = p ? "<expr>" : "null";
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<BinaryOperatorASTNode*>(obj)->LHS = static_cast<BaseASTNode*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = static_cast<BinaryOperatorASTNode*>(obj)->LHS;
            return true;
        }
    });
    // RHS pointer
    _fields.push_back({
        "RHS",
        [](void* obj, const std::string&) {
            static_cast<BinaryOperatorASTNode*>(obj)->RHS = nullptr;
        },
        [](void* obj, std::string& out) -> bool {
            BaseASTNode* p = static_cast<BinaryOperatorASTNode*>(obj)->RHS;
            out = p ? "<expr>" : "null";
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<BinaryOperatorASTNode*>(obj)->RHS = static_cast<BaseASTNode*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = static_cast<BinaryOperatorASTNode*>(obj)->RHS;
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
