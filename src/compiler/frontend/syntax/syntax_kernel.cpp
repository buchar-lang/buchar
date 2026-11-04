// =============================================
// File: src\core\syntax\syntax_kernel.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/frontend/syntax/syntax_kernel.hpp>

namespace bucle::syntax {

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
TNode::TNode(bucle::lex::TokenId id, PNode next, PNode alt)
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
    return terminalId != TK_EMPTY && terminalId != TK_NONTERM &&
           terminalId != TK_CUT   && terminalId != TK_RECOVER &&
           terminalId != TK_PREDICT && terminalId != TK_FORK;
}

bool TNode::isNonterminal() const noexcept {
    return terminalId == TK_NONTERM && static_cast<bool>(nonterminalSymbol);
}

bool TNode::isEpsilon() const noexcept {
    return terminalId == TK_EMPTY;
}

bool TNode::isCut() const noexcept {
    return terminalId == TK_CUT;
}

bool TNode::isRecover() const noexcept {
    return terminalId == TK_RECOVER;
}

bool TNode::isPredict() const noexcept {
    return terminalId == TK_PREDICT;
}

bool TNode::isFork() const noexcept {
    return terminalId == TK_FORK;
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

} // namespace bucle::syntax
