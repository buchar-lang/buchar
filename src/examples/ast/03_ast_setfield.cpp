// =============================================
// File: src/examples/ast/03_ast_setfield.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include <cstdio>
#include <iostream>
#include <cassert>

#include <buchar/ast/ast_computer.hpp>
#include <buchar/ast/ast_node_factory.hpp>
#include <buchar/ast/ast_arithmetic.hpp>

// New IR + compiler + executor
#include <buchar/ast/ast_assembler_ir.hpp>
#include <buchar/ast/ast_assembler_compiler.hpp>
#include <buchar/ast/ast_assembler_exec.hpp>

namespace asmir = buchar::ast::assembler;

static bool run_script(buchar::ast::ASTComputer& machine,
                       const std::string& script)
{
    // 1) Compile the assembler DSL to IR
    asmir::Program prog;
    asmir::CompileError cErr;
    asmir::CompileOptions cOpt{}; // defaults OK for demo

    if (!asmir::compileScript(script, prog, cOpt, &cErr)) {
        std::cerr << "Compile error: " << cErr.message
                  << " at line " << cErr.line
                  << ", col " << cErr.column << "\n";
        return false;
    }

    // 2) Execute on the ASTComputer
    asmir::ExecOptions eOpt{};
    asmir::ExecError eErr;
    if (!asmir::executeIR(prog, machine, eOpt, &eErr)) {
        std::cerr << "Exec error: " << eErr.message << "\n";
        return false;
    }
    return true;
}

int main() {
    std::printf("Buchar Demo - AST Assembler IR: SETFIELD (c) 1995-2025 North Bohemian Computing Factory\n");
    std::printf("Buchar's Universal Computational Hammer for Analysis and Research\n\n");

    buchar::ast::registerArithmeticNodes();

    buchar::ast::ASTComputer machine;

    // Build:
    //   RA = BinaryOperatorASTNode
    //   RB = Number(21)
    //   RC = Number(7)
    {
        const char* script = R"(
            CREATE RA, BinaryOperatorASTNode;
            CREATE RB, NumberASTNode;
            SETB Value, 21;
            SETA Operator, "+";
            CREATE RC, NumberASTNode;
            SETC Value, 7;
        )";
        if (!run_script(machine, script)) return 1;
    }

    // Wire children with SETNODE
    {
        const char* script = R"(
            SETNODEA LHS, RB;
            SETNODEA RHS, RC;
        )";
        if (!run_script(machine, script)) return 1;
    }

    // Fetch them back and inspect
    auto* bin = machine.getRegister(buchar::ast::Register::RA);
    assert(bin && "BinaryOperatorASTNode should be in RA");

    buchar::ast::BaseASTNode* lhs = nullptr;
    buchar::ast::BaseASTNode* rhs = nullptr;
    bin->getField("LHS", lhs);
    bin->getField("RHS", rhs);

    assert(lhs && rhs);

    double v1 = 0.0, v2 = 0.0;
    lhs->getField("Value", v1);  // yields 21
    rhs->getField("Value", v2);  // yields 7

    std::cout << "LHS=" << v1 << ", RHS=" << v2 << "\n";  // prints “LHS=21, RHS=7”
    std::cout << "All done.\n\n";
    return 0;
}
