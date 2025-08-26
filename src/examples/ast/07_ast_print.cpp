// =============================================
// File: src\examples\ast\07_ast_print.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include <cstdio>
#include <memory>

#include <buchar/ast/ast_kernel.hpp>
#include <buchar/ast/ast_arithmetic.hpp>
#include <buchar/ast/ast_node_print.hpp>

static void PrintLine(std::string_view s) {
    std::printf("%.*s\n", (int)s.size(), s.data());
}

int main() {
    printf("Buchar Demo - AST Node Factory PRINT (c) 1995-2025 North Bohemian Computing Factory\n");
    printf("Buchar's Universal Computational Hammer for Analysis and Research\n");
    buchar::ast::registerArithmeticNodes(); // also fills factory id→name mapping now

    // Build AST: x + (-42)
    auto num42 = std::make_unique<buchar::ast::NumberASTNode>(42.0);
    auto neg   = std::make_unique<buchar::ast::UnaryOperatorASTNode>("-", std::move(num42));
    auto varX  = std::make_unique<buchar::ast::VariableASTNode>("x");
    auto root  = std::make_unique<buchar::ast::BinaryOperatorASTNode>("+", std::move(neg), std::move(varX));

    buchar::ast::ASTPrintOptions opt;
    opt.print = PrintLine;      // use callback instead of ostream
    // opt.fieldFilter = ...     // optional

    // ostream is ignored if opt.print is set, but we pass one for API completeness
    printAST(*root, opt);

    printf("All done.\n\n");
    return 0;
}
