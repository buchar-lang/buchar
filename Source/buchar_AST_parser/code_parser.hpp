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
    //int n;
    int line;
    int column;    
    std::string currentLine_;         // raw chars of the current source line (original case)
    int symStartLine_  = 1;           // line where the current token starts
    int symStartCol_   = 1;           // column (1-based) where the current token starts
    int optLogVerbosity;
    bool optCopySources;
    int error;
    ASTComputer machine;
    ASTAssemblerEngine engine;
    std::unique_ptr<BaseASTNode> rootNode;   // owns the whole AST; null until parse succeeds    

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
    void prepareForParse();           // fresh state before each run
    void finalizeParse(bool success) noexcept; // cleanup + neutral state after    
    void analyzeCode(const PRule& targetRule, int& matchResult, int recursionTest);
    void clearRootNode() noexcept;

public:
    // New constructor: takes both the start rule and the terminal set by const-ref
    CodeParser(const PRule& sr, const std::unordered_set<std::string>& terms);

    // Read-only view: nullptr if no AST is present.
    /*
    // Sample usage of root():
    for (const auto& file : testFiles) {
        codeParser.parseCode(file);
        if (auto* r = codeParser.root()) {
        printAST(*r, opt);
    }
    */
    [[nodiscard]] const BaseASTNode* root() const noexcept { return rootNode.get(); }

    // Editable handle: returns a reference to the owning unique_ptr so callers
    // can mutate or REPLACE the root safely (e.g., after a rewrite/differentiation).
    /*
    // Sample usage of rootHandle():
    if (auto* r = parser.root()) {
        auto newTree = differentiate(*r);            // returns unique_ptr<BaseASTNode>
        parser.rootHandle() = std::move(newTree);    // replace root
    }
    */
    [[nodiscard]] std::unique_ptr<BaseASTNode>& rootHandle() noexcept { return rootNode; }

    std::optional<std::string> currentIdentifier() const {
        if (stringSymbol.empty()) return std::nullopt;
        return stringSymbol;
    }
    std::optional<std::string> currentLiteral() const {
        if (currentChar == '\0') return std::nullopt;          // your EOF sentinel
        std::string s;
        s.push_back(static_cast<char>(currentChar));           // make a 1-char string
        return s;
    }

    void setVerbosity(int verbosity);
    void setCopySources(bool copy);
    bool parseCode(const std::string& ProgramName);

    // Non-copyable (unique_ptr makes copy-ops implicitly deleted anyway).
    CodeParser(const CodeParser&)            = delete;
    CodeParser& operator=(const CodeParser&) = delete;
};

#endif //CODE_PARSER_HPP