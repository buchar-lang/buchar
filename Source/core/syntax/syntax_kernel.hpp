//--- Syntax kernel header
#ifndef BUCHAR_SYNTAX_KERNEL_HPP
#define BUCHAR_SYNTAX_KERNEL_HPP

#include <string>
#include <memory>
#include <iostream>
#include <vector>
#include <fstream>
#include "lexer/lexer_kernel.hpp" // Include Lexer definitions
#include "syntax/syntax_specs.hpp" // Include Syntax Specification definitions

namespace buchar::syntax {

// -----------------------------------------------------------------------------
//--- ParseSyntax classes
// -----------------------------------------------------------------------------
/*
enum class TSymbolType : int {
    symNonTerminal, 
    symTerminal, 
    symIdentifier, 
    symNumber, 
    symAssig, 
    symEmpty, 
    symBra, 
    symKet, 
    symAlternative, 
    symSmCol, 
    symDot, 
    symDblDot, 
    symCode,
    symEndOfFile
};
*/

struct TNode;
struct TRule;

using PNode = std::shared_ptr<TNode>;
using PRule = std::shared_ptr<TRule>;

struct TNode {
    PNode nextNode, altNode;
    bool isTerminal;
    buchar::lex::TokenId terminalId;
    //TSymbolType typeTerminal;
    std::string code; 
    std::string terminalLexeme;
    PRule nonterminalSymbol;

    TNode() : 
        isTerminal(false), 
        //typeTerminal(TSymbolType::symEmpty), 
        terminalId(buchar::lex::TK_INVALID), 
        terminalLexeme(""), 
        nonterminalSymbol(nullptr), 
        nextNode(nullptr), 
        altNode(nullptr) {};
    TNode(const std::string& term, PNode next, PNode alt) : 
        isTerminal(true), 
        //typeTerminal(TSymbolType::symTerminal), 
        terminalId(TK_TERMINAL),
        terminalLexeme(term), 
        nonterminalSymbol(nullptr), 
        nextNode(next), 
        altNode(alt) {};
    //TNode(const TSymbolType type, PNode next, PNode alt) : 
    TNode(const buchar::lex::TokenId id, PNode next, PNode alt) : 
        isTerminal(true), 
        terminalId(id), 
        terminalLexeme(id == TK_NUM_PLACEHOLDER ? "<#>" : "<$>"), 
        nonterminalSymbol(nullptr), 
        nextNode(next), 
        altNode(alt) {};
    TNode(const PRule& nonterm, PNode next, PNode alt) : 
        isTerminal(false), 
        //typeTerminal(TSymbolType::symNonTerminal), 
        terminalId(TK_NONTERM), 
        terminalLexeme(""), 
        nonterminalSymbol(nonterm), 
        nextNode(next), 
        altNode(alt) {};
};

struct TRule {
    std::string ruleName;
    PNode inputNode;
    PRule nextRule;

    TRule() : ruleName(""), inputNode(nullptr), nextRule(nullptr) {};
    TRule(const std::string& name, PNode input, PRule next) : ruleName(name), inputNode(input), nextRule(next) {};
};

} // namespace buchar::syntax

#endif //BUCHAR_SYNTAX_KERNEL_HPP