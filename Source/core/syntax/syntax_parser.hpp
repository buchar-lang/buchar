// syntax_parser.hpp
// This file is part of the Buchar project, which implements a syntax parser
// using a syntax-rules-driven approach. The parser is designed to analyze and
// validate syntax based on predefined rules, and it is capable of handling
// various programming constructs.

//--- Syntax Parser
#ifndef BUCHAR_SYNTAX_PARSER_HPP
#define BUCHAR_SYNTAX_PARSER_HPP

#include <iostream>
#include <string>
#include <memory>
#include <vector>
#include <unordered_set>
#include <fstream>
#include "syntax_kernel.hpp" 

namespace buchar::syntax {

// -----------------------------------------------------------------------------
// This class implements a syntax checker that uses a set of rules to validate the syntax of a given input code.
// -----------------------------------------------------------------------------
class SyntaxParser {
private:
    std::ifstream file; 
    unsigned char currentChar;
    TSymbolType typeSymbol;
    std::string stringSymbol;
    PRule listRule, endRule, startRule;
    PNode startNode, endNode;
    std::unordered_set<std::string> terminalSymbols;
    bool isValid;
    int line = 1;
    int column = 0;    
    int rulesCount = 0;
    int optLogVerbosity; // Verbosity level for log output
    bool optPrintSyntax; // Flag to control printing of syntax in nodes

    int error = 0;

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
public:
    SyntaxParser(); // Constructor

    // Return the shared_ptr by const‐reference (no extra copy of the set, 
    // only one ref-count bump on the shared_ptr itself when you bind to a local PRule)
    const PRule& getStartRule() const noexcept;

    // Return the terminal set by const‐reference (no copy)
    const std::unordered_set<std::string>& getTerminals() const noexcept;

    void setVerbosity(int verbosity);
    void setPrintSyntax(bool print);

    //--- ParseSyntax functions
    void ParseSyntaxFile(const std::string& fileName);
    void ParseSyntaxString(const std::string& syntaxString);
    void ParseSyntaxStream(std::istream& inputStream);
    void ParseSyntax(const std::string& SyntaxeName);
    void PrintSyntax();    
};

} // namespace buchar::syntax

#endif //BUCHAR_SYNTAX_PARSER_HPP