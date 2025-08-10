//--- bucharx.cpp --------------------------

#include <string>
#include <memory>
#include <iostream>
#include <vector>
#include <fstream>
#include <cstring> // Required for strcmp()
#include <cxxopts.hpp> // Include the cxxopts header for command line options parsing
#include "Syntax/syntax_parser.hpp" // Include the Syntax Parser header
#include "code_checker.hpp" // Include the Syntax-rules-driven Syntax Checker

int main(int argc, char* argv[]) {
    cxxopts::Options options("bucharx", "Buchar Syntax Checker");
    printf("Buchar Syntax Checker v5.0 (c) 1995-2025 North Bohemian Computing Factory\n");
    printf("Buchar's Universal Computational Hammer for Analysis and Research\n");

    options.add_options()
        ("s,syntax", "Syntax file", cxxopts::value<std::string>())
        ("p,print", "Print syntax rules", cxxopts::value<bool>()->default_value("false"))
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

    try {
        std::string syntaxFile = result["syntax"].as<std::string>();
        bool printSyntax = result["print"].as<bool>();
        int verbosity = result["verbosity"].as<int>();
        std::vector<std::string> testFiles;
        if (result.count("files")) {
            testFiles = result["files"].as<std::vector<std::string>>();
        }

        SyntaxParser syntaxParser;
        syntaxParser.setVerbosity(verbosity);
        syntaxParser.ParseSyntax(syntaxFile);
        if (printSyntax) syntaxParser.PrintSyntax();

        CodeChecker codeChecker(syntaxParser.getStartRule(), syntaxParser.getTerminals());

        for (const auto& file : testFiles) {
            codeChecker.checkCode(file);
        }

        printf("All done.\n");
        return 0;
    } catch (const std::exception& e) {
        std::cerr << "Error code checking: " << e.what() << std::endl;
    }
}
//--- bucharx.cpp --------------------------