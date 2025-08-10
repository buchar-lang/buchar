// code_checker.hpp
// This file is part of the Buchar project, a C++17 based syntax checker.
// It implements a syntax-rules-driven code checker that validates the syntax of input code based on predefined rules.

//--- Syntax-rules-driven Code Checker
#ifndef CODE_CHECKER_HPP
#define CODE_CHECKER_HPP

#include <iostream>
#include <string>
#include <memory>
#include <vector>
#include <unordered_set>
#include <fstream>
#include "Syntax/syntax_kernel.hpp" 
//#include "syntax_kernel.hpp"  // Include the syntax kernel header

const int recursionLimit = 400;

// -----------------------------------------------------------------------------
// This class implements a syntax checker that uses a set of rules to validate the syntax of a given input code.
// -----------------------------------------------------------------------------
class CodeChecker {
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

    //--- Logging and error functions
    void Log(const std::string& message, int verbosity);
    void Error(const std::string& message, int errorCode);
    //--- shared functions
    void GetChar();
    void SkipWhitespace();
    void GetSym();
    //--- ParseCode functions
    void prepareForCheck();           // fresh state before each run
    void finalizeCheck(bool success) noexcept; // cleanup + neutral state after    
    void analyzeCode(const PRule& targetRule, int& matchResult, int recursionTest);

public:
    // New constructor: takes both the start rule and the terminal set by const-ref
    CodeChecker(const PRule& sr,
                const std::unordered_set<std::string>& terms)
      : file(),                             // default-construct the ifstream
        currentChar('\0'),
        typeSymbol(TSymbolType::symEmpty),
        stringSymbol(),                     // empty string
        startRule(sr),                      // copy in the start rule
        terminalSymbols(terms),             // copy in the terminals
        isValid(false),
        n(0),
        line(1),
        column(0),
        logVerbosity(0),
        error(0)
    {};

    void setVerbosity(int verbosity);
    bool checkCode(const std::string& ProgramName);

    // Non-copyable (unique_ptr makes copy-ops implicitly deleted anyway).
    CodeChecker(const CodeChecker&)            = delete;
    CodeChecker& operator=(const CodeChecker&) = delete;
};

#endif //CODE_CHECKER_HPP