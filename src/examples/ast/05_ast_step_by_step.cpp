// =============================================
// File: src\examples\ast\05_ast_step_by_step.cpp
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
    printf("Buchar Demo - AST Assembler Engine STEP-BY-STEP (c) 1995-2025 North Bohemian Computing Factory\n");
    printf("Buchar's Universal Computational Hammer for Analysis and Research\n");
    
    // 0) Boilerplate
    buchar::ast::registerArithmeticNodes();
    buchar::ast::ASTComputer machine;
    buchar::ast::ASTAssemblerEngine engine(machine);

    std::cout << "=== Step 1: CREATE RA, BinaryOperatorASTNode ===\n";
    engine.run("CREATE RA, BinaryOperatorASTNode;");
    assert(machine.getRegister(buchar::ast::Register::RA) != nullptr);
    std::cout << "  OK: RA is non-null, has "
              << machine.getRegister(buchar::ast::Register::RA)->getFieldDescriptors().size()
              << " fields\n\n";

    std::cout << "=== Step 2: CREATE RB, NumberASTNode ===\n";
    engine.run("CREATE RB, NumberASTNode;");
    assert(machine.getRegister(buchar::ast::Register::RB) != nullptr);
    std::cout << "  OK: RB is non-null, has "
              << machine.getRegister(buchar::ast::Register::RB)->getFieldDescriptors().size()
              << " fields\n\n";

    std::cout << "=== Step 3: SETB Value, \"123\" ===\n";
    engine.run("SETB Value, \"123\";");
    {
        double v = 0;
        bool got = machine.getRegister(buchar::ast::Register::RB)->getField("Value", v);
        assert(got);
        assert(v == 123.0);
        std::cout << "  OK: RB.Value == " << v << "\n\n";
    }

    std::cout << "=== Step 4: SETNODEA LHS, RB ===\n";
    engine.run("SETNODEA LHS, RB;");
    // After move, RB should now be empty
    assert(machine.getRegister(buchar::ast::Register::RB) == nullptr);
    std::cout << "  OK: RB is now null (ownership moved)\n";
    {
        buchar::ast::BaseASTNode* lhs = nullptr;
        bool got = machine.getRegister(buchar::ast::Register::RA)->getField("LHS", lhs);
        assert(got && lhs != nullptr);
        std::cout << "  OK: RA.LHS points to a node with "
                  << lhs->getFieldDescriptors().size()
                  << " fields\n\n";
    }

    std::cout << "=== Step 5: Read LHS.Value ===\n";
    {
        buchar::ast::BaseASTNode* lhs = nullptr;
        machine.getRegister(buchar::ast::Register::RA)->getField("LHS", lhs);
        double v = 0;
        bool got = lhs->getField("Value", v);
        assert(got && v == 123.0);
        std::cout << "  OK: LHS.Value == " << v << "\n\n";
    }

    std::cout << "All done.\n\n";
    return 0;
}
