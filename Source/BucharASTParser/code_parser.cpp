#include "code_parser.hpp" // Include the Syntax-rules-driven Code Checker"

// -----------------------------------------------------------------------------
// Constructor: takes both the start rule and the terminal set by const-ref
// -----------------------------------------------------------------------------
CodeParser::CodeParser(const PRule& sr, const std::unordered_set<std::string>& terms)
    : file()                                // default‐construct ifstream
    , currentChar('\0')
    , typeSymbol(TSymbolType::symEmpty)
    , stringSymbol()                        // empty string
    , startRule(sr)                         // copy in start rule
    , terminalSymbols(terms)                // copy in terminal set
    , isValid(false)
    , n(0)
    , line(1)
    , column(0)
    , logVerbosity(0)
    , error(0)
    , state(TCompilerState::csIdle)
    , machine()                             // default‐construct ASTComputer
    , engine(machine)                       // now initialize ASTAssemblerEngine
{ }

// -----------------------------------------------------------------------------
// Logging
// -----------------------------------------------------------------------------
void CodeParser::Log(const std::string& message, int verbosity = 1) {
    if (verbosity <= logVerbosity) {
        printf("%s\n", message.c_str());
    }
}

// -----------------------------------------------------------------------------
// Error Handling
// -----------------------------------------------------------------------------
void CodeParser::Error(const std::string& message, int errorCode) {
    switch(state){
        case TCompilerState::csIdle:
            printf("Error #%d: %s\n", errorCode, message.c_str());
            exit(errorCode);
            break;
        case TCompilerState::csSyntax:
            printf("Error #%d: Error in the syntax definition on the line %d, character %d: %s.\n", errorCode, line, column - 1, message.c_str());
            printf("Compiled %d rules.\n", n);
            exit(errorCode);
            break;
        case TCompilerState::csCode:
            printf("Error #%d: Error in the code on the line %d, character %d: %s.\n", errorCode, line, column - 1, message.c_str());
            error = errorCode;
            break;
    }
}

// -----------------------------------------------------------------------------
// Character Handling
// -----------------------------------------------------------------------------
void CodeParser::GetChar() {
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
void CodeParser::SkipWhitespace() {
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
void CodeParser::GetSym(){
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
// Code Analysis
// -----------------------------------------------------------------------------
void CodeParser::AnalyzeCode(const PRule& targetRule, int& matchResult, int recursionTest) {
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
                //Log(indent + "Analyzing(" + targetRule->ruleName + ", " + std::to_string(matchResult) + ", " + std::to_string(recursionTest) + "): FOUND = " + s->terminalSymbol, 2);
                if (s->code != "") {
                    Log(indent + "Executing code #1: " + s->code, 0);
                    // Execute the code associated with the terminal node
                    //engine.run(s->code);
                };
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
            AnalyzeCode(s->nonterminalSymbol, matchResult, recursionTest + 1);
            if (matchResult == 1) shift++;
            Log(indent + "matchResult = " + std::to_string(matchResult) + ", shift{" + std::to_string(recursionTest) + "} = " + std::to_string(shift), 2);
            if (s->code != "") {
                Log(indent + "Executing code #2: " + s->code, 0);
                //engine.run(s->code);
            }   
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
void CodeParser::parseCode(const std::string& ProgramName) {
    error = 0;
    state = TCompilerState::csCode;
    Log("Checking the program: " + ProgramName, 0);

    file.open(ProgramName);
    if (!file.is_open()) {
        Error("Unable to open the program file: " + ProgramName, 11);
        return;
    }

    line = 1;
    column = 0;

    while (!file.eof()) {
        GetChar();
        GetSym();

        int result = 1;
        AnalyzeCode(startRule, result, 0);

        if (result == 1) {
            Log("Program checked successfully.", 0);
        } else if (result == 0) {
            Log("Program has a syntax error on the line " + std::to_string(line) + " character " + std::to_string(column), 0);
            break;
        } else {
            Log("Program has an error " + std::to_string(result) + " during analysis on the line " + std::to_string(line) + " character " + std::to_string(column), 0);
            break;
        }
    }
    file.close();
}

// -----------------------------------------------------------------------------
// Set Verbosity Level
// -----------------------------------------------------------------------------
void CodeParser::setVerbosity(int verbosity) {
    logVerbosity = verbosity;
}
