// =============================================
// File: src/examples/ast/02_ast_engine.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include <cstdio>
#include <iostream>
#include <string>

#include <buchar/ast/ast_computer.hpp>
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
    asmir::CompileError cerr;
    asmir::CompileOptions copts; // use defaults; no SourceLocation* here

    if (!asmir::compileScript(script, prog, copts, &cerr)) {
        std::cerr << "Compile error: " << cerr.message
                  << " at line " << cerr.line
                  << ", col " << cerr.column << "\n";
        return false;
    }

    // 2) Execute the IR against the ASTComputer
    asmir::ExecOptions eOpt{}; // no placeholders used here; defaults are fine
    asmir::ExecError eErr;

    if (!asmir::executeIR(prog, machine, eOpt, &eErr)) {
        std::cerr << "Exec error: " << eErr.message << "\n";
        return false;
    }

    return true;
}

int main() {
    std::printf("Buchar Demo - AST Assembler IR (Compiler + Executor) "
                "(c) 1995-2025 North Bohemian Computing Factory\n");
    std::printf("Buchar's Universal Computational Hammer for Analysis and Research\n\n");

    std::printf("Initialization\n");
    std::printf("- Registering Arithmetic AST Nodes\n");
    buchar::ast::registerArithmeticNodes();
    std::printf("- Initializing AST Computer\n");
    buchar::ast::ASTComputer machine;

    {
        const char* script =
            "CREATE RA, NumberASTNode;"
            "SETA Value, 3.14;";
        std::printf("\nRunning script: '%s'\n", script);
        if (!run_script(machine, script)) return 1;

        std::printf("- Script executed successfully\n");
        std::printf("Inspecting Registers\n");
        auto numNodeA = machine.getRegister(buchar::ast::Register::RA);
        if (!numNodeA) {
            std::cerr << "- Error: NumberASTNode not found in register RA\n";
            return 1;
        }
        double val{};
        numNodeA->getField("Value", val);
        std::cout << "- (RA).NumberAST.Value = " << val << "\n";
    }

    {
        const char* script =
            "PUSH RA;"
            "POP RB;"
            "SETB Value, 2.71;";
        std::printf("\nRunning script: '%s'\n", script);
        if (!run_script(machine, script)) return 1;

        auto numNodeB = machine.getRegister(buchar::ast::Register::RB);
        if (!numNodeB) {
            std::cerr << "- Error: NumberASTNode not found in register RB\n";
            return 1;
        }
        double val{};
        numNodeB->getField("Value", val);
        std::cout << "- (RB).NumberAST.Value = " << val << "\n";
    }

    {
        const char* script =
            "CREATE RC, VariableASTNode;"
            "SETC Identifier, x;";
        std::printf("\nRunning script: '%s'\n", script);
        if (!run_script(machine, script)) return 1;

        auto varNodeC = machine.getRegister(buchar::ast::Register::RC);
        if (!varNodeC) {
            std::cerr << "- Error: VariableASTNode not found in register RC\n";
            return 1;
        }
        std::string id;
        varNodeC->getField("Identifier", id);
        std::cout << "- (RC).VariableASTNode.Identifier = " << id << "\n";
    }

    {
        const char* script =
            "CREATE RA, NumberASTNode;"
            "SETA Value, 26217;"
            "PUSH RA;"
            "POP RB;"
            "CREATE RC, VariableASTNode;"
            "SETC Identifier, MyVariable;";
        std::printf("\nRunning script: '%s'\n", script);
        if (!run_script(machine, script)) return 1;

        auto numNodeB2 = machine.getRegister(buchar::ast::Register::RB);
        if (!numNodeB2) {
            std::cerr << "- Error: NumberASTNode not found in register RB\n";
            return 1;
        }
        double val{};
        numNodeB2->getField("Value", val);
        std::cout << "- (RB).NumberAST.Value = " << val << "\n";

        auto varNodeC2 = machine.getRegister(buchar::ast::Register::RC);
        if (!varNodeC2) {
            std::cerr << "- Error: VariableASTNode not found in register RC\n";
            return 1;
        }
        std::string id;
        varNodeC2->getField("Identifier", id);
        std::cout << "- (RC).VariableASTNode.Identifier = " << id << "\n";
    }

    std::printf("\nAll done.\n");
    return 0;
}
