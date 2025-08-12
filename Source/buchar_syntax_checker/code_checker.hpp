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
#include <optional>
#include "syntax/syntax_kernel.hpp" 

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
    int line;
    int column;    
    std::string currentLine_;         // raw chars of the current source line (original case)
    int symStartLine_  = 1;           // line where the current token starts
    int symStartCol_   = 1;           // column (1-based) where the current token starts
    int optLogVerbosity;
    bool optCopySources;
    int error;

    //--- Logging and error functions
    void Log(const std::string& message, int verbosity);
    void Error(const std::string& message, int errorCode);
    //--- shared functions
    void getChar();
    void skipWhitespace();
    void getSym();
    void drainLineToEOL();            // read until '\n' or EOF into currentLine_
    static std::string expandTabs(const std::string& s, int tabW = 4);
    static int visualColumnFor(const std::string& raw, int column1Based, int tabW = 4);
    static std::string caretLine(int visualCol);
    //--- ParseCode functions
    void prepareForCheck();           // fresh state before each run
    void finalizeCheck(bool success) noexcept; // cleanup + neutral state after    
    void analyzeCode(const PRule& targetRule, int& matchResult, int recursionTest);

public:
    // New constructor: takes both the start rule and the terminal set by const-ref
    CodeChecker(const PRule& sr, const std::unordered_set<std::string>& terms);

    void setVerbosity(int verbosity);
    void setCopySources(bool copy);
    bool checkCode(const std::string& ProgramName);

    // Non-copyable (unique_ptr makes copy-ops implicitly deleted anyway).
    CodeChecker(const CodeChecker&)            = delete;
    CodeChecker& operator=(const CodeChecker&) = delete;
};

#endif //CODE_CHECKER_HPP