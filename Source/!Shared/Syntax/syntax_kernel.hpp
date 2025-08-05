//--- Syntax kernel header
#ifndef SYNTAX_KERNEL_HPP
#define SYNTAX_KERNEL_HPP

#include <string>
#include <memory>
#include <iostream>
#include <vector>
#include <fstream>

//--- Compiler state
enum class TCompilerState {
    csIdle, csSyntax, csCode
};

//--- ParseSyntax classes
enum class TSymbolType {
    symNonTerminal, symTerminal, symAssig, symEmpty, symBra, symKet, symAlternative, symSmCol, symDot, symDblDot, symCode
};

struct TNode;
struct TRule;

using PNode = std::shared_ptr<TNode>;
using PRule = std::shared_ptr<TRule>;

struct TNode {
    PNode nextNode, altNode;
    bool isTerminal;
    std::string code; 
    std::string terminalSymbol;
    PRule nonterminalSymbol;

    TNode() : isTerminal(false), terminalSymbol(""), nonterminalSymbol(nullptr), nextNode(nullptr), altNode(nullptr) {};
    TNode(const std::string& term, PNode next, PNode alt) : isTerminal(true), terminalSymbol(term), nonterminalSymbol(nullptr), nextNode(next), altNode(alt) {};
    TNode(const PRule& nonterm, PNode next, PNode alt) : isTerminal(false), terminalSymbol(""), nonterminalSymbol(nonterm), nextNode(next), altNode(alt) {};
};

struct TRule {
    std::string ruleName;
    PNode inputNode;
    PRule nextRule;

    TRule() : ruleName(""), inputNode(nullptr), nextRule(nullptr) {};
    TRule(const std::string& name, PNode input, PRule next) : ruleName(name), inputNode(input), nextRule(next) {};
};

#endif //SYNTAX_KERNEL_HPP