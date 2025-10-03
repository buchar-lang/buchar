// =============================================
// File: src/examples/ast/04_ast_setnode.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include <cassert>
#include <cstdio>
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
    // 1) Compile DSL → IR
    asmir::Program prog;
    asmir::CompileError cErr;
    asmir::CompileOptions cOpt{}; // defaults fine here

    if (!asmir::compileScript(script, prog, cOpt, &cErr)) {
        std::cerr << "Compile error: " << cErr.message
                  << " at line " << cErr.line
                  << ", col " << cErr.column << "\n";
        return false;
    }

    // 2) Execute IR on the ASTComputer
    asmir::ExecOptions eOpt{};
    asmir::ExecError eErr;
    if (!asmir::executeIR(prog, machine, eOpt, &eErr)) {
        std::cerr << "Exec error: " << eErr.message << "\n";
        return false;
    }
    return true;
}

int main() {
    std::printf("Buchar Demo - AST Assembler IR: SETNODE (c) 1995-2025 North Bohemian Computing Factory\n");
    std::printf("Buchar's Universal Computational Hammer for Analysis and Research\n\n");

    std::printf("Initialization\n");
    std::printf("- Registering Arithmetic AST Nodes\n");
    buchar::ast::registerArithmeticNodes();

    std::printf("- Initializing AST Computer\n");
    buchar::ast::ASTComputer machine;

    // 1) Create a binary, create two numbers, set their fields
    std::printf(
        "Running script: "
        "'CREATE RA, BinaryOperatorASTNode; CREATE RB, NumberASTNode; "
        "SETB Value, \"21\"; SETA Operator, \"+\"; CREATE RC, NumberASTNode; "
        "SETC Value, \"7\";'\n"
    );
    {
        const char* script = R"(
            CREATE RA, BinaryOperatorASTNode;
            CREATE RB, NumberASTNode;
            SETB Value, "21";
            SETA Operator, "+";
            CREATE RC, NumberASTNode;
            SETC Value, "7";
        )";
        if (!run_script(machine, script)) return 1;
    }

    std::printf("Inspecting Registers\n");
    auto nodeRA = machine.getRegister(buchar::ast::Register::RA);
    auto nodeRB = machine.getRegister(buchar::ast::Register::RB);
    auto nodeRC = machine.getRegister(buchar::ast::Register::RC);

    double val = 0.0;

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

    std::printf("- Getting the binary operator fields\n");
    auto* bin = machine.getRegister(buchar::ast::Register::RA);
    if (!bin) {
        std::cerr << "- Error: BinaryOperatorASTNode not found in register RA\n";
        return 1;
    }

    buchar::ast::BaseASTNode* lhs = nullptr;
    buchar::ast::BaseASTNode* rhs = nullptr;

    std::printf("- Getting bin.LHS field\n");
    bin->getField("LHS", lhs);
    std::printf("- Getting bin.RHS field\n");
    bin->getField("RHS", rhs);

    if (lhs) std::cout << "- (RA).BinaryOperatorASTNode.LHS is set\n";
    else     std::cout << "- (RA).BinaryOperatorASTNode.LHS is null\n";

    if (rhs) std::cout << "- (RA).BinaryOperatorASTNode.RHS is set\n";
    else     std::cout << "- (RA).BinaryOperatorASTNode.RHS is null\n";

    // 2) Wire children using SETNODE
    std::printf("Running script: 'SETNODEA LHS, RB; SETNODEA RHS, RC;'\n");
    {
        const char* script = R"(
            SETNODEA LHS, RB;
            SETNODEA RHS, RC;
        )";
        if (!run_script(machine, script)) return 1;
    }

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

    std::cout << "SETNODEA worked: both children attached.\n";
    std::cout << "All done.\n\n";
    return 0;
}
