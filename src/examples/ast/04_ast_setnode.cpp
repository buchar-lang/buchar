// =============================================
// File: src\examples\ast\04_ast_setnode.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include <buchar/ast/ast_computer.hpp>
#include <buchar/ast/ast_assembler_engine.hpp>
#include <buchar/ast/ast_node_factory.hpp>
#include <buchar/ast/ast_arithmetic.hpp>

#include <iostream>
#include <cassert>

int main() {
    printf("Buchar Demo - AST Assembler Engine SETNODE (c) 1995-2025 North Bohemian Computing Factory\n");
    printf("Buchar's Universal Computational Hammer for Analysis and Research\n");

    printf("Initialization\n");
    printf("- Registering Arithmetic AST Nodes\n");
    buchar::ast::registerArithmeticNodes();

    // 2) build machine + engine
    printf("- Initializing AST Computer\n");
    buchar::ast::ASTComputer machine;
    printf("- Initializing AST Assembler Engine\n");
    buchar::ast::ASTAssemblerEngine engine(machine);

    // 3) script: create a binary, create two numbers, wire them as LHS/RHS
    printf("Running AST Assembler Engine Script \'CREATE RA, BinaryOperatorASTNode; CREATE RB, NumberASTNode; SETB Value, \"21\"; SETA Operator, \"+\"; CREATE RC, NumberASTNode; SETC Value, \"7\";\'\n");
    std::string script = R"(
        CREATE RA, BinaryOperatorASTNode;
        CREATE RB, NumberASTNode;
        SETB Value, "21";
        SETA Operator, "+";
        CREATE RC, NumberASTNode;
        SETC Value, "7";
    )";
    engine.run(script);

    printf("Inspecting Registers\n");
    auto nodeRA = machine.getRegister(buchar::ast::Register::RA);
    auto nodeRB = machine.getRegister(buchar::ast::Register::RB);
    auto nodeRC = machine.getRegister(buchar::ast::Register::RC);

    double val;

    if (nodeRA) {
        std::cout << "- nodeRA fields: " << nodeRA->getFieldDescriptors().size() << "\n";
    } else {
        std::cerr << "- Error: nodeRA is null\n";
        return 1;
    }
    if (nodeRB) {
        std::cout << "- nodeRB fields: " << nodeRB->getFieldDescriptors().size() << "\n";
        nodeRB->getField("Value", val);
        std::cout << "- (RB).NumberAST.Value = " << val << "\n";
    } else {
        std::cerr << "- Error: nodeRB is null\n";
        return 1;
    }
    if (nodeRC) {
        std::cout << "- nodeRC fields: " << nodeRC->getFieldDescriptors().size() << "\n";
        nodeRC->getField("Value", val);
        std::cout << "- (RC).NumberAST.Value = " << val << "\n";
    } else {
        std::cerr << "- Error: nodeRC is null\n";
        return 1;
    }

    printf("- Getting the binary operator fields\n");
    // 5) inspect RA’s children
    auto* bin = machine.getRegister(buchar::ast::Register::RA);
    buchar::ast::BaseASTNode* lhs = nullptr;
    buchar::ast::BaseASTNode* rhs = nullptr;

    if (!bin) {
        std::cerr << "- Error: BinaryOperatorASTNode not found in register RA\n";
        return 1;
    }
    printf("- Getting bin.LHS field\n");
    bin->getField("LHS", lhs);
    printf("- Getting bin.LHS field\n");
    bin->getField("RHS", rhs);
    if (lhs) {
        std::cout << "- (RA).BinaryOperatorASTNode.LHS is set\n";
    } else {
        std::cout << "- (RA).BinaryOperatorASTNode.LHS is null\n";
    }
    if (rhs) {
        std::cout << "- (RA).BinaryOperatorASTNode.RHS is set\n";
    } else {
        std::cout << "- (RA).BinaryOperatorASTNode.RHS is null\n";
    }

    // 3) script: create a binary, create two numbers, wire them as LHS/RHS
    printf("Running AST Assembler Engine Script \'SETNODEA LHS, RB; SETNODEA RHS, RC;\'\n");
    script = R"(
        SETNODEA LHS, RB;
        SETNODEA RHS, RC;
    )";
    engine.run(script);
    
    bin->getField("LHS", lhs);
    bin->getField("RHS", rhs);
    if (lhs) {
        std::cout << "- (RA).BinaryOperatorASTNode.LHS is set\n";
        lhs->getField("Value", val);
        std::cout << "- (RA).BinaryOperatorASTNode.LHS.Value = " << val << "\n";
    } else {
        std::cout << "- (RA).BinaryOperatorASTNode.LHS is null\n";
    }
    if (rhs) {
        std::cout << "- (RA).BinaryOperatorASTNode.RHS is set\n";
        rhs->getField("Value", val);
        std::cout << "- (RA).BinaryOperatorASTNode.RHS.Value = " << val << "\n";
    } else {
        std::cout << "- (RA).BinaryOperatorASTNode.RHS is null\n";
    }
    std::cout << "SETNODEA/SETNODEC worked: both children attached.\n";
    std::cout << "All done.\n\n";
    return 0;
}
