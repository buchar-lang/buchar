//--- bucharp.cpp --------------------------

#include <string>
#include <memory>
#include <iostream>
#include <vector>
#include <fstream>
#include <cstring> // Required for strcmp()
#include <cxxopts.hpp> // Include the cxxopts header for command line options parsing
#include <buchar/ast/ast_node_print.hpp>
#include <buchar/ast/ast_arithmetic.hpp>
#include <buchar/syntax/syntax_parser.hpp> // Include the Syntax Parser header
#include <buchar/parser/code_parser.hpp> // Include the Syntax-rules-driven Code Parser

static void PrintLine(std::string_view s) {
    std::printf("%.*s\n", (int)s.size(), s.data());
}

int main(int argc, char* argv[]) {
    cxxopts::Options options("bucharx", "Buchar Code Parser");
    printf("Buchar Code Parser v5.0 (c) 1995-2025 North Bohemian Computing Factory\n");
    printf("Buchar's Universal Computational Hammer for Analysis and Research\n");

    options.add_options()
        ("s,syntax", "Syntax file", cxxopts::value<std::string>())
        ("p,print", "Print syntax rules", cxxopts::value<bool>()->default_value("false"))
        ("c,copy", "Copy source files code to console while compiling", cxxopts::value<bool>()->default_value("false"))
        ("printcode", "Print AST Assembler code in nodes", cxxopts::value<bool>()->default_value("false"))
        ("v,verbosity", "Verbosity level (0..2)", cxxopts::value<int>()->default_value("0"))
        ("files", "Test code files", cxxopts::value<std::vector<std::string>>())
        ("h,help", "Print usage");

    options.parse_positional({"files"});
    options.positional_help("<test_code_files>...");
    options.allow_unrecognised_options();

    cxxopts::ParseResult result;
    try {
        result = options.parse(argc, argv);

        if (result.count("help") || !result.count("syntax")) {
            std::cout << options.help() << std::endl;
            return 0;
        }
    } catch (const std::exception& e) {
        std::cerr << "Error parsing options: " << e.what() << std::endl;
        std::cerr << options.help() << std::endl;
        return 1;
    }

    // Extract command line options
    std::string syntaxFile = result["syntax"].as<std::string>();
    bool printSyntax = result["print"].as<bool>();
    int verbosity = result["verbosity"].as<int>();
    bool printCode = result["printcode"].as<bool>();
    bool copySources = result["copy"].as<bool>();

    std::cout << "printSyntax = " << printSyntax << std::endl;
    std::cout << "printCode = " << printCode << std::endl;
    std::cout << "copySources = " << copySources << std::endl;

    // Initialize the syntax parser
    buchar::syntax::SyntaxParser syntaxParser;
    try {
        buchar::ast::ASTNodeFactory::setCaseSensitive(false); // enable case-insensitive lookups
        buchar::ast::registerArithmeticNodes();

        syntaxParser.setVerbosity(verbosity);
        syntaxParser.setPrintCode(printCode); // Enable printing of AST Assembler code in nodes
        syntaxParser.parseSyntaxFile(syntaxFile);
        if (printSyntax) {
            syntaxParser.printSyntax();
        }
    } catch (const std::exception& e) {
        std::cerr << "Error syntax parsing: " << e.what() << std::endl;
        return 2;
    }

    // Initialize the code parser
    buchar::parser::CodeParser codeParser(syntaxParser.getStartRule(), syntaxParser.getTerminals());
    codeParser.setVerbosity(verbosity);
    codeParser.setCopySources(copySources);
    buchar::ast::ASTPrintOptions opt;
    opt.print = PrintLine;      // use callback instead of ostream
    std::vector<std::string> testFiles;
    if (result.count("files")) {
        testFiles = result["files"].as<std::vector<std::string>>();
    }

    // Parse each test file
    for (const auto& path : testFiles) {
        printf("\n");
        try {
            if (!codeParser.parseCode(path)) {
                std::cerr << "Failed to parse: " << path << "\n";
                continue; // safe to proceed; internal state is reset
            }
        } catch (const std::exception& e) {
            std::cerr << "Error code parsing: " << e.what() << std::endl;
            continue;
        }
        if (const auto* r = codeParser.root()) {
            printAST(*r, opt);
        }
    }

    // End of parsing
    printf("All done.\n");
    return 0;

}
//--- bucharp.cpp --------------------------