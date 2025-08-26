// =============================================
// File: src\examples\ast\06_ast_placeholders.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

// Simple, self-contained demo for testing `#` and `$` placeholder resolution
// in ASTAssemblerEngine's SETA/SETB/SETC instructions.

#include <buchar/ast/ast_assembler_engine.hpp>
#include <buchar/ast/ast_computer.hpp>
#include <buchar/ast/ast_node_factory.hpp>
#include <buchar/ast/ast_arithmetic.hpp>

#include <iostream>
#include <cassert>
#include <optional>
#include <stdexcept>

// A tiny fake "parser" whose current identifier/literal the engine should use.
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

int main() {
    printf("Buchar Demo - AST Assembler Engine PLACEHOLDERS (c) 1995-2025 North Bohemian Computing Factory\n");
    printf("Buchar's Universal Computational Hammer for Analysis and Research\n");
    std::cout << "=== Placeholder Resolution Demo ===\n";

    // 0) Register node types used in the demo
    buchar::ast::registerArithmeticNodes();

    // 1) Prepare machine + engine
    buchar::ast::ASTComputer machine;
    buchar::ast::ASTAssemblerEngine engine(machine);

    // 2) Bind resolvers to a fake parser (live values)
    FakeParser parser;
    engine.bindHashResolver([&parser]{ return parser.currentIdentifier(); });  // '#'
    engine.bindDollarResolver([&parser]{ return parser.currentLiteralText(); }); // '$'

    // ------------------------------------------------------------
    // Test A: live resolvers — SETB Name, #   and   SETC Value, $
    // ------------------------------------------------------------
    std::cout << "\n[Test A] Live resolvers for # and $\n";
    engine.run(R"( CREATE RB, VariableASTNode; )");
    parser.ident = "alpha";
    engine.run(R"( SETB Identifier, #; )");

    {
        std::string identifier;
        auto* var = machine.getRegister(buchar::ast::Register::RB);
        assert(var && "RB should hold VariableASTNode");
        bool ok = var->getField("Identifier", identifier);
        assert(ok && identifier == "alpha");
        std::cout << "  RB.Identifier = " << identifier << " (expected 'alpha')\n";
    }

    engine.run(R"( CREATE RC, NumberASTNode; )");
    parser.literal = "3.14";
    engine.run(R"( SETC Value, $; )");

    {
        double val = 0.0;
        auto* num = machine.getRegister(buchar::ast::Register::RC);
        assert(num && "RC should hold NumberASTNode");
        bool ok = num->getField("Value", val); // engine stores strings; getter converts for us
        assert(ok && val == 3.14);
        std::cout << "  RC.Value = " << val << " (expected 3.14)\n";
    }

    // ------------------------------------------------------------
    // Test B: quoted '#'/ '$' are treated as literals
    // ------------------------------------------------------------
    std::cout << "\n[Test B] Quoted placeholders are literals\n";
    engine.run(R"( CREATE RB, VariableASTNode; )");
    engine.run(R"( SETB Identifier, "#"; )");

    {
        std::string identifier;
        auto* var = machine.getRegister(buchar::ast::Register::RB);
        bool ok = var->getField("Identifier", identifier);
        assert(ok && identifier == "#");
        std::cout << "  RB.Identifier = '" << identifier << "' (expected '#')\n";
    }

    // ------------------------------------------------------------
    // Test C: fall back to engine "static" placeholders if resolver missing
    // ------------------------------------------------------------
    std::cout << "\n[Test C] Static placeholders (no resolvers)\n";
    engine.clearResolvers(); // simulate no live parser available
    engine.setPlaceholderHash(std::string("beta"));
    engine.setPlaceholderDollar(std::string("42"));

    engine.run(R"( CREATE RB, VariableASTNode; )");
    engine.run(R"( SETB Identifier, #; )");
    {
        std::string identifier;
        auto* var = machine.getRegister(buchar::ast::Register::RB);
        bool ok = var->getField("Identifier", identifier);
        assert(ok && identifier == "beta");
        std::cout << "  RB.Identifier = " << identifier << " (expected 'beta')\n";
    }

    engine.run(R"( CREATE RC, NumberASTNode; )");
    engine.run(R"( SETC Value, $; )");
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
    std::cout << "\n[Test D] Unset placeholder should throw\n";
    engine.clearResolvers();
    engine.setPlaceholderHash(std::nullopt);
    engine.setPlaceholderDollar(std::nullopt);

    bool threw = false;
    try {
        engine.run(R"( SETB Identifier, #; )");
    } catch (const std::exception& ex) {
        threw = true;
        std::cout << "  Caught expected error: " << ex.what() << "\n";
    }
    assert(threw && "SETB Identifier, # should throw when # is unset");

    // ------------------------------------------------------------
    // (Optional) sanity: original behavior still fine (no placeholders)
    // ------------------------------------------------------------
    std::cout << "\n[Sanity] Regular string assignment still works\n";
    engine.run(R"( CREATE RB, VariableASTNode; SETB Identifier, "plain"; )");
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
