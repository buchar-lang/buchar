// =============================================
// File: src\examples\ast\01_ast_factory.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include <buchar/ast/ast_kernel.hpp>
#include <buchar/ast/ast_node_factory.hpp>
#include <buchar/ast/ast_arithmetic.hpp>
#include <iostream>

int main() {
    printf("Buchar Demo - AST Node Factory (c) 1995-2025 North Bohemian Computing Factory\n");
    printf("Buchar's Universal Computational Hammer for Analysis and Research\n");

    printf("Initialization\n");
    printf("- Registering Arithmetic AST Nodes\n");
    buchar::ast::registerArithmeticNodes();

    printf("Creating nodes\n");
    // Dynamic creation
    auto numNode    = buchar::ast::ASTNodeFactory::create("NumberASTNode");
    auto varNode    = buchar::ast::ASTNodeFactory::create("VariableASTNode");
    auto unaryNode  = buchar::ast::ASTNodeFactory::create("UnaryOperatorASTNode");
    auto binaryNode = buchar::ast::ASTNodeFactory::create("BinaryOperatorASTNode");

    // Inspect fields
    std::cout << "- NumberAST fields: " << numNode->getFieldDescriptors().size() << "\n";
    std::cout << "- VariableAST fields: " << varNode->getFieldDescriptors().size() << "\n";
    std::cout << "- UnaryOperatorAST fields: " << unaryNode->getFieldDescriptors().size() << "\n";
    std::cout << "- BinaryOperatorAST fields: " << binaryNode->getFieldDescriptors().size() << "\n";

    printf("Nodes inspection\n");
    // Set/get example
    numNode->setField("Value", 7.5);
    double val;
    numNode->getField("Value", val);
    std::cout << "- Set/get NumberAST.Value = " << val << "\n";

    binaryNode->setField("Operator", std::string("+"));
    std::string op;
    binaryNode->getField("Operator", op);
    std::cout << "- Set/get BinaryOperatorAST.Operator = " << op << "\n";

    printf("All done.\n\n");
    return 0;
}
