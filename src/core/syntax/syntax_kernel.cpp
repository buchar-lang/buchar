// =============================================
// File: src\core\syntax\syntax_kernel.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include <buchar/syntax/syntax_kernel.hpp>
#include <cassert>

namespace buchar::syntax {

// --------------------------- TNode ---------------------------

TNode::TNode()
    : nextNode(nullptr)
    , altNode(nullptr)
    , terminalId(TK_EMPTY)         // epsilon by default
    , code()
    , terminalLexeme()             // empty by default
    , nonterminalSymbol(nullptr)
{
    // Invariants for epsilon:
    // - TK_EMPTY sentinel
    // - nonterminalSymbol must be null
    assert(terminalId == TK_EMPTY);
    assert(nonterminalSymbol == nullptr);
}

TNode::TNode(buchar::lex::TokenId id, PNode next, PNode alt)
    : nextNode(std::move(next))
    , altNode(std::move(alt))
    , terminalId(id)               // authoritative id for terminals/placeholders
    , code()
    , terminalLexeme()             // filled optionally by parser for diagnostics
    , nonterminalSymbol(nullptr)
{
    // If you want a tiny hint for common placeholders:
    if (id == TK_NUM_PLACEHOLDER)   terminalLexeme = "<#>";
    else if (id == TK_IDENT_PLACEHOLDER) terminalLexeme = "<$>";

    // Invariants for a terminal/placeholder node:
    // - not NONTERM, not EMPTY
    assert(terminalId != TK_NONTERM && "Use the nonterminal constructor for nonterminals.");
    assert(terminalId != TK_EMPTY   && "Use the default ctor (or TK_EMPTY) for epsilon.");
    assert(nonterminalSymbol == nullptr);
}

TNode::TNode(const PRule& nonterm, PNode next, PNode alt)
    : nextNode(std::move(next))
    , altNode(std::move(alt))
    , terminalId(TK_NONTERM)       // sentinel for nonterminals
    , code()
    , terminalLexeme()             // no lexeme for nonterminals
    , nonterminalSymbol(nonterm)
{
    // Invariants for nonterminal node:
    assert(nonterminalSymbol != nullptr);
    assert(terminalId == TK_NONTERM);
}

// --- Predicates

bool TNode::isTerminal() const noexcept {
    return terminalId != TK_NONTERM && terminalId != TK_EMPTY;
}

bool TNode::isNonterminal() const noexcept {
    return terminalId == TK_NONTERM;
}

bool TNode::isEpsilon() const noexcept {
    return terminalId == TK_EMPTY;
}

// --------------------------- TRule ---------------------------

TRule::TRule()
    : ruleName()
    , inputNode(nullptr)
    , nextRule(nullptr)
{}

TRule::TRule(const std::string& name, PNode input, PRule next)
    : ruleName(name)
    , inputNode(std::move(input))
    , nextRule(std::move(next))
{}

} // namespace buchar::syntax
