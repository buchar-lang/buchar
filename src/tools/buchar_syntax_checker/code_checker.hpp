// code_checker.hpp
// This file is part of the Buchar project, a C++17 based syntax checker.
// It implements a syntax-rules-driven code checker that validates the syntax of input code based on predefined rules.

// code_checker.hpp
#ifndef BUCHAR_CHECKER_CODE_CHECKER_HPP
#define BUCHAR_CHECKER_CODE_CHECKER_HPP

#include <fstream>
#include <memory>
#include <optional>
#include <string>
#include <unordered_set>
#include <vector>
#include <buchar/syntax/syntax_kernel.hpp>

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
}

namespace buchar::checker {

inline constexpr int recursionLimit = 400;

class CodeChecker {
public:
  CodeChecker(const std::shared_ptr<buchar::syntax::TRule>& startRule, const std::unordered_set<std::string>& terminalSymbols);
  ~CodeChecker(); 

  void setVerbosity(int verbosity);
  void setCopySources(bool copy);
  bool checkCode(const std::string& programName);

  CodeChecker(const CodeChecker&) = delete;
  CodeChecker& operator=(const CodeChecker&) = delete;

private:
    // I/O
    std::ifstream file;

    // Current token state
    unsigned char currentChar = 0;
    //buchar::syntax::TSymbolType typeSymbol; 
    buchar::lex::TokenId tokenId;
    std::string stringSymbol;

    // Grammar + terminals
    std::shared_ptr<buchar::syntax::TRule> startRule;
    std::unordered_set<std::string> terminalSymbols;

    // Diagnostics/state
    bool isValid = false;
    int line = 1;
    int column = 1;
    std::string currentLine_;
    int symStartLine_ = 1;
    int symStartCol_  = 1;
    int optLogVerbosity = 0;
    bool optCopySources = false;
    int error = 0;

    // Lexer functions
    void getChar();
    void skipWhitespace();
    void getSym();
    void drainLineToEOL();
    static std::string expandTabs(const std::string& s, int tabW = 4);
    static int visualColumnFor(const std::string& raw, int column1Based, int tabW = 4);
    static std::string caretLine(int visualCol);

    // Helpers (implemented in .cpp)
    void Log(const std::string& message, int verbosity);
    void Error(const std::string& message, int errorCode);

    // Checker functions
    void prepareForCheck();
    void finalizeCheck(bool success) noexcept;
    void analyzeCode(const buchar::syntax::PRule& targetRule, int& matchResult, int recursionTest);
};

} // namespace buchar::checker

#endif // BUCHAR_CHECKER_CODE_CHECKER_HPP
