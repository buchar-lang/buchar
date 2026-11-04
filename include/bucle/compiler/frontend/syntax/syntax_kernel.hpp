// =============================================
// File: include\bucle\syntax\syntax_kernel.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_SYNTAX_KERNEL_HPP
#define BUCLE_SYNTAX_KERNEL_HPP

#include <string>
#include <memory>
#include <iostream>
#include <vector>
#include <fstream>

#include <bucle/compiler/frontend/ast/ast_assembler_ir.hpp> // Instr
#include <bucle/compiler/frontend/lexer/lexer_kernel.hpp>   // TokenId
#include <bucle/compiler/frontend/syntax/syntax_specs.hpp>  // TK_* sentinels (TK_EMPTY, TK_NONTERM, placeholders)

namespace bucle::syntax {

// -----------------------------------------------------------------------------
// --- Origin info we can persist beyond the parser lifetime
// -----------------------------------------------------------------------------
struct NodeOrigin {
    uint32_t fileId = 0;   // from LexerEngine (stable in one parse)
    uint32_t unitId = 0;   // include-instance (for debugging, optional)
    uint32_t line   = 0;   // 1-based
    uint32_t column = 0;   // 1-based
    std::string fileName;  // durable string so generator doesn't depend on LexerEngine
};

// -----------------------------------------------------------------------------
// Forward decls and aliases
// -----------------------------------------------------------------------------
struct TNode;
struct TRule;

using PNode = std::shared_ptr<TNode>;
using PRule = std::shared_ptr<TRule>;

// -----------------------------------------------------------------------------
// TNode: element of the grammar NFA-like graph
// - Terminals are identified by TokenId (from TerminalCatalog / LexerSpec).
// - Nonterminals carry a reference to a TRule.
// - Epsilon is represented by TK_EMPTY.
// -----------------------------------------------------------------------------
struct TNode {
    // Graph links
    PNode nextNode;
    PNode altNode;

    // Payload for terminals/nonterminals
    bucle::lex::TokenId terminalId;            // TK_NONTERM for nonterminals, TK_EMPTY for epsilon, else: real TokenId
    bucle::ast::assembler::Program codeIR;       // compiled assembler
    std::string          codeRaw;               // optional code fragment attached by ": { ... }" after a factor for dumps
    std::string          terminalLexeme;        // optional debug-only hint; NOT authoritative
    NodeOrigin           origin;                // origin of the grammar element (for error grouping the grammar rules)
    PRule                nonterminalSymbol;     // non-null only for nonterminals

    // SYNERR-3: stop set for a `recover(...)` sentinel node (terminalId == TK_RECOVER).
    // Empty for every other node kind. These are the tokens at which panic-mode
    // recovery stops skipping and resumes parsing (statement-start tokens, block
    // closer); EOF is always an implicit stop.
    std::vector<bucle::lex::TokenId> recoverSet;

    // SYNERR-4b: set on a TK_PREDICT node written as `predict!` — a *mandatory*
    // fork. A lookahead matching no alternative is a hard error ("expected one of
    // {…}") rather than a soft list-exit. False for plain `predict`.
    bool predictMandatory = false;

    // BUCLE/PARSER-2: the branches of a TK_FORK node, in the grammar's order. A
    // Fork reads no input: it continues at the first branch whose FIRST set
    // holds the next token, else at forkBranches[forkDefault], else it fails
    // without consuming. It commits nothing. Its nextNode is always null; its
    // altNode is set only when it joins a predict's alt chain. Empty for every
    // other node kind.
    std::vector<PNode> forkBranches;
    int forkDefault = -1;

    // --- Constructors
    TNode();  // epsilon (TK_EMPTY)
    TNode(bucle::lex::TokenId id, PNode next, PNode alt);          // terminal (by id)
    TNode(const PRule& nonterm, PNode next, PNode alt);             // nonterminal

    // (Intentionally removed) terminal-from-string ctor:
    // TNode(const std::string& term, PNode next, PNode alt) = delete;

    // --- Classification predicates (computed; no stored bool)
    bool isTerminal()    const noexcept; // true iff not NONTERM, EMPTY, or a sentinel
    bool isNonterminal() const noexcept; // true iff terminalId == TK_NONTERM (nonterminalSymbol expected non-null)
    bool isEpsilon()     const noexcept; // true iff terminalId == TK_EMPTY
    bool isCut()         const noexcept; // true iff terminalId == TK_CUT (commit marker; SYNERR-2)
    bool isRecover()     const noexcept; // true iff terminalId == TK_RECOVER (recovery boundary; SYNERR-3)
    bool isPredict()     const noexcept; // true iff terminalId == TK_PREDICT (predictive fork; SYNERR-4)
    bool isFork()        const noexcept; // true iff terminalId == TK_FORK (lookahead choice; BUCLE/PARSER-2)
};

// -----------------------------------------------------------------------------
// TRule: named entry for a grammar rule
// -----------------------------------------------------------------------------
struct TRule {
    std::string ruleName;       // e.g. "expression"
    PNode       inputNode;      // first node of the rule's NFA-like graph
    PRule       nextRule;       // next rule in the linked list (or null if last)
    NodeOrigin  origin;         // origin of the grammar rule (for error messages and codegen factoring)

    TRule();
    TRule(const std::string& name, PNode input, PRule next);
};

} // namespace bucle::syntax

#endif // BUCLE_SYNTAX_KERNEL_HPP
