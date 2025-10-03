// =============================================
// File: src/examples/ast/06_ast_placeholders.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

// Simple, self-contained demo for testing `#` and `$` placeholder resolution
// using the new Assembler IR + compiler + executor.

#include <cassert>
#include <iostream>
#include <optional>
#include <string>

#include <buchar/ast/ast_computer.hpp>
#include <buchar/ast/ast_node_factory.hpp>
#include <buchar/ast/ast_arithmetic.hpp>

// New IR stack
#include <buchar/ast/ast_assembler_ir.hpp>
#include <buchar/ast/ast_assembler_compiler.hpp>
#include <buchar/ast/ast_assembler_exec.hpp>

namespace asmir = buchar::ast::assembler;

// A tiny fake "parser" whose current identifier/literal the executor should use.
struct FakeParser {
    std::string ident;   // what '#' should expand to
    std::string literal; // what '$' should expand to

    std::optional<std::string> currentIdentifier() const {
        if (ident.empty()) return std::nullopt;
        return ident;
    }
    std::optional<std::string> currentLiteralText() const {
        if (literal.empty()) return std::nullopt;
        return literal;
    }
};

static bool run_script(buchar::ast::ASTComputer& machine,
                       const std::string& script,
                       const asmir::ExecOptions& eOpt)
{
    asmir::Program prog;
    asmir::CompileError cErr;
    asmir::CompileOptions cOpt{}; // defaults OK

    if (!asmir::compileScript(script, prog, cOpt, &cErr)) {
        std::cerr << "Compile error: " << cErr.message
                  << " at line " << cErr.line
                  << ", col " << cErr.column << "\n";
        return false;
    }

    asmir::ExecError eErr;
    if (!asmir::executeIR(prog, machine, eOpt, &eErr)) {
        std::cerr << "Exec error: " << eErr.message << "\n";
        return false;
    }
    return true;
}

int main() {
    std::printf("Buchar Demo - AST Assembler IR PLACEHOLDERS (c) 1995-2025 North Bohemian Computing Factory\n");
    std::printf("Buchar's Universal Computational Hammer for Analysis and Research\n");
    std::cout << "=== Placeholder Resolution Demo ===\n";

    // 0) Register node types used in the demo
    buchar::ast::registerArithmeticNodes();

    // 1) Prepare machine
    buchar::ast::ASTComputer machine;

    // 2) Prepare exec options (we will tweak resolvers/static values per test)
    FakeParser parser;
    asmir::ExecOptions execOpt{};
    execOpt.dollarResolver = [&parser]() -> std::optional<std::string> {
        return parser.currentIdentifier();
    };
    execOpt.hashResolver   = [&parser]() -> std::optional<std::string> {
        return parser.currentLiteralText();
    };

    // ------------------------------------------------------------
    // Test A: live resolvers — SETB Identifier, #   and   SETC Value, $
    // (match the original demo mapping: '#' -> identifier, '$' -> literal)
    // ------------------------------------------------------------
    std::cout << "\n[Test A] Live resolvers for # and $\n";
    
    if (!run_script(machine, R"( CREATE RB, VariableASTNode; )", execOpt)) return 1;
    parser.ident = "alpha";
    if (!run_script(machine, R"( SETB Identifier, #; )", execOpt)) return 1;

    {
        std::string identifier;
        auto* var = machine.getRegister(buchar::ast::Register::RB);
        assert(var && "RB should hold VariableASTNode");
        bool ok = var->getField("Identifier", identifier);
        assert(ok && identifier == "alpha");
        std::cout << "  RB.Identifier = " << identifier << " (expected 'alpha')\n";
    }

    if (!run_script(machine, R"( CREATE RC, NumberASTNode; )", execOpt)) return 1;
    parser.literal = "3.14";
    if (!run_script(machine, R"( SETC Value, $; )", execOpt)) return 1;

    {
        double val = 0.0;
        auto* num = machine.getRegister(buchar::ast::Register::RC);
        assert(num && "RC should hold NumberASTNode");
        bool ok = num->getField("Value", val);
        assert(ok && val == 3.14);
        std::cout << "  RC.Value = " << val << " (expected 3.14)\n";
    }

    // ------------------------------------------------------------
    // Test B: quoted '#'/ '$' are treated as literals
    // ------------------------------------------------------------
    std::cout << "\n[Test B] Quoted placeholders are literals\n";
    if (!run_script(machine, R"( CREATE RB, VariableASTNode; )", execOpt)) return 1;
    if (!run_script(machine, R"( SETB Identifier, "#"; )", execOpt)) return 1;

    {
        std::string identifier;
        auto* var = machine.getRegister(buchar::ast::Register::RB);
        bool ok = var->getField("Identifier", identifier);
        assert(ok && identifier == "#");
        std::cout << "  RB.Identifier = '" << identifier << "' (expected '#')\n";
    }

    // ------------------------------------------------------------
    // Test C: fall back to static placeholders if resolvers missing
    // ------------------------------------------------------------
    std::cout << "\n[Test C] Static placeholders (no resolvers)\n";
    execOpt.hashResolver  = {};
    execOpt.dollarResolver = {};
    execOpt.staticHash   = std::string("beta");
    execOpt.staticDollar = std::string("42");

    if (!run_script(machine, R"( CREATE RB, VariableASTNode; )", execOpt)) return 1;
    if (!run_script(machine, R"( SETB Identifier, #; )", execOpt)) return 1;
    {
        std::string identifier;
        auto* var = machine.getRegister(buchar::ast::Register::RB);
        bool ok = var->getField("Identifier", identifier);
        assert(ok && identifier == "beta");
        std::cout << "  RB.Identifier = " << identifier << " (expected 'beta')\n";
    }

    if (!run_script(machine, R"( CREATE RC, NumberASTNode; )", execOpt)) return 1;
    if (!run_script(machine, R"( SETC Value, $; )", execOpt)) return 1;
    {
        double val = 0.0;
        auto* num = machine.getRegister(buchar::ast::Register::RC);
        bool ok = num->getField("Value", val);
        assert(ok && val == 42.0);
        std::cout << "  RC.Value = " << val << " (expected 42)\n";
    }

    // ------------------------------------------------------------
    // Test D: error when placeholder is unset and no static value provided
    // ------------------------------------------------------------
    std::cout << "\n[Test D] Unset placeholder should fail\n";
    execOpt.hashResolver = {};
    execOpt.dollarResolver = {};
    execOpt.staticHash.reset();
    execOpt.staticDollar.reset();

    // Compile + execute and expect failure (no exception; check bool)
    {
        asmir::Program prog;
        asmir::CompileError cErr;
        asmir::CompileOptions cOpt{};
        bool compiled = asmir::compileScript(R"( SETB Identifier, #; )", prog, cOpt, &cErr);
        assert(compiled && "Compilation should succeed; failure would indicate parser bug.");

        asmir::ExecError eErr;
        bool ok = asmir::executeIR(prog, machine, execOpt, &eErr);
        assert(!ok && "Execution should fail when '#' is unset");
        std::cout << "  Caught expected exec failure: " << eErr.message << "\n";
    }

    // ------------------------------------------------------------
    // (Optional) sanity: regular string assignment still works
    // ------------------------------------------------------------
    std::cout << "\n[Sanity] Regular string assignment still works\n";
    if (!run_script(machine, R"( CREATE RB, VariableASTNode; SETB Identifier, "plain"; )", execOpt)) return 1;
    {
        std::string identifier;
        auto* var = machine.getRegister(buchar::ast::Register::RB);
        bool ok = var->getField("Identifier", identifier);
        assert(ok && identifier == "plain");
        std::cout << "  RB.Identifier = " << identifier << " (expected 'plain')\n";
    }

    std::cout << "All placeholder tests passed.\n";
    std::cout << "All done.\n\n";
    return 0;
}
