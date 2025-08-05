#include "bsc_compiler.hpp" // Include the Syntax-rules-driven Syntax Checker"

//==============================================================================================
// Logging
//==============================================================================================
void Compiler::Log(const std::string& message, int verbosity = 1) {
    if (verbosity <= logVerbosity) {
        printf("%s\n", message.c_str());
    }
}

//==============================================================================================
// Error Handling
//==============================================================================================
void Compiler::Error(const std::string& message, int errorCode) {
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

//==============================================================================================
// Character Handling
//==============================================================================================
void Compiler::GetChar() {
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

//==============================================================================================
// Whitespace Handling
//==============================================================================================
void Compiler::SkipWhitespace() {
    while (isspace(currentChar)) {
        if (currentChar == '\n') {
            line++;
            column = 0;
        }
        GetChar();
    }
}

//==============================================================================================
// Syntax Symbols Handling
//==============================================================================================
void Compiler::GetSyntaxSym() {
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


//==============================================================================================
// Rule Finding
//==============================================================================================
void Compiler::FindRule(const std::string& S, PRule& currentRule) {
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

//==============================================================================================
// Factor Node
//==============================================================================================
void Compiler::FactorNode(PNode& startNode, PNode& endNode) {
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

//==============================================================================================
// Terminal Node
//==============================================================================================
void Compiler::TermNode(PNode& startNode, PNode& endNode, PNode& r) {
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

//==============================================================================================
// Expression Node
//==============================================================================================
void Compiler::ExpressionNode(PNode& startNode, PNode& endNode) {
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

//==============================================================================================
// Node Printing
//==============================================================================================
void Compiler::PrintNodes(const PNode printNode, const PNode stopNode, int depth) {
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

    // Recursive call to print the next node
    PrintNodes(printNode->nextNode, testNode, depth);

    // Recursive call to print the alternative node
    if (printNode->altNode) {
        printf("  | ");
        PrintNodes(printNode->altNode, nullptr, 1);
    }
}

//==============================================================================================
// Rule Printing
//==============================================================================================
void Compiler::PrintRules(const PRule printRule){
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

//==============================================================================================
// Syntax Printing
//==============================================================================================
void Compiler::PrintSyntax(){
    Log("Syntax rules:", 0);
    PrintRules(startRule);
}

//==============================================================================================
// Syntax Parsing
//==============================================================================================
void Compiler::ParseSyntax(const std::string& SyntaxeName) {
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

//==============================================================================================
// Program Symbol Handling
//==============================================================================================
void Compiler::GetProgramSym(){
    /*
    while (isspace(currentChar)) {
        GetChar();
    }
    if (isalnum(currentChar)) {
        stringSymbol.clear();
        while (isalnum(currentChar)) {
            stringSymbol += currentChar;
            GetChar();
        }
        Log(stringSymbol, 1);
    } else {
        stringSymbol = currentChar;
        GetChar();
        Log(stringSymbol, 1);
    }
    */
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

//==============================================================================================

//==============================================================================================
void Compiler::AnalyzeCode(const PRule& targetRule, int& matchResult, int recursionTest) {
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
                GetProgramSym();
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

//==============================================================================================

//==============================================================================================
void Compiler::ParseCode(const std::string& ProgramName) {
    error = 0;
    state = TCompilerState::csCode;
    Log("Parsing code: " + ProgramName, 0);

    file.open(ProgramName);
    if (!file.is_open()) {
        Error("Unable to open program file: " + ProgramName, 11);
        return;
    }

    line = 1;
    column = 0;

    while (!file.eof()) {
        GetChar();
        GetProgramSym();

        int result = 1;
        AnalyzeCode(startRule, result, 0);

        if (result == 1) {
            Log("Code parsed successfully.", 0);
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

//==============================================================================================

//==============================================================================================
void Compiler::setVerbosity(int verbosity) {
    logVerbosity = verbosity;
}
