//syntax_parser.cpp

#include "syntax_parser.hpp" // Include the Syntax Parser header
#include "syntax_specs.hpp" // Include the Syntax Specification header
#include "lexer/lexer_kernel.hpp" // Include Lexer definitions
#include "lexer/lexer_engine.hpp"  // Include the LexerEngine definition

namespace buchar::syntax {

using buchar::lex::LexerEngine;
using buchar::lex::LexerSpec;
using buchar::lex::Token;
using buchar::lex::TokenKind;

//------------------------------------------------------------------------------
// Private implementation
//------------------------------------------------------------------------------
struct SyntaxParser::Impl {
  LexerEngine L;            // the shared lexer instance for syntax files

// Construct the lexer from the canonical syntax spec
  Impl()
  : L(makeSyntaxSpec())   // <-- uses your static buchar::lex::LexerSpec makeSyntaxSpec()
  {}

  void addIncludePath(std::string dir) {
    L.addIncludePath(std::move(dir));
  }

  Token getCurrentToken() const {
    std::cout << "getCurrentToken(): ";
    buchar::lex::Token t = L.current();
    printToken(t);
    return t;
  }

  Token getNextToken() {
    L.nextSymbol();
    buchar::lex::Token t = L.current();
    std::cout << "getNextToken():    ";
    printToken(t);
    return t;
  }
};

// -----------------------------------------------------------------------------
// SyntaxParser Constructor
// -----------------------------------------------------------------------------
SyntaxParser::SyntaxParser() 
    : P_(std::make_unique<Impl>())
    , isValid(false)
    , startNode(nullptr)
    , endNode(nullptr)
    , optLogVerbosity(0)
    , optPrintCode(false) 
{
    listRule = nullptr;
    endRule = nullptr;
    startRule = nullptr;
}

SyntaxParser::~SyntaxParser() = default;
SyntaxParser::SyntaxParser(SyntaxParser&&) noexcept = default;
SyntaxParser& SyntaxParser::operator=(SyntaxParser&&) noexcept = default;

//------------------------------------------------------------------------------
// Configuration
//------------------------------------------------------------------------------
void SyntaxParser::addIncludePath(std::string dir) { 
    P_->L.addIncludePath(std::move(dir)); 
}

void SyntaxParser::setVerbosity(int verbosity) {
    optLogVerbosity = verbosity;
}

void SyntaxParser::setPrintCode(bool print) {
    optPrintCode = print;
}

// -----------------------------------------------------------------------------
// Logging
// -----------------------------------------------------------------------------
void SyntaxParser::Log(const std::string& message, int verbosity = 1) {
    if (verbosity <= optLogVerbosity) {
        printf("%s\n", message.c_str());
    }
}

// -----------------------------------------------------------------------------
// Error Handling
// -----------------------------------------------------------------------------
void SyntaxParser::Error(const std::string& message, int errorCode) {
    printf(
        "Error #%d: Error in the syntax on the line %d, character %d: %s.\n", 
        errorCode, P_->L.currentLine(), P_->L.currentColumn() - 1, message.c_str()
    );
    error = errorCode;    // mark and let parseCode() finish gracefully
    exit(666);
    return;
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
    buchar::lex::Token curToken = P_->getCurrentToken();
    if (
        curToken.id == TK_NONTERM ||
        curToken.id == TK_TERMINAL ||
        curToken.id == TK_NUM_PLACEHOLDER ||
        curToken.id == TK_IDENT_PLACEHOLDER ||
        curToken.id == TK_EMPTY
    ) {
        if (curToken.id == TK_NONTERM) {
            // Non-terminal symbol
            PRule currentRule;
            FindRule(curToken.lexeme, currentRule);
            startNode = std::make_shared<TNode>(currentRule, nullptr, nullptr);
        } else {
            // Terminal symbol, identifier, number or empty
            if (curToken.id == TK_TERMINAL) {
                startNode = std::make_shared<TNode>(curToken.lexeme, nullptr, nullptr);
                terminalSymbols.insert(curToken.lexeme);
            } else if (curToken.id == TK_NUM_PLACEHOLDER || curToken.id == TK_IDENT_PLACEHOLDER) {
                startNode = std::make_shared<TNode>(curToken.id, nullptr, nullptr);
            }
        }
        endNode = startNode;
        curToken = P_->getNextToken(); // GetSyntaxSym();
        if (curToken.id == TK_COLON) {
            curToken = P_->getNextToken();
            if (curToken.id == TK_CODEBLOCK) {
                startNode->code = curToken.lexeme;
                curToken = P_->getNextToken();
            } else {
                Error("Expected code {...} after ':'", 2);
            }
        }
    } else if (curToken.id == TK_LBRACK) {
        curToken = P_->getNextToken();
        PNode aNode, bNode;
        TermNode(startNode, aNode, bNode);
        bNode->nextNode = startNode;
        bNode = std::make_shared<TNode>("", nullptr, nullptr);
        aNode->altNode = bNode;
        endNode = bNode;        
        curToken = P_->getCurrentToken();
        if (curToken.id == TK_RBRACK) {
            curToken = P_->getNextToken();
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
    buchar::lex::Token curToken = P_->getCurrentToken();
    while (
        curToken.id == TK_NONTERM || 
        curToken.id == TK_TERMINAL || 
        curToken.id == TK_NUM_PLACEHOLDER || 
        curToken.id == TK_IDENT_PLACEHOLDER || 
        curToken.id == TK_LBRACK || 
        curToken.id == TK_EMPTY
    ) {
        FactorNode(a->nextNode, b);
        a->altNode = nullptr;
        a = b;
    }    
    curToken = P_->getCurrentToken();
    if (curToken.id == TK_COLON) {
        curToken = P_->getNextToken();
        if (curToken.id == TK_CODEBLOCK) {
            a->code = curToken.lexeme;
            curToken = P_->getNextToken();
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
    buchar::lex::Token curToken = P_->getCurrentToken();
    while (curToken.id == TK_ALTERNATIVE) {
        curToken = P_->getNextToken();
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
        printf("'%s' ", printNode->terminalLexeme.c_str());
    }
    else
    {   
        printf("[%s]", printNode->nonterminalSymbol->ruleName.c_str());
    }
    if ((printNode->code != "") && optPrintCode) printf(": {%s}", printNode->code.c_str());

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
void SyntaxParser::printSyntax(){
    Log("Syntax rules:", 0);
    PrintRules(startRule);
}

// ----------------------------------------------------------------------------
// Syntax Parsing
// ----------------------------------------------------------------------------
bool SyntaxParser::parseSyntaxFile(const std::string& fileName) {
    Log("Parsing syntax file: " + fileName, 0);

    if (!fileName.empty()) {
        if (!P_->L.setFileName(fileName)) {
            Error("Unable to open syntax file: " + fileName, 6);
            return false;
        }
    }

    unsigned int rulesCount = 0;
    endRule = std::make_shared<TRule>("\x01", nullptr, nullptr);
    listRule = endRule;
    FindRule("start", startRule);

    // Tokenize syntax file until EOF
    buchar::lex::Token curToken = P_->getNextToken();
    while (true) {
        curToken = P_->getCurrentToken();
        if (curToken.kind == TokenKind::EndOfFile) 
            break;
        PRule h;
        FindRule(curToken.lexeme, h);
        curToken = P_->getNextToken(); //GetSyntaxSym();
        if (curToken.id == TK_ASSIGN) {
            curToken = P_->getNextToken(); //GetSyntaxSym();
        } else {
            Error("Expected '='", 7);
            return false;
        }
        ExpressionNode(h->inputNode, startNode);
        startNode->altNode = nullptr;
        rulesCount++;
        curToken = P_->getCurrentToken();
        if (curToken.id == TK_DOT) {
            //break;
            continue;
        } else if (curToken.id != TK_SEMI) {
            Error("Expected ';'", 8);
            return false;
        }
        curToken = P_->getNextToken(); //GetSyntaxSym();
    }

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
        //exit(2);
        return false;
    }
    Log("Compiled " + std::to_string(rulesCount) + " rules", 0);
    return true;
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

} // namespace buchar::syntax