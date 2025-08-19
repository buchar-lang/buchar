#include "code_checker.hpp" // Include the Syntax-rules-driven Code Checker"
#include <buchar/lexer/lexer_kernel.hpp>
#include <buchar/syntax/syntax_kernel.hpp>
#include <buchar/syntax/syntax_specs.hpp>

buchar::checker::CodeChecker::~CodeChecker() = default;

buchar::checker::CodeChecker::CodeChecker(const std::shared_ptr<buchar::syntax::TRule>& startRule, const std::unordered_set<std::string>& terminalSymbols)
    : file(),                             // default-construct the ifstream
    currentChar('\0'),
    //typeSymbol(buchar::syntax::TSymbolType::symEmpty),
    tokenId(buchar::lex::TK_INVALID),
    stringSymbol(),                     // empty string
    startRule(startRule),               // copy in the start rule
    terminalSymbols(terminalSymbols),   // copy in the terminals
    isValid(false),
    line(1),
    column(0),
    optLogVerbosity(0),
    optCopySources(false),
    error(0)
{};

// -----------------------------------------------------------------------------
// Logging
// -----------------------------------------------------------------------------
void buchar::checker::CodeChecker::Log(const std::string& message, int verbosity = 1) {
    if (verbosity <= optLogVerbosity) {
        printf("%s\n", message.c_str());
    }
}

// -----------------------------------------------------------------------------
// Error Handling
// -----------------------------------------------------------------------------
void buchar::checker::CodeChecker::Error(const std::string& message, int errorCode) {
    // Fill currentLine_ with the rest of the raw line so we can print it whole
    drainLineToEOL();

    const int tabW = 4;
    std::string lineDisp = expandTabs(currentLine_, tabW);

    // Caret at token start; if you prefer caret at the current char, use `column`
    int vcol = visualColumnFor(currentLine_, symStartCol_, tabW);
    std::string caret = caretLine(vcol);

    printf("Error #%d: %s\n", errorCode, message.c_str());
    printf("  at line %d, column %d\n", symStartLine_, symStartCol_);
    printf("%s\n%s\n", lineDisp.c_str(), caret.c_str());

    error = errorCode;
    return;
}

// -----------------------------------------------------------------------------
// Character Handling
// -----------------------------------------------------------------------------
void buchar::checker::CodeChecker::getChar() {
    int raw = file.get();
    if (raw == EOF) {
        currentChar = '\0';
        return;
    }

    unsigned char ch = static_cast<unsigned char>(raw);

    // Windows CRLF -> single newline
    if (ch == '\r') {
        int nxt = file.peek();
        if (nxt == '\n') file.get();  // swallow LF
        currentChar = '\n';
        ++line;
        column = 0;
        if (optCopySources) {
            currentLine_ = expandTabs(currentLine_);
            Log(currentLine_, 0);
        }
        currentLine_.clear();
        return;
    }

    // LF newline
    if (ch == '\n') {
        currentChar = '\n';
        ++line;
        column = 0;
        if (optCopySources) {
            currentLine_ = expandTabs(currentLine_);
            Log(currentLine_, 0);
        }
        currentLine_.clear();
        return;
    }

    // Normal character: append RAW to display buffer; uppercase for parsing
    currentLine_.push_back(static_cast<char>(ch));
    //currentChar = static_cast<unsigned char>(std::toupper(ch));
    currentChar = static_cast<unsigned char>(ch);
    ++column;   // 1-based column for display
}

//-----------------------------------------------------------------------------
// Whitespace Handling
// -----------------------------------------------------------------------------
void buchar::checker::CodeChecker::skipWhitespace() {
    while (isspace(currentChar)) {
        if (currentChar == '\n') {
            line++;
            column = 0;
        }
        getChar();
    }
}

// -----------------------------------------------------------------------------
// Program Symbol Handling
// -----------------------------------------------------------------------------
void buchar::checker::CodeChecker::getSym(){
    // 1) Skip whitespace
    skipWhitespace();

    // 2) Record token start (for caret)
    symStartLine_ = line;
    symStartCol_  = (column == 0 ? 1 : column); // safe at line start

    // 3) Number: integer or floating‐point?
    if (std::isdigit(currentChar)) {
        stringSymbol.clear();
        // consume leading digits
        do {
            stringSymbol += currentChar;
            getChar();
        } while (std::isdigit(currentChar));

        // optional fractional part
        if (currentChar == '.') {
            stringSymbol += currentChar;
            getChar();
            // there must be at least one digit after '.'
            while (std::isdigit(currentChar)) {
                stringSymbol += currentChar;
                getChar();
            }
        }

        //typeSymbol = buchar::syntax::TSymbolType::symNumber;
        tokenId = buchar::syntax::TK_NUM_PLACEHOLDER;

    // 4) Identifier or predefined terminal symbol
    } else if (std::isalpha(currentChar)) {
        stringSymbol.clear();
        // consume letters and digits
        do {
            stringSymbol += currentChar;
            getChar();
        } while (std::isalnum(static_cast<unsigned char>(currentChar)));

        if (terminalSymbols.count(stringSymbol)) {
            //typeSymbol = buchar::syntax::TSymbolType::symTerminal;
            tokenId = buchar::syntax::TK_TERMINAL;
        } else {
            //typeSymbol = buchar::syntax::TSymbolType::symIdentifier;
            tokenId = buchar::syntax::TK_IDENT_PLACEHOLDER;
        }

    // 5) Single‐character token (operators, punctuation, …)
    } else if (currentChar != '\0') {
        stringSymbol = currentChar;
        getChar();
        // you can choose whether single-char tokens live in terminalSymbols
        if (terminalSymbols.count(stringSymbol)) {
            //typeSymbol = buchar::syntax::TSymbolType::symTerminal;
            tokenId = buchar::syntax::TK_TERMINAL;
        } else {
            // fall back (or introduce a symPunct / symUnknown)
            //typeSymbol = buchar::syntax::TSymbolType::symTerminal;
            tokenId = buchar::syntax::TK_TERMINAL;
        }

    // 6) End of input
    } else {
        stringSymbol.clear();
        //typeSymbol = buchar::syntax::TSymbolType::symEndOfFile;  // if you have one
        tokenId = buchar::lex::TK_EOF;
    }

    Log(stringSymbol, 1);
}

// -----------------------------------------------------------------------------
// Drain current line to end-of-line (EOL)
void buchar::checker::CodeChecker::drainLineToEOL() {
    // If already at EOL/EOF, nothing to do.
    int pk = file.peek();
    if (pk == EOF || pk == '\n') return;

    // Read RAW bytes to end of line (do NOT touch line/column/currentChar here).
    while ((pk = file.peek()) != EOF) {
        if (pk == '\r') { file.get(); if (file.peek() == '\n') file.get(); break; }
        if (pk == '\n') { file.get(); break; }
        currentLine_.push_back(static_cast<char>(file.get()));
    }
}

// -----------------------------------------------------------------------------
// Expand tabs to spaces
std::string buchar::checker::CodeChecker::expandTabs(const std::string& s, int tabW) {
    std::string out;
    out.reserve(s.size());
    int col = 1;
    for (char c : s) {
        if (c == '\t') {
            int spaces = tabW - ((col - 1) % tabW);
            out.append(spaces, ' ');
            col += spaces;
        } else {
            out.push_back(c);
            col += 1;
        }
    }
    return out;
}

// -----------------------------------------------------------------------------
// Visual column calculation
int buchar::checker::CodeChecker::visualColumnFor(const std::string& raw, int column1Based, int tabW) {
    int visCol = 1;
    int limit  = std::max(1, column1Based) - 1; // chars BEFORE the caret
    for (int i = 0; i < limit && i < static_cast<int>(raw.size()); ++i) {
        if (raw[i] == '\t') {
            int spaces = tabW - ((visCol - 1) % tabW);
            visCol += spaces;
        } else {
            visCol += 1;
        }
    }
    return visCol;
}

// -----------------------------------------------------------------------------
// Caret line visualization
std::string buchar::checker::CodeChecker::caretLine(int visualCol) {
    if (visualCol < 1) visualCol = 1;
    return std::string(static_cast<std::size_t>(visualCol - 1), '-') + "^";
}

// -----------------------------------------------------------------------------
// Preparation and Finalization
// -----------------------------------------------------------------------------
void buchar::checker::CodeChecker::prepareForCheck() {
    // --- stream & lexing ---
    if (file.is_open()) file.close();
    file.clear();                     // clear fail/eof bits so next open() works
    currentChar = '\0';
    //typeSymbol = buchar::syntax::TSymbolType::symEmpty;
    tokenId = buchar::lex::TK_INVALID;
    stringSymbol.clear();

    // --- positions & status ---
    line = 1;
    column = 0;
    currentLine_.clear();
    symStartLine_ = 1;
    symStartCol_  = 1;    
    error = 0;
    isValid = false;
}

void buchar::checker::CodeChecker::finalizeCheck(bool success) noexcept {
    // Put the object in a neutral, reusable state regardless of success.
    if (file.is_open()) file.close();
    file.clear();

    if (!success) {
        // Optionally: engine.clear();
    }    
}

// -----------------------------------------------------------------------------
// Code Analysis
// -----------------------------------------------------------------------------
void buchar::checker::CodeChecker::analyzeCode(const buchar::syntax::PRule& targetRule, int& matchResult, int recursionTest) {
    if (recursionTest >= buchar::checker::recursionLimit) {
        Error("Recursion limit reached: " + std::to_string(buchar::checker::recursionLimit) + "Structure too complicated. Cannot continue in compilation.", 10);
        matchResult = -1; // Indicate an error due to recursion limit
        return;
    }
    if (error != 0) {
        return;
    }

    int shift = 0;

    // Indentation based on depth
    std::string indent = "";
    for (int i = 0; i < recursionTest; ++i) {
        indent =  "| " + indent;
    }

    Log(indent + "Analyzing(" + targetRule->ruleName + ", " + std::to_string(matchResult) + ", " + std::to_string(recursionTest) + "): BEGIN", 2);

    buchar::syntax::PNode s = targetRule->inputNode;
    while (s) {
        Log(indent + "s = " + (
            s->isTerminal ? 
            " (" + s->terminalLexeme + ")" : 
            " ([" + s->nonterminalSymbol->ruleName + "])"
        ), 2);
        if (s->isTerminal) {
            if (
                (s->terminalId == tokenId) &&
                (
                    (s->terminalLexeme == stringSymbol) || 
                    (s->terminalId == buchar::syntax::TK_IDENT_PLACEHOLDER) || 
                    (s->terminalId == buchar::syntax::TK_NUM_PLACEHOLDER))
            ) {
                matchResult = 1;
                Log(indent + "Analyzing(" + targetRule->ruleName + ", " + std::to_string(matchResult) + ", " + std::to_string(recursionTest) + "): FOUND = " + s->terminalLexeme, 2);
                getSym();
            } else {
                if (s->terminalLexeme.empty()){
                    matchResult = 1;
                } else {
                    matchResult = 0;
                }                
            }
            Log(indent + "matchResult = " + std::to_string(matchResult), 2);
        } else {
            analyzeCode(s->nonterminalSymbol, matchResult, recursionTest + 1);
            if (matchResult == 1) shift++;
            Log(indent + "matchResult = " + std::to_string(matchResult) + ", shift{" + std::to_string(recursionTest) + "} = " + std::to_string(shift), 2);
        }
        if (matchResult == 0) {
            Log(indent + "s := s^.altNode", 2);
            s = s->altNode;
            if (s) {
                Log(indent + "s = " + (
                    s->isTerminal ? 
                    " (" + s->terminalLexeme + ")" : 
                    " ([" + s->nonterminalSymbol->ruleName + "])"
                ), 2);
            }else{
                Log(indent + "s = (NULL)", 2);
            }
        }else if (matchResult == 1) {
            Log(indent + "s := s^.nextNode", 2);
            s = s->nextNode;
            if (s) {
                Log(indent + "s = " + (
                    s->isTerminal ? 
                    " (" + s->terminalLexeme + ")" : 
                    " ([" + s->nonterminalSymbol->ruleName + "])"
                ), 2);
            }else{
                Log(indent + "s = (NULL)", 2);
            }
        } else {
            Log(indent + "Analyzing(" + targetRule->ruleName + ", " + std::to_string(matchResult) + ", " + std::to_string(recursionTest) + "): EXIT", 2);
            return;
        } 
    }
    Log(indent + "Analyzing(" + targetRule->ruleName + ", " + std::to_string(matchResult) + ", " + std::to_string(recursionTest) + "): END", 2);
}

// -----------------------------------------------------------------------------
// Parse Code
// -----------------------------------------------------------------------------
bool buchar::checker::CodeChecker::checkCode(const std::string& ProgramName) {
    prepareForCheck();

    file.open(ProgramName, std::ios::binary);
    if (!file.is_open()) {
        Error("Unable to open the program file: " + ProgramName, 11);
        finalizeCheck(false);
        return false;
    }

    Log("Checking the program: " + ProgramName, 0);


    // Prime the lexer once
    getChar();
    getSym();

    int result = 1;
    try {
        analyzeCode(startRule, result, /*recursionTest=*/0);
    } catch (const std::exception& e) {
        Log("Exception during checking: " + std::string(e.what()), 0);
        error = 12; // Custom error code for exceptions
    }


    // Optional: enforce full consumption of input
    if (result == 1 && error == 0 && tokenId != buchar::lex::TK_EOF) {
        result = 0; // trailing junk
    }

    if (result == 1 && error == 0) {
        // Successful parse
        if (optCopySources) {
            currentLine_ = expandTabs(currentLine_);
            Log(currentLine_, 0);
        }
        Log("Program checked successfully.", 0);
        finalizeCheck(true);
        return true;
    }

    Error("Program has a syntax error", 12);
    finalizeCheck(false);
    return false;
}

// -----------------------------------------------------------------------------
// Set Verbosity Level
// -----------------------------------------------------------------------------
void buchar::checker::CodeChecker::setVerbosity(int verbosity) {
    optLogVerbosity = verbosity;
}

void buchar::checker::CodeChecker::setCopySources(bool copy) {
    optCopySources = copy;
}