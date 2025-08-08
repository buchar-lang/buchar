//syntax_parser.cpp

#include "syntax_parser.hpp" // Include the Syntax Parser header

// -----------------------------------------------------------------------------
// SyntaxParser Constructor
// -----------------------------------------------------------------------------
SyntaxParser::SyntaxParser() : currentChar('\0'), typeSymbol(TSymbolType::symEmpty), isValid(false), startNode(nullptr), endNode(nullptr), printCode(false) {
    listRule = nullptr;
    endRule = nullptr;
    startRule = nullptr;
};

// -----------------------------------------------------------------------------
// Logging
// -----------------------------------------------------------------------------
void SyntaxParser::Log(const std::string& message, int verbosity = 1) {
    if (verbosity <= logVerbosity) {
        printf("%s\n", message.c_str());
    }
}

// -----------------------------------------------------------------------------
// Error Handling
// -----------------------------------------------------------------------------
void SyntaxParser::Error(const std::string& message, int errorCode) {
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
void SyntaxParser::GetChar() {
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
void SyntaxParser::SkipWhitespace() {
    while (isspace(currentChar)) {
        if (currentChar == '\n') {
            line++;
            column = 0;
        }
        GetChar();
    }
}

//-----------------------------------------------------------------------------
// Syntax Symbols Handling
// -----------------------------------------------------------------------------
void SyntaxParser::GetSyntaxSym() {
    SkipWhitespace();

    if (currentChar == '<') {
        typeSymbol = TSymbolType::symNonTerminal;
        stringSymbol.clear();
        GetChar();
        while (currentChar != '>') {
            stringSymbol += currentChar;
            GetChar();
        }
        GetChar();
    } else if (currentChar == '\'') {
        typeSymbol = TSymbolType::symTerminal;
        GetChar();
        stringSymbol = currentChar;
        GetChar();
        while (currentChar != '\'') {
            stringSymbol += currentChar;
            GetChar();
        }
        GetChar();
    } else if (currentChar == '#') {
        typeSymbol = TSymbolType::symNumber;
        stringSymbol = "<number>";
        GetChar();
    } else if (currentChar == '$') {
        typeSymbol = TSymbolType::symIdentifier;
        stringSymbol = "<identifier>";
        GetChar();
    } else if (currentChar == '{') {
        typeSymbol = TSymbolType::symCode;
        GetChar();
        stringSymbol = currentChar;
        GetChar();
        while (currentChar != '}') {
            stringSymbol += currentChar;
            GetChar();
        }
        GetChar();
    } else if (currentChar == ',') {
        typeSymbol = TSymbolType::symAlternative;
        GetChar();
    } else if (currentChar == ';') {
        typeSymbol = TSymbolType::symSmCol;
        GetChar();
    } else if (currentChar == ':') {
        typeSymbol = TSymbolType::symDblDot;
        GetChar();
    } else if (currentChar == '.') {
        typeSymbol = TSymbolType::symDot;
        GetChar();
    } else if (currentChar == '=') {
        typeSymbol = TSymbolType::symAssig;
        GetChar();
    } else if (currentChar == '[') {
        typeSymbol = TSymbolType::symBra;
        GetChar();
    } else if (currentChar == ']') {
        typeSymbol = TSymbolType::symKet;
        GetChar();
    } else if (currentChar == '/') {
        GetChar(); 
        if (currentChar == '/') {
        do {
            GetChar();
        } while (currentChar != '\n' && currentChar != '\0');
        }
        GetChar();
        GetSyntaxSym(); // Recursive call to skip comments
    } else if (currentChar == '\0') {
        // End of file
    } else {
        Error("Undefined char '" + std::string(1, currentChar)  + "' in definition syntax", 1);
    }
}


// -----------------------------------------------------------------------------
// Rule Finding
// -----------------------------------------------------------------------------
void SyntaxParser::FindRule(const std::string& S, PRule& currentRule) {
    PRule searchRule = listRule;
    endRule->ruleName = S;
    while (searchRule->ruleName != S) {
        searchRule = searchRule->nextRule;
    }
    if (searchRule == endRule) {
        endRule = std::make_shared<TRule>();
        searchRule->nextRule = endRule;
        searchRule->inputNode = nullptr;
    }
    currentRule = searchRule;
}

// -----------------------------------------------------------------------------
// Factor Node
// -----------------------------------------------------------------------------
void SyntaxParser::FactorNode(PNode& startNode, PNode& endNode) {
    //cout << endl << "FactorNode" << endl;
    if (
        typeSymbol == TSymbolType::symNonTerminal || 
        typeSymbol == TSymbolType::symTerminal || 
        typeSymbol == TSymbolType::symNumber || 
        typeSymbol == TSymbolType::symIdentifier || 
        typeSymbol == TSymbolType::symEmpty
    ) {
        if (typeSymbol == TSymbolType::symNonTerminal) {
            // Non-terminal symbol
            PRule currentRule;
            FindRule(stringSymbol, currentRule);
            startNode = std::make_shared<TNode>(currentRule, nullptr, nullptr);
        } else {
            // Terminal symbol, identifier, number or empty
            if (typeSymbol == TSymbolType::symTerminal) {
                startNode = std::make_shared<TNode>(stringSymbol, nullptr, nullptr);
                terminalSymbols.insert(stringSymbol);
            } else if (typeSymbol == TSymbolType::symNumber || typeSymbol == TSymbolType::symIdentifier) {
                startNode = std::make_shared<TNode>(typeSymbol, nullptr, nullptr);
            }            
        }
        endNode = startNode;
        GetSyntaxSym();
        if (typeSymbol == TSymbolType::symDblDot) {
            GetSyntaxSym();
            if (typeSymbol == TSymbolType::symCode) {
                startNode->code = stringSymbol;
                GetSyntaxSym();
            } else {
                Error("Expected code after ':'", 2);
            }
        }
    } else if (typeSymbol == TSymbolType::symBra) {
        GetSyntaxSym();
        PNode aNode, bNode;
        TermNode(startNode, aNode, bNode);
        bNode->nextNode = startNode;
        bNode = std::make_shared<TNode>("", nullptr, nullptr);
        aNode->altNode = bNode;
        endNode = bNode;        
        if (typeSymbol == TSymbolType::symKet) {
            GetSyntaxSym();
        } else {
            Error("Expected ']' after '['", 3);
        }
    } else {
        Error("Expected non-terminal, terminal, identifier, number or '['", 4);
    }
}

// ----------------------------------------------------------------------------
// Terminal Node
// ----------------------------------------------------------------------------
void SyntaxParser::TermNode(PNode& startNode, PNode& endNode, PNode& r) {
    //cout << endl << "TermNode" << endl;
    PNode a; 
    PNode b, c;
    FactorNode(startNode, a);
    endNode = a;
    while (
        typeSymbol == TSymbolType::symNonTerminal || 
        typeSymbol == TSymbolType::symTerminal || 
        typeSymbol == TSymbolType::symNumber || 
        typeSymbol == TSymbolType::symIdentifier || 
        typeSymbol == TSymbolType::symBra || 
        typeSymbol == TSymbolType::symEmpty
    ) {
        FactorNode(a->nextNode, b);
        a->altNode = nullptr;
        a = b;
    }    
    if (typeSymbol == TSymbolType::symDblDot) {
        GetSyntaxSym();
        if (typeSymbol == TSymbolType::symCode) {
            a->code = stringSymbol;
            GetSyntaxSym();
        } else {
            Error("Expected code after ':'", 5);
        }
    }    
    r = a;
}

// ----------------------------------------------------------------------------
// Expression Node
// ----------------------------------------------------------------------------
void SyntaxParser::ExpressionNode(PNode& startNode, PNode& endNode) {
    PNode a, b, c;
    TermNode(startNode, a, c);
    c->nextNode = nullptr;
    while (typeSymbol == TSymbolType::symAlternative) {
        GetSyntaxSym();
        TermNode(a->altNode, b, c);
        c->nextNode = nullptr;
        a = b;
    }
    endNode = a;
}

// ----------------------------------------------------------------------------
// Node Printing
// ----------------------------------------------------------------------------
void SyntaxParser::PrintNodes(const PNode printNode, const PNode stopNode, int depth) {
    // Base case: if the node is null, return
    if (!printNode) {
        std::cout << std::endl;
        return;
    }  

    // Check if the current node is contained up in the recursion stack
    PNode testNode = stopNode;
    while (testNode){
        if (testNode->altNode == printNode) {
            Log(" ... ", 2);
            return;
        }
        testNode = testNode->nextNode;
    }

    testNode = std::make_shared<TNode>("", stopNode, printNode);

    // Indentation based on depth
    for (int i = 0; i < 1; ++i) std::cout << "  ";

    // Print the current node
    if (printNode->isTerminal)
    {
        printf("'%s' ", printNode->terminalSymbol.c_str());
    }
    else
    {   
        printf("[%s]", printNode->nonterminalSymbol->ruleName.c_str());
    }
    if ((printNode->code != "") && printCode) printf(": {%s}", printNode->code.c_str());

    // Recursive call to print the next node
    PrintNodes(printNode->nextNode, testNode, depth);

    // Recursive call to print the alternative node
    if (printNode->altNode) {
        printf("  | ");
        PrintNodes(printNode->altNode, nullptr, 1);
    }
}

// ----------------------------------------------------------------------------
// Rule Printing
// ----------------------------------------------------------------------------
void SyntaxParser::PrintRules(const PRule printRule){
    // Base case: if the node is null, return
    if (!printRule) return;  

    // Print the current rule name
    printf("\n[%s] = \n", printRule->ruleName.c_str());
    
    // Print the nodes of the current rule
    if (printRule->inputNode) {  
        PrintNodes(printRule->inputNode, nullptr);
    }

    // Recursive call to print the next node
    if (printRule->nextRule) {
        PrintRules(printRule->nextRule);  
    }
}

// ----------------------------------------------------------------------------
// Syntax Printing
// ----------------------------------------------------------------------------
void SyntaxParser::PrintSyntax(){
    Log("Syntax rules:", 0);
    PrintRules(startRule);
}

// ----------------------------------------------------------------------------
// Syntax Parsing
// ----------------------------------------------------------------------------
void SyntaxParser::ParseSyntax(const std::string& SyntaxeName) {
    state = TCompilerState::csSyntax;
    Log("Parsing syntax file: " + SyntaxeName, 0);

    file.open(SyntaxeName, std::ios::binary);
    if (!file.is_open()) {
        Error("Unable to open syntax file: " + SyntaxeName, 6);
    }

    endRule = std::make_shared<TRule>("\x01", nullptr, nullptr);
    listRule = endRule;
    FindRule("START", startRule);

    GetChar();
    GetSyntaxSym();
    while (!file.eof()) {
        PRule h;
        FindRule(stringSymbol, h);
        GetSyntaxSym();
        if (typeSymbol == TSymbolType::symAssig) {
            GetSyntaxSym();
        } else {
            Error("Expected '='", 7);
            return;
        }
        ExpressionNode(h->inputNode, startNode);
        startNode->altNode = nullptr;
        n++;
        if (typeSymbol == TSymbolType::symDot) {
            break;
        } else if (typeSymbol != TSymbolType::symSmCol) {
            Error("Expected ';'", 8);
            return;
        }
        GetSyntaxSym();
    }
    file.close();

    auto h = listRule;
    isValid = true;
    while (h != endRule) {
        if (h->inputNode == nullptr) {
            Error("Undefined symbol '" + h->ruleName + "'", 9);
            isValid = false;
        }
        h = h->nextRule;
    }
    if (!isValid) {
        exit(2);
    }
    Log("Compiled " + std::to_string(n) + " rules", 0);
}

// -----------------------------------------------------------------------------
// Set Verbosity Level
// -----------------------------------------------------------------------------
void SyntaxParser::setVerbosity(int verbosity) {
    logVerbosity = verbosity;
}

void SyntaxParser::setPrintCode(bool print) {
    printCode = print;
}

// -----------------------------------------------------------------------------
// Getters for Start Rule and Terminal Set
// -----------------------------------------------------------------------------
// Return the shared_ptr by const‐reference (no extra copy of the set, 
// only one ref-count bump on the shared_ptr itself when you bind to a local PRule)
const PRule& SyntaxParser::getStartRule() const noexcept {
    return startRule;
}

// ---------------------------------------------------------------------------------
// Getters for Terminal Set
// -----------------------------------------------------------------------------
// Return the terminal set by const‐reference (no copy)
const std::unordered_set<std::string>& SyntaxParser::getTerminals() const noexcept {
    return terminalSymbols;
}
