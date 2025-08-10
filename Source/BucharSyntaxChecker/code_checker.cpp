#include "code_checker.hpp" // Include the Syntax-rules-driven Code Checker"

// -----------------------------------------------------------------------------
// Logging
// -----------------------------------------------------------------------------
void CodeChecker::Log(const std::string& message, int verbosity = 1) {
    if (verbosity <= logVerbosity) {
        printf("%s\n", message.c_str());
    }
}

// -----------------------------------------------------------------------------
// Error Handling
// -----------------------------------------------------------------------------
void CodeChecker::Error(const std::string& message, int errorCode) {
    printf("Error #%d: Error in the code on the line %d, character %d: %s.\n", errorCode, line, column - 1, message.c_str());
    error = errorCode;    // mark and let checkCode() finish gracefully
    return;
}

// -----------------------------------------------------------------------------
// Character Handling
// -----------------------------------------------------------------------------
void CodeChecker::GetChar() {
    // read one character (or EOF)
    int raw = file.get();                      
    if (raw != EOF) {
        // 1) normalize to uppercase safely
        currentChar = static_cast<unsigned char>(std::toupper(raw));
        // 2) advance your column counter  
        ++column;
    }
    else {
        // hit end‐of‐file
        currentChar = '\0';
    }
}

//-----------------------------------------------------------------------------
// Whitespace Handling
// -----------------------------------------------------------------------------
void CodeChecker::SkipWhitespace() {
    while (isspace(currentChar)) {
        if (currentChar == '\n') {
            line++;
            column = 0;
        }
        GetChar();
    }
}

// -----------------------------------------------------------------------------
// Program Symbol Handling
// -----------------------------------------------------------------------------
void CodeChecker::GetSym(){
    // 1) Skip whitespace
    while (std::isspace(currentChar)) {
        GetChar();
    }

    // 2) Number: integer or floating‐point?
    if (std::isdigit(currentChar)) {
        stringSymbol.clear();
        // consume leading digits
        do {
            stringSymbol += currentChar;
            GetChar();
        } while (std::isdigit(currentChar));

        // optional fractional part
        if (currentChar == '.') {
            stringSymbol += currentChar;
            GetChar();
            // there must be at least one digit after '.'
            while (std::isdigit(currentChar)) {
                stringSymbol += currentChar;
                GetChar();
            }
        }

        typeSymbol = TSymbolType::symNumber;

    // 3) Identifier or predefined terminal symbol
    } else if (std::isalpha(currentChar)) {
        stringSymbol.clear();
        // consume letters and digits
        do {
            stringSymbol += currentChar;
            GetChar();
        } while (std::isalnum(static_cast<unsigned char>(currentChar)));

        if (terminalSymbols.count(stringSymbol)) {
            typeSymbol = TSymbolType::symTerminal;
        } else {
            typeSymbol = TSymbolType::symIdentifier;
        }

    // 4) Single‐character token (operators, punctuation, …)
    } else if (currentChar != '\0') {
        stringSymbol = currentChar;
        GetChar();
        // you can choose whether single-char tokens live in terminalSymbols
        if (terminalSymbols.count(stringSymbol)) {
            typeSymbol = TSymbolType::symTerminal;
        } else {
            // fall back (or introduce a symPunct / symUnknown)
            typeSymbol = TSymbolType::symTerminal;
        }

    // 5) End of input
    } else {
        stringSymbol.clear();
        typeSymbol = TSymbolType::symEndOfFile;  // if you have one
    }

    Log(stringSymbol, 1);
}

// -----------------------------------------------------------------------------
// Preparation and Finalization
// -----------------------------------------------------------------------------
void CodeChecker::prepareForCheck() {
    // --- stream & lexing ---
    if (file.is_open()) file.close();
    file.clear();                     // clear fail/eof bits so next open() works
    currentChar = '\0';
    typeSymbol = TSymbolType::symEmpty;
    stringSymbol.clear();

    // --- positions & status ---
    line = 1;
    column = 0;
    error = 0;
    isValid = false;
}

void CodeChecker::finalizeCheck(bool success) noexcept {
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
void CodeChecker::analyzeCode(const PRule& targetRule, int& matchResult, int recursionTest) {
    if (recursionTest >= recursionLimit) {
        Error("Recursion limit reached: " + std::to_string(recursionLimit) + "Structure too complicated. Cannot continue in compilation.", 10);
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

    PNode s = targetRule->inputNode;
    while (s) {
        Log(indent + "s = " + (
            s->isTerminal ? 
            " (" + s->terminalSymbol + ")" : 
            " ([" + s->nonterminalSymbol->ruleName + "])"
        ), 2);
        if (s->isTerminal) {
            if (
                (s->typeTerminal == typeSymbol) &&
                ((s->terminalSymbol == stringSymbol) || (s->typeTerminal == TSymbolType::symIdentifier) || (s->typeTerminal == TSymbolType::symNumber))
            ) {
                matchResult = 1;
                Log(indent + "Analyzing(" + targetRule->ruleName + ", " + std::to_string(matchResult) + ", " + std::to_string(recursionTest) + "): FOUND = " + s->terminalSymbol, 2);
                GetSym();
            } else {
                if (s->terminalSymbol.empty()){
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
                    " (" + s->terminalSymbol + ")" : 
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
                    " (" + s->terminalSymbol + ")" : 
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
bool CodeChecker::checkCode(const std::string& ProgramName) {
    prepareForCheck();

    file.open(ProgramName, std::ios::binary);
    if (!file.is_open()) {
        Error("Unable to open the program file: " + ProgramName, 11);
        finalizeCheck(false);
        return false;
    }

    Log("Checking the program: " + ProgramName, 0);


    // Prime the lexer once
    GetChar();
    GetSym();

    int result = 1;
    analyzeCode(startRule, result, /*recursionTest=*/0);

    // Optional: enforce full consumption of input
    if (result == 1 && error == 0 && typeSymbol != TSymbolType::symEndOfFile) {
        result = 0; // trailing junk
    }

    if (result == 1 && error == 0) {
        // Successful parse
        Log("Program parsed successfully.", 0);
        finalizeCheck(true);
        return true;
    }

    Log("Program has a syntax error on the line " + std::to_string(line) +
        " character " + std::to_string(column), 0);
    finalizeCheck(false);
    return false;
}

// -----------------------------------------------------------------------------
// Set Verbosity Level
// -----------------------------------------------------------------------------
void CodeChecker::setVerbosity(int verbosity) {
    logVerbosity = verbosity;
}
