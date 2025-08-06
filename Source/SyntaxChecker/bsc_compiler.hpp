//--- Syntax-rules-driven Syntax Checker
#ifndef SYNTAX_CHECKER_HPP
#define SYNTAX_CHECKER_HPP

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
class Compiler {
private:
    std::ifstream file; 
    unsigned char currentChar;
    TSymbolType typeSymbol;
    std::string stringSymbol;
    PRule listRule, endRule, startRule;
    PNode startNode, endNode;
    std::unordered_set<std::string> terminalSymbols;
    bool isValid;
    int n = 0;
    int line = 1;
    int column = 0;    
    int logVerbosity = 0; // Verbosity level for log output
    int error = 0;
    TCompilerState state = TCompilerState::csIdle;

    //--- Logging and error functions
    void Log(const std::string& message, int verbosity);
    void Error(const std::string& message, int errorCode);
    //--- shared functions
    void GetChar();
    void SkipWhitespace();
    //--- ParseSyntax functions
    void GetSyntaxSym(); 
    void FindRule(const std::string& S, PRule& h);
    void TermNode(PNode& startNode, PNode& endNode, PNode& r);
    void FactorNode(PNode& startNode, PNode& endNode);
    void ExpressionNode(PNode& startNode, PNode& endNode);
    void PrintNodes(const PNode printNode, const PNode stopNode, int depth = 0);
    void PrintRules(const PRule printRule);
    //--- ParseCode functions
    void GetProgramSym();
    void AnalyzeCode(const PRule& targetRule, int& matchResult, int recursionTest);
public:
    Compiler() : currentChar('\0'), typeSymbol(TSymbolType::symEmpty), isValid(false), startNode(nullptr), endNode(nullptr) {
        listRule = nullptr;
        endRule = nullptr;
        startRule = nullptr;
    };

    void setVerbosity(int verbosity);
    void ParseSyntax(const std::string& SyntaxeName);
    void PrintSyntax();
    void ParseCode(const std::string& ProgramName);
};

#endif //SYNTAX_CHECKER_HPP