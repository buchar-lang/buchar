// code_parser.hpp
// This file is part of the Buchar project, a C++17 based syntax checker.
// It implements a syntax-rules-driven code parser that validates the syntax of input code based on predefined rules.

//--- Syntax-rules-driven Code Parser
#ifndef BUCHAR_CODE_PARSER_HPP
#define BUCHAR_CODE_PARSER_HPP

#include <iostream>
#include <string>
#include <memory>
#include <vector>
#include <unordered_set>
#include <fstream>
#include <buchar/syntax/syntax_kernel.hpp>
#include <buchar/ast/ast_kernel.hpp> // Include the AST kernel header for AST node definitions
#include <buchar/ast/ast_computer.hpp> // Include the AST computer header for AST operations
#include <buchar/ast/ast_assembler_engine.hpp> // Include the AST assembler engine header for code generation

// Forward declarations only
namespace buchar {
  namespace lex {    
    struct TToken;
    enum class TTokenKind : int;
  }
  namespace syntax {
    struct TRule;
    enum class TSymbolType : int;   // must match the underlying type in the definition
  }
  namespace ast {
    class BaseASTNode;
    class ASTNodeA;
    class ASTNodeB;
  }
}

namespace buchar::parser {

inline constexpr int recursionLimit = 400;

// -----------------------------------------------------------------------------
// This class implements a syntax parser that uses a set of rules to validate the syntax of a given input code.
// -----------------------------------------------------------------------------
class CodeParser {
public:
    CodeParser(const std::shared_ptr<buchar::syntax::TRule>& startRule, const std::unordered_set<std::string>& terminalSymbols);
    ~CodeParser();

    // Read-only view: nullptr if no AST is present.
    [[nodiscard]] const buchar::ast::BaseASTNode* root() const noexcept;

    // Editable handle: returns a reference to the owning unique_ptr so callers
    // can mutate or REPLACE the root safely (e.g., after a rewrite/differentiation).
    [[nodiscard]] std::unique_ptr<buchar::ast::BaseASTNode>& rootHandle() noexcept;

    std::optional<std::string> currentIdentifier() const;
    std::optional<std::string> currentLiteral() const;

    void setVerbosity(int verbosity);
    void setCopySources(bool copy);
    bool parseCode(const std::string& ProgramName);

    // Non-copyable (unique_ptr makes copy-ops implicitly deleted anyway).
    CodeParser(const CodeParser&)            = delete;
    CodeParser& operator=(const CodeParser&) = delete;
private:
    // I/O
    std::ifstream file; 

    // Current token state
    unsigned char currentChar;
    //buchar::syntax::TSymbolType typeSymbol;
    buchar::lex::TokenId tokenId;
    std::string stringSymbol;

    // Grammar + terminals
    std::shared_ptr<buchar::syntax::TRule> startRule;
    std::unordered_set<std::string> terminalSymbols;

    // Diagnostics/state
    bool isValid;
    int line;
    int column;    
    std::string currentLine_;         // raw chars of the current source line (original case)
    int symStartLine_  = 1;           // line where the current token starts
    int symStartCol_   = 1;           // column (1-based) where the current token starts
    int optLogVerbosity;
    bool optCopySources;
    int error;

    // Parsing engines
    buchar::ast::ASTComputer machine;
    buchar::ast::ASTAssemblerEngine engine;
    std::unique_ptr<buchar::ast::BaseASTNode> rootNode;   // owns the whole AST; null until parse succeeds

    //--- Logging and error functions
    void Log(const std::string& message, int verbosity);
    void Error(const std::string& message, int errorCode);

    //--- Lexer functions
    void getChar();
    void skipWhitespace();
    void getSym();
    void drainLineToEOL();            // read until '\n' or EOF into currentLine_
    static std::string expandTabs(const std::string& s, int tabW = 4);
    static int visualColumnFor(const std::string& raw, int column1Based, int tabW = 4);
    static std::string caretLine(int visualCol);
    
    //--- Parser functions
    void prepareForParse();           // fresh state before each run
    void finalizeParse(bool success) noexcept; // cleanup + neutral state after    
    void analyzeCode(const buchar::syntax::PRule& targetRule, int& matchResult, int recursionTest);
    void clearRootNode() noexcept;
};

} // namespace buchar::parser

#endif //BUCHAR_CODE_PARSER_HPP