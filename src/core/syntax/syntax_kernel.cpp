// =============================================
// File: src/core/syntax/syntax_kernel.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include <buchar/syntax/syntax_kernel.hpp>

namespace buchar::syntax {

// ----------------------------- TNode ------------------------------------------

TNode::TNode()
    : nextNode(nullptr)
    , altNode(nullptr)
    , terminalId(TK_EMPTY)            // epsilon by default
    , codeIR{}
    , codeRaw{}
    , terminalLexeme()
    , nonterminalSymbol(nullptr)
    , origin{}                        // default-constructed; filled by SyntaxParser later
{}

/*
 * Terminal node: identified by TokenId (from TerminalCatalog / LexerSpec).
 * - 'id' must NOT be TK_NONTERM or TK_EMPTY.
 */
TNode::TNode(buchar::lex::TokenId id, PNode next, PNode alt)
    : nextNode(std::move(next))
    , altNode(std::move(alt))
    , terminalId(id)
    , codeIR{}
    , codeRaw{}
    , terminalLexeme()
    , nonterminalSymbol(nullptr)
    , origin{}
{}

/*
 * Nonterminal node: references a TRule.
 * - terminalId is set to TK_NONTERM, nonterminalSymbol must be non-null.
 */
TNode::TNode(const PRule& nonterm, PNode next, PNode alt)
    : nextNode(std::move(next))
    , altNode(std::move(alt))
    , terminalId(TK_NONTERM)
    , codeIR{}
    , codeRaw{}
    , terminalLexeme()
    , nonterminalSymbol(nonterm)
    , origin{}
{}

// Classification predicates
bool TNode::isTerminal() const noexcept {
    return terminalId != TK_EMPTY && terminalId != TK_NONTERM;
}

bool TNode::isNonterminal() const noexcept {
    return terminalId == TK_NONTERM && static_cast<bool>(nonterminalSymbol);
}

bool TNode::isEpsilon() const noexcept {
    return terminalId == TK_EMPTY;
}

// ----------------------------- TRule ------------------------------------------

TRule::TRule()
    : ruleName()
    , inputNode(nullptr)
    , nextRule(nullptr)
    , origin{}             // set by SyntaxParser at rule declaration site
{}

TRule::TRule(const std::string& name, PNode input, PRule next)
    : ruleName(name)
    , inputNode(std::move(input))
    , nextRule(std::move(next))
    , origin{}             // set/overwritten by SyntaxParser when discovered
{}

} // namespace buchar::syntax
