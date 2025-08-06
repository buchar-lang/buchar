#ifndef AST_ARITHMETIC_HPP
#define AST_ARITHMETIC_HPP

#include "ast_kernel.hpp"

// -----------------------------------------------------------------------------
// 1) Number Expression AST
// -----------------------------------------------------------------------------
class NumberASTNode : public ReflectableASTNode<NumberASTNode> {
    double Val;
public:
    NumberASTNode() : Val(0.0) {}
    explicit NumberASTNode(double V);
    static void initFieldDescriptors(std::vector<FieldDescriptor>& _fields);
};

// -----------------------------------------------------------------------------
// 2) Variable Expression AST
// -----------------------------------------------------------------------------
class VariableASTNode : public ReflectableASTNode<VariableASTNode> {
    std::string Identifier;
public:
    VariableASTNode() : Identifier("") {}
    explicit VariableASTNode(const std::string& Id);
    static void initFieldDescriptors(std::vector<FieldDescriptor>& _fields);
};

// -----------------------------------------------------------------------------
// 3) Unary Expression AST
// -----------------------------------------------------------------------------
class UnaryOperatorASTNode : public ReflectableASTNode<UnaryOperatorASTNode> {
    std::string Operator;
    BaseASTNode* Operand;
public:
    UnaryOperatorASTNode() : Operator(""), Operand(nullptr) {}
    UnaryOperatorASTNode(const std::string& op, BaseASTNode* operand);
    static void initFieldDescriptors(std::vector<FieldDescriptor>& _fields);
};

// -----------------------------------------------------------------------------
// 4) Binary Expression AST
// -----------------------------------------------------------------------------
class BinaryOperatorASTNode : public ReflectableASTNode<BinaryOperatorASTNode> {
    std::string Operator;
    BaseASTNode* LHS;
    BaseASTNode* RHS;
public:
    BinaryOperatorASTNode() : Operator(""), LHS(nullptr), RHS(nullptr) {}
    BinaryOperatorASTNode(const std::string& op, BaseASTNode* lhs, BaseASTNode* rhs);
    static void initFieldDescriptors(std::vector<FieldDescriptor>& _fields);
};

void registerArithmeticNodes();

#endif // AST_ARITHMETIC_HPP