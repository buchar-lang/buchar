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
    , machine()                             // default‐construct ASTComputer
    , engine(machine)                       // now initialize ASTAssemblerEngine
    , rootNode(nullptr)                     // rootNode is null until parse succeeds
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
    printf("Error #%d: Error in the code on the line %d, character %d: %s.\n", errorCode, line, column - 1, message.c_str());
    error = errorCode;    // mark and let parseCode() finish gracefully
    return;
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
// AST Management
// -----------------------------------------------------------------------------
void CodeParser::clearRootNode() noexcept {
    rootNode.reset();
}

// -----------------------------------------------------------------------------
// Preparation and Finalization
// -----------------------------------------------------------------------------
void CodeParser::prepareForParse() {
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

    // --- AST / VM side ---
    clearRootNode();                  // drop any old AST
    machine.clear();                  // implement: clear regs + stack
    // If your engine holds state, add engine.clear() or recreate it here.
    // e.g., if needed: engine = ASTAssemblerEngine(machine);
}

void CodeParser::finalizeParse(bool success) noexcept {
    // Put the object in a neutral, reusable state regardless of success.
    if (file.is_open()) file.close();
    file.clear();

    if (!success) {
        clearRootNode();
        machine.clear();
        // Optionally: engine.clear();
    }    
}

// -----------------------------------------------------------------------------
// Code Analysis
// -----------------------------------------------------------------------------
void CodeParser::analyzeCode(const PRule& targetRule, int& matchResult, int recursionTest) {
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
                    Log(indent + "Executing code #1: " + s->code, 1);
                    // Execute the code associated with the terminal node
                    engine.run(s->code);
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
            analyzeCode(s->nonterminalSymbol, matchResult, recursionTest + 1);
            if (matchResult == 1) shift++;
            Log(indent + "matchResult = " + std::to_string(matchResult) + ", shift{" + std::to_string(recursionTest) + "} = " + std::to_string(shift), 2);
            if (s->code != "") {
                Log(indent + "Executing code #2: " + s->code, 1);
                engine.run(s->code);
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
bool CodeParser::parseCode(const std::string& ProgramName) {
    prepareForParse();

    file.open(ProgramName, std::ios::binary);
    if (!file.is_open()) {
        Error("Unable to open the program file: " + ProgramName, 11);
        finalizeParse(false);
        return false;
    }

    Log("Parsing the program: " + ProgramName, 0);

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
        // Successful parse: take AST from RA (your convention)
        machine.pop(Register::RA);                // no-op if N/A
        auto newRoot = machine.take(Register::RA);
        if (!newRoot) {
            Error("Parsing failed: no AST in RA.", 1);
            finalizeParse(false);
            return false;
        }
        rootNode = std::move(newRoot);
        isValid = true;
        Log("Program parsed successfully.", 0);
        finalizeParse(true);
        return true;
    }

    Log("Program has a syntax error on the line " + std::to_string(line) +
        " character " + std::to_string(column), 0);
    finalizeParse(false);
    return false;
}


// -----------------------------------------------------------------------------
// Set Verbosity Level
// -----------------------------------------------------------------------------
void CodeParser::setVerbosity(int verbosity) {
    logVerbosity = verbosity;
}
