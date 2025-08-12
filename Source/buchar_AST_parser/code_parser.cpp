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
    , line(1)
    , column(0)
    , optLogVerbosity(0)
    , optCopySources(false)
    , error(0)
    , machine()                             // default‐construct ASTComputer
    , engine(machine)                       // now initialize ASTAssemblerEngine
    , rootNode(nullptr)                     // rootNode is null until parse succeeds
{
    // '#' → whatever you define as the “current identifier”
    engine.bindHashResolver([this]() -> std::optional<std::string> {
        return this->currentLiteral();      // must match Resolver signature
    });

    // '$' → whatever you define as the “current literal text”
    engine.bindDollarResolver([this]() -> std::optional<std::string> {
        return this->currentIdentifier();     // must match Resolver signature
    });
}

// -----------------------------------------------------------------------------
// Logging
// -----------------------------------------------------------------------------
void CodeParser::Log(const std::string& message, int verbosity = 1) {
    if (verbosity <= optLogVerbosity) {
        printf("%s\n", message.c_str());
    }
}

// -----------------------------------------------------------------------------
// Error Handling
// -----------------------------------------------------------------------------
void CodeParser::Error(const std::string& message, int errorCode) {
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
void CodeParser::getChar() {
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
    currentChar = static_cast<unsigned char>(std::toupper(ch));
    ++column;   // 1-based column for display
}

//-----------------------------------------------------------------------------
// Whitespace Handling
void CodeParser::skipWhitespace() {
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
void CodeParser::getSym(){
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

        typeSymbol = TSymbolType::symNumber;

    // 4) Identifier or predefined terminal symbol
    } else if (std::isalpha(currentChar)) {
        stringSymbol.clear();
        // consume letters and digits
        do {
            stringSymbol += currentChar;
            getChar();
        } while (std::isalnum(static_cast<unsigned char>(currentChar)));

        if (terminalSymbols.count(stringSymbol)) {
            typeSymbol = TSymbolType::symTerminal;
        } else {
            typeSymbol = TSymbolType::symIdentifier;
        }

    // 5) Single‐character token (operators, punctuation, …)
    } else if (currentChar != '\0') {
        stringSymbol = currentChar;
        getChar();
        // you can choose whether single-char tokens live in terminalSymbols
        if (terminalSymbols.count(stringSymbol)) {
            typeSymbol = TSymbolType::symTerminal;
        } else {
            // fall back (or introduce a symPunct / symUnknown)
            typeSymbol = TSymbolType::symTerminal;
        }

    // 6) End of input
    } else {
        stringSymbol.clear();
        typeSymbol = TSymbolType::symEndOfFile;  // if you have one
    }

    Log(stringSymbol, 1);
}

// -----------------------------------------------------------------------------
// Drain current line to end-of-line (EOL)
void CodeParser::drainLineToEOL() {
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
std::string CodeParser::expandTabs(const std::string& s, int tabW) {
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
int CodeParser::visualColumnFor(const std::string& raw, int column1Based, int tabW) {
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
std::string CodeParser::caretLine(int visualCol) {
    if (visualCol < 1) visualCol = 1;
    return std::string(static_cast<std::size_t>(visualCol - 1), '-') + "^";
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
    currentLine_.clear();
    symStartLine_ = 1;
    symStartCol_  = 1;    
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
                    engine.run(s->code);
                    // Execute the code associated with the terminal node
                    /*
                    try {
                        engine.run(s->code);
                    }
                    catch (const std::exception& e) {
                        Error(indent + "Error executing code #1: " + e.what(), 101);
                    }
                    */
                };
                getSym();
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
                /*
                try {
                    engine.run(s->code);
                }
                catch (const std::exception& e) {
                    Error(indent + "Error executing code #2: " + e.what(), 102);
                }
                */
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
    getChar();
    getSym();

    int result = 1;
    try {
        analyzeCode(startRule, result, /*recursionTest=*/0);
    } catch (const std::exception& e) {
        Log("Exception during parsing: " + std::string(e.what()), 0);
        error = 12; // Custom error code for exceptions
    }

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
        if (optCopySources) {
            currentLine_ = expandTabs(currentLine_);
            Log(currentLine_, 0);
        }
        Log("Program parsed successfully.", 0);
        finalizeParse(true);
        return true;
    }

    Error("Program has a syntax error", error);
    finalizeParse(false);
    return false;
}


// -----------------------------------------------------------------------------
// Set Verbosity Level
// -----------------------------------------------------------------------------
void CodeParser::setVerbosity(int verbosity) {
    optLogVerbosity = verbosity;
}

void CodeParser::setCopySources(bool copy) {
    optCopySources = copy;
}