// code_parser.hpp
// This file is part of the Buchar project, a C++17 based syntax checker.
// It implements a syntax-rules-driven code parser that validates the syntax of input code based on predefined rules.

//--- Syntax-rules-driven Code Parser
#ifndef CODE_PARSER_HPP
#define CODE_PARSER_HPP

#include <iostream>
#include <string>
#include <memory>
#include <vector>
#include <unordered_set>
#include <fstream>
#include "Syntax/syntax_kernel.hpp" 
#include "AST/ast_kernel.hpp" // Include the AST kernel header for AST node definitions
#include "AST/ast_computer.hpp" // Include the AST computer header for AST operations
#include "AST/ast_assembler_engine.hpp" // Include the AST assembler engine header for code generation
//#include "syntax_kernel.hpp"  // Include the syntax kernel header

const int recursionLimit = 400;

// -----------------------------------------------------------------------------
// This class implements a syntax parser that uses a set of rules to validate the syntax of a given input code.
// -----------------------------------------------------------------------------
class CodeParser {
private:
    std::ifstream file; 
    unsigned char currentChar;
    TSymbolType typeSymbol;
    std::string stringSymbol;
    PRule startRule;
    std::unordered_set<std::string> terminalSymbols;
    bool isValid;
    int n;
    int line;
    int column;    
    int logVerbosity;
    int error;
    TCompilerState state;
    ASTComputer machine;
    ASTAssemblerEngine engine;

    //--- Logging and error functions
    void Log(const std::string& message, int verbosity);
    void Error(const std::string& message, int errorCode);
    //--- shared functions
    void GetChar();
    void SkipWhitespace();
    //--- ParseCode functions
    void GetSym();
    void AnalyzeCode(const PRule& targetRule, int& matchResult, int recursionTest);

public:
    // New constructor: takes both the start rule and the terminal set by const-ref
    CodeParser(const PRule& sr, const std::unordered_set<std::string>& terms);

    void setVerbosity(int verbosity);
    void parseCode(const std::string& ProgramName);
};

#endif //CODE_PARSER_HPP