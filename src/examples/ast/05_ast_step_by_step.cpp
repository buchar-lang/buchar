// =============================================
// File: src/examples/ast/05_ast_step_by_step.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include <cassert>
#include <iostream>

#include <buchar/ast/ast_computer.hpp>
#include <buchar/ast/ast_node_factory.hpp>
#include <buchar/ast/ast_arithmetic.hpp>

// New IR + compiler + executor
#include <buchar/ast/ast_assembler_ir.hpp>
#include <buchar/ast/ast_assembler_compiler.hpp>
#include <buchar/ast/ast_assembler_exec.hpp>

namespace asmir = buchar::ast::assembler;

static bool run_script(buchar::ast::ASTComputer& machine, const std::string& script) {
    asmir::Program prog;
    asmir::CompileError cErr;
    asmir::CompileOptions cOpt{}; // defaults OK

    if (!asmir::compileScript(script, prog, cOpt, &cErr)) {
        std::cerr << "Compile error: " << cErr.message
                  << " at line " << cErr.line
                  << ", col " << cErr.column << "\n";
        return false;
    }

    asmir::ExecOptions eOpt{};
    asmir::ExecError eErr;
    if (!asmir::executeIR(prog, machine, eOpt, &eErr)) {
        std::cerr << "Exec error: " << eErr.message << "\n";
        return false;
    }
    return true;
}

int main() {
    std::printf("Buchar Demo - AST Assembler IR: STEP-BY-STEP (c) 1995-2025 North Bohemian Computing Factory\n");
    std::printf("Buchar's Universal Computational Hammer for Analysis and Research\n");

    // 0) Boilerplate
    buchar::ast::registerArithmeticNodes();
    buchar::ast::ASTComputer machine;

    std::cout << "=== Step 1: CREATE RA, BinaryOperatorASTNode ===\n";
    if (!run_script(machine, "CREATE RA, BinaryOperatorASTNode;")) return 1;
    assert(machine.getRegister(buchar::ast::Register::RA) != nullptr);
    std::cout << "  OK: RA is non-null, has "
              << machine.getRegister(buchar::ast::Register::RA)->getFieldDescriptors().size()
              << " fields\n\n";

    std::cout << "=== Step 2: CREATE RB, NumberASTNode ===\n";
    if (!run_script(machine, "CREATE RB, NumberASTNode;")) return 1;
    assert(machine.getRegister(buchar::ast::Register::RB) != nullptr);
    std::cout << "  OK: RB is non-null, has "
              << machine.getRegister(buchar::ast::Register::RB)->getFieldDescriptors().size()
              << " fields\n\n";

    std::cout << "=== Step 3: SETB Value, \"123\" ===\n";
    if (!run_script(machine, "SETB Value, \"123\";")) return 1;
    {
        double v = 0;
        bool got = machine.getRegister(buchar::ast::Register::RB)->getField("Value", v);
        assert(got);
        assert(v == 123.0);
        std::cout << "  OK: RB.Value == " << v << "\n\n";
    }

    std::cout << "=== Step 4: SETNODEA LHS, RB ===\n";
    if (!run_script(machine, "SETNODEA LHS, RB;")) return 1;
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
