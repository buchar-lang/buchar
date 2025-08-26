// =============================================
// File: src\examples\ast\03_ast_setfield.cpp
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
    printf("Buchar Demo - AST Assembler Engine SETFIELD (c) 1995-2025 North Bohemian Computing Factory\n");
    printf("Buchar's Universal Computational Hammer for Analysis and Research\n");

    // --- after rebuilding ASTComputer with the above change ---

    buchar::ast::ASTComputer machine;
    buchar::ast::ASTAssemblerEngine engine(machine);

    buchar::ast::registerArithmeticNodes();

    // build:
    //   RA = BinaryOp
    //   RB = Number(21)
    //   RC = Number(7)
    engine.run(R"(
    CREATE RA, BinaryOperatorASTNode;
    CREATE RB, NumberASTNode;
    SETB Value, "21";
    SETA Operator, "+";
    CREATE RC, NumberASTNode;
    SETC Value, "7";
    )");

    // wire children by raw‐pointer overload:
    engine.run(R"(
    SETNODEA LHS, RB;
    SETNODEA RHS, RC;
    )");

    // now fetch them back:
    auto* bin = machine.getRegister(buchar::ast::Register::RA);
    buchar::ast::BaseASTNode* lhs = nullptr;
    buchar::ast::BaseASTNode* rhs = nullptr;
    bin->getField("LHS", lhs);
    bin->getField("RHS", rhs);

    double v1, v2;
    lhs->getField("Value", v1);  // safely yields 21
    rhs->getField("Value", v2);  // safely yields 7

    std::cout << "LHS=" << v1 << ", RHS=" << v2 << "\n";  // prints “LHS=21, RHS=7”

    std::cout << "All done.\n\n";
    return 0;
}
