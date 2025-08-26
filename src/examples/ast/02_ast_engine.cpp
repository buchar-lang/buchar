// =============================================
// File: src\examples\ast\02_ast_engine.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include <buchar/ast/ast_assembler_engine.hpp>
#include <buchar/ast/ast_computer.hpp>
#include <buchar/ast/ast_arithmetic.hpp>
#include <iostream>

int main() {
    printf("Buchar Demo - AST Assembler Engine (c) 1995-2025 North Bohemian Computing Factory\n");
    printf("Buchar's Universal Computational Hammer for Analysis and Research\n");

    printf("Initialization\n");
    printf("- Registering Arithmetic AST Nodes\n");
    buchar::ast::registerArithmeticNodes();
    printf("- Initializing AST Computer\n");
    buchar::ast::ASTComputer machine;
    printf("- Initializing AST Assembler Engine\n");
    buchar::ast::ASTAssemblerEngine engine(machine);

    printf("Running AST Assembler Engine Script \'CREATE RA, NumberASTNode; SETA Value, 3.14;\'\n");
    engine.run(
      "CREATE RA, NumberASTNode;"
      "SETA Value, 3.14;"
      /*
      "PUSH RA;"
      "POP RB;"
      "CREATE RC, VariableASTNode;"
      "SETC Name, x;"
      */
    );

    printf("- Script executed successfully\n");
    printf("Inspecting Registers\n");
    auto numNodeA = machine.getRegister(buchar::ast::Register::RA);

    if (!numNodeA) {
        std::cerr << "- Error: NumberASTNode not found in register RA\n";
        return 1;
    }
    double val;
    numNodeA->getField("Value", val);
    std::cout << "- (RA).NumberAST.Value = " << val << "\n";

    printf("Running AST Assembler Engine Script \'PUSH RA; POP RB; SETB Value, 2.71;\'\n");
    engine.run(
      "PUSH RA;"
      "POP RB;"
      "SETB Value, 2.71;"
      /*
      "CREATE RC, VariableASTNode;"
      "SETC Name, x;"
      */
    );
    auto numNodeB = machine.getRegister(buchar::ast::Register::RB);
    if (!numNodeB) {
        std::cerr << "- Error: NumberASTNode not found in register RB\n";
        return 1;
    }
    numNodeB->getField("Value", val);
    std::cout << "- (RB).NumberAST.Value = " << val << "\n";

    printf("Running AST Assembler Engine Script \'CREATE RC, VariableASTNode; SETC Name, x;\'\n");
    engine.run(
      "CREATE RC, VariableASTNode;"
      "SETC Identifier, x;"
    );
    auto varNodeC = machine.getRegister(buchar::ast::Register::RC);
    if (!varNodeC) {
        std::cerr << "- Error: VariableASTNode not found in register RC\n";
        return 1;
    }
    std::string id;
    varNodeC->getField("Identifier", id);
    std::cout << "- (RC).VariableASTNode.Identifier = " << id << "\n";

    printf("Running AST Assembler Engine Script \'CREATE RA, NumberASTNode; SETA Value, 26217; PUSH RA; POP RB; CREATE RC, VariableASTNode; SETC Identifier, MyVariable;\'\n");
    engine.run(
      "CREATE RA, NumberASTNode;"
      "SETA Value, 26217;"
      "PUSH RA;"
      "POP RB;"
      "CREATE RC, VariableASTNode;"
      "SETC Identifier, MyVariable;"
    );
    auto numNodeB2 = machine.getRegister(buchar::ast::Register::RB);
    if (!numNodeB2) {
        std::cerr << "- Error: NumberASTNode not found in register RB\n";
        return 1;
    }
    numNodeB2->getField("Value", val);
    std::cout << "- (RB).NumberAST.Value = " << val << "\n";
    auto varNodeC2 = machine.getRegister(buchar::ast::Register::RC);
    if (!varNodeC2) {
        std::cerr << "- Error: VariableASTNode not found in register RC\n";
        return 1;
    }
    varNodeC2->getField("Identifier", id);
    std::cout << "- (RC).VariableASTNode.Identifier = " << id << "\n";

    printf("All done.\n\n");
    return 0;
}
