// =============================================
// File: src\core\syntax\syntax_parser.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

// Define DEBUG_PRINT_LOG to print syntax token feed

#include <unordered_set>
#include <unordered_map>
#include <vector>
#include <algorithm>
#include <string>
#include <initializer_list>
#include <iostream>
#include <functional>

#include <bucle/compiler/frontend/syntax/syntax_parser.hpp>
#include <bucle/compiler/frontend/syntax/syntax_specs.hpp>            // makeSyntaxSpec(), TK_* (syntax layer)
#include <bucle/compiler/frontend/syntax/terminal_catalog.hpp>        // TerminalCatalog
#include <bucle/compiler/frontend/lexer/lexer_kernel.hpp>
#include <bucle/compiler/frontend/lexer/lexer_engine.hpp>
#include <bucle/compiler/frontend/lexer/lexer_config.hpp>
#include <bucle/compiler/frontend/ast/ast_assembler_compiler.hpp>  // compile_script(...)
#include <bucle/compiler/frontend/ast/ast_assembler_ir.hpp>        // Program, Instr, ...

namespace {
    // Minimal escaping for display inside single quotes
    inline std::string escapeForDisplay(std::string_view s) {
        std::string out;
        out.reserve(s.size());
        for (char c : s) {
            switch (c) {
                case '\\': out += "\\\\"; break;
                case '\'': out += "\\\'"; break;
                case '\n': out += "\\n";  break;
                case '\r': out += "\\r";  break;
                case '\t': out += "\\t";  break;
                default:   out.push_back(c); break;
            }
        }
        return out;
    }

    // One-line snippet of code blocks (strip newlines, trim length)
    static inline std::string oneLineSnippet(std::string_view s, std::size_t maxLen = 80) {
        std::string out;
        out.reserve(std::min<std::size_t>(s.size(), maxLen));
        for (char c : s) {
            if (c == '\r' || c == '\n') { out += ' '; continue; }
            out.push_back(c);
            if (out.size() >= maxLen) break;
        }
        if (s.size() > maxLen) out.append("...");
        return out;
    }

    static inline std::string nodeLabel(const bucle::syntax::TNode& n) {
        using namespace bucle::syntax;
        if (n.isEpsilon())     return "e";
        if (n.isFork())        return "fork";
        if (n.isNonterminal()) return "[" + n.nonterminalSymbol->ruleName + "]";
        // terminal
        if (!n.terminalLexeme.empty()) return "'" + n.terminalLexeme + "'";
        return "tok#" + std::to_string(n.terminalId);
    }
}

namespace bucle::syntax {

using bucle::lex::LexerEngine;
using bucle::lex::LexerSpec;
using bucle::lex::Token;
using bucle::lex::TokenKind;
using bucle::lex::TokenId;

// -----------------------------------------------------------------------------
// SyntaxParser ctor/dtor
// -----------------------------------------------------------------------------
bucle::syntax::SyntaxParser::SyntaxParser()
    : spec_(makeSyntaxSpec())   // fixed SYNTAX spec
    , L(spec_)                  // construct engine with spec
    , isValid(false)
    , optLogVerbosity(0)
    , optPrintCode(false)
{
    listRule  = nullptr;
    endRule   = nullptr;
    startRule = nullptr;
    // `#lexer` lines belong to whoever builds the program lexer, not to the
    // rules: the lexer keeps them aside, and they never reach the rule parser.
    L.captureDirective("lexer");
}

bucle::syntax::SyntaxParser::~SyntaxParser() = default;

// -----------------------------------------------------------------------------
// Configuration
// -----------------------------------------------------------------------------

void bucle::syntax::SyntaxParser::setBracketDefault(BracketDefault d) noexcept { 
    bracketDefault_ = d; 
}

void bucle::syntax::SyntaxParser::setTerminalCatalog(TerminalCatalog* tc) noexcept {
    termSink_ = tc;
}

void bucle::syntax::SyntaxParser::addIncludePath(std::string dir) {
    L.addIncludePath(std::move(dir));
}

void bucle::syntax::SyntaxParser::setVerbosity(int verbosity) { optLogVerbosity = verbosity; }
void bucle::syntax::SyntaxParser::setPrintCode(bool print)    { optPrintCode = print; }

// -----------------------------------------------------------------------------
// Centralized token API 
// -----------------------------------------------------------------------------
Token bucle::syntax::SyntaxParser::peek() const {
    return L.current();
}

Token bucle::syntax::SyntaxParser::consume() {
    L.nextSymbol();
    return L.current();
}

bool bucle::syntax::SyntaxParser::atEnd() const {
    return L.current().kind == TokenKind::EndOfFile;
}

bool bucle::syntax::SyntaxParser::match(TokenId id) {
    if (peek().id == id) { consume(); return true; }
    return false;
}


// -----------------------------------------------------------------------------
// Logging / Error
// -----------------------------------------------------------------------------
void SyntaxParser::Log(const std::string& message, int verbosity /*=1*/) {
    if (verbosity <= optLogVerbosity) {
        printf("%s\n", message.c_str());
    }
}

void SyntaxParser::Error(const std::string& message, int errorCode) {
    L.reportCurrentError(message, /*tabWidth=*/4, /*useColor=*/false, std::cerr);

    // Append rule context similar to CodeParser
    if (!ruleStack_.empty()) {
        std::cerr << "  while parsing rule: " << ruleStack_.back() << "\n";
        if (ruleStack_.size() > 1) {
            std::cerr << "  rule stack: ";
            for (size_t i = 0; i < ruleStack_.size(); ++i) {
                if (i) std::cerr << " -> ";
                std::cerr << ruleStack_[i];
            }
            std::cerr << "\n";
        }
    }

    error = errorCode;
}

// -----------------------------------------------------------------------------
// Pretty/format helpers (syntax-spec aware)
// -----------------------------------------------------------------------------
std::string SyntaxParser::prettyExpectedToken(bucle::lex::TokenId id) const
{
    using namespace bucle;

    // Syntax-layer placeholders & lexer builtins commonly seen in the grammar language
    if (id == lex::TK_EOF)                          return "<end of file>";
    if (id == syntax::TK_IDENT_PLACEHOLDER ||
        id == lex::TK_IDENTIFIER)                   return "<identifier>";
    if (id == syntax::TK_NUM_PLACEHOLDER   ||
        id == lex::TK_NUMBER)                       return "<number>";
    if (id == lex::TK_STRING ||
        id == syntax::TK_STRING_PLACEHOLDER)        return "<string>";
    if (id == lex::TK_CHARLIT ||
        id == syntax::TK_CHAR_PLACEHOLDER)          return "<char>";
    if (id == syntax::TK_NEWLINE_KW ||
        id == lex::TK_NEWLINE)                      return "<newline>";
    if (id == syntax::TK_NONTERM)                   return "<NonTerminal>";  // e.g., "<name>"
    if (id == syntax::TK_TERMINAL)                  return "<terminal>";     // e.g., "'+'"

    // Prefer authoritative names/spellings from the active SYNTAX lexer spec
    const auto& spec = L.spec();

    // Terminals (operators, punctuators, keywords) — "'spelling' (NAME)"
    for (const auto& t : spec.terminals) {
        if (t.id == id) {
            const std::string spell = escapeForDisplay(t.spelling);
            if (!t.name.empty() && !spell.empty()) return "'" + spell + "' (" + t.name + ")";
            if (!spell.empty())                    return "'" + spell + "'";
            if (!t.name.empty())                   return t.name;
        }
    }

    // Delimiters — "'<open>...<close>' (NAME)"
    for (const auto& d : spec.delimiters) {
        if (d.id == id) {
            std::string repr = d.open + "..." + d.close;
            if (!d.name.empty()) return "'" + repr + "' (" + d.name + ")";
            return "'" + repr + "'";
        }
    }

    // Fallback
    return "token#" + std::to_string(id);
}

std::string SyntaxParser::formatGotToken(const Token& t) const {
    if (!t.lexeme.empty()) return "'" + t.lexeme + "'";
    if (t.id == bucle::lex::TK_EOF) return "<end of file>";
    return "token#" + std::to_string(t.id);
}

bool SyntaxParser::expectAndConsume(TokenId id, const char* context) {
    if (match(id)) return true;

    const Token got = peek();
    std::string msg = "Expected " + prettyExpectedToken(id);
    if (context && *context) msg += " " + std::string(context);
    msg += ", got " + formatGotToken(got) + ".";

    Error(msg, /*code*/ 40);
    return false;
}

std::string SyntaxParser::joinExpected(std::initializer_list<TokenId> ids) const {
    std::vector<std::string> parts;
    parts.reserve(ids.size());
    for (auto id : ids) parts.push_back(prettyExpectedToken(id));
    if (parts.empty()) return {};
    if (parts.size() == 1) return parts[0];
    // a, b, or c
    std::string out;
    for (size_t i = 0; i + 1 < parts.size(); ++i) {
        if (i) out += ", ";
        out += parts[i];
    }
    out += " or " + parts.back();
    return out;
}

// -----------------------------------------------------------------------------
// Rule Finding
// -----------------------------------------------------------------------------
void SyntaxParser::FindRule(const std::string& S, PRule& currentRule) {
    // 1) Look for an existing rule named S in [listRule, endRule)
    PRule prev = nullptr;
    PRule it   = listRule;
    while (it && it != endRule) {
        if (it->ruleName == S) {
            currentRule = it;
            return;
        }
        prev = it;
        it   = it->nextRule;
    }

    // 2) Not found → create a forward-declared rule node *before* endRule
    PRule newRule = std::make_shared<TRule>();
    newRule->ruleName = S;
    newRule->inputNode = nullptr;     // forward-declared, to be filled on definition
    newRule->nextRule  = endRule;

    if (!listRule || listRule == endRule) {
        // list is empty → this becomes the first real rule
        listRule = newRule;
    } else {
        prev->nextRule = newRule;
    }

    currentRule = newRule;
}

// -----------------------------------------------------------------------------
// Helpers
// -----------------------------------------------------------------------------
bool SyntaxParser::isFactorStart(TokenId id) {
    switch (id) {
        case TK_NONTERM:
        case TK_TERMINAL:
        case TK_NUM_PLACEHOLDER:
        case TK_IDENT_PLACEHOLDER:
        case TK_STRING_PLACEHOLDER:
        case TK_CHAR_PLACEHOLDER:
        case TK_LBRACK:
        case TK_EMPTY_KW:
        case TK_NEWLINE_KW:
        case TK_CUT_KW:
        case TK_RECOVER_KW:
        case TK_PREDICT_KW:
            return true;
        default:
            return false;
    }
}

void SyntaxParser::maybeAttachCode(PNode& node) {
    if (!node) return;

    // Optional ": { ... }" after a factor
    if (!match(TK_COLON)) return;

    const Token t = peek();
    if (t.id != TK_CODEBLOCK) {
        Error("Expected code {...} after ':'", /*errorCode*/ 2);
        return;
    }

    // 1) Save raw snippet for debug/printing
    node->codeRaw = t.lexeme;

    // 2) Compile assembler snippet into IR
    bucle::ast::assembler::Program prog;
    bucle::ast::assembler::CompileError cerr;
    bucle::ast::assembler::CompileOptions copts; // use defaults; no SourceLocation* here

    if (!bucle::ast::assembler::compileScript(node->codeRaw, prog, copts, &cerr)) {
        std::string msg = "Invalid assembler snippet";
        if (!cerr.message.empty()) {
            msg += ": " + cerr.message;
        }
        // You can append token site info if useful:
        // msg += " at " + std::to_string(t.loc.line) + ":" + std::to_string(t.loc.column);
        Error(msg, /*errorCode*/ 2);
        consume(); // consume TK_CODEBLOCK to avoid getting stuck
        return;
    }

    // 3) Attach compiled IR to the node
    node->codeIR = std::move(prog);

    // 4) Consume the code block token
    consume(); // TK_CODEBLOCK
    // lookahead now sits at the next token
}

NodeOrigin SyntaxParser::makeOriginFrom(const bucle::lex::Token& t) const {
    NodeOrigin o;
    o.fileId  = t.loc.fileId;
    o.unitId  = t.loc.unitId;
    o.line    = t.loc.line;
    o.column  = t.loc.column;
    o.fileName = L.fileNameById(t.loc.fileId);  // durable string
    return o;
}    

// -----------------------------------------------------------------------------
// Grammar tree (BUCLE/PARSER-2)
//
// A rule body is parsed into this tree first and lowered to the rule graph
// once every rule is read. The leaf nodes of the graph are made while parsing,
// in source order, so terminal ids, origins and snippets are what they always
// were; only the edges between them are decided later.
// -----------------------------------------------------------------------------
struct SyntaxParser::GItem {
    PNode leaf;                  // a leaf element: the graph node itself
    std::unique_ptr<GAlt> body;  // a bracket: its alternatives
    char quant = 0;              // a bracket: '*', '?', '+', or 0 for exactly once
    PNode out;                   // a bracket: its exit, an epsilon that carries the bracket's code
    NodeOrigin origin;           // a bracket: its '['

    bool isBracket() const noexcept { return static_cast<bool>(body); }
    // The node a ": { ... }" written after this element attaches to.
    const PNode& end() const noexcept { return body ? out : leaf; }
};

struct SyntaxParser::GSeq {
    std::vector<GItem> items;
};

struct SyntaxParser::GAlt {
    std::vector<GSeq> branches;
};

struct SyntaxParser::RuleDef {
    PRule rule;
    NodeOrigin site;             // the defining <name>
    std::unique_ptr<GAlt> body;
};

// -----------------------------------------------------------------------------
// Lowering: what the walkers will do, asked of the tree, and the tree turned
// into the rule graph.
//
// A Wirth graph expresses a choice by chaining each branch's first node to the
// next through `alt`. Both walkers take an `alt` only when a node fails without
// reading input, and never take one from an epsilon, so a chain is right only
// when every branch that something else follows begins with a terminal or with
// a nonterminal that cannot match nothing, and when that node's `alt` means
// the same in every context it is reached from. Where that holds, the graph is
// the chain it always was. Where it does not, the choice is a Fork, which
// decides by the next token. A `predict` heading the first branch keeps its
// own encoding: its alt chain is the list of branches it dispatches over.
// -----------------------------------------------------------------------------
struct SyntaxParser::Lowering {
    struct Frag {
        PNode head;                // where the fragment is entered
        std::vector<PNode> tails;  // nodes whose next is the fragment's continuation
    };

    SyntaxParser& self;
    std::unordered_map<const TRule*, bool> nullableRule;
    std::unordered_set<const TNode*> loopTargets;  // nodes a loop returns to

    Lowering(SyntaxParser& parser, const std::vector<RuleDef>& defs) : self(parser) {
        for (const auto& d : defs) nullableRule[d.rule.get()] = false;
        for (bool changed = true; changed;) {
            changed = false;
            for (const auto& d : defs) {
                bool& n = nullableRule[d.rule.get()];
                if (!n && nullable(*d.body)) { n = true; changed = true; }
            }
        }
    }

    // Can it match nothing?
    bool nullable(const GItem& it) const {
        if (it.isBracket()) {
            if (it.quant == '*' || it.quant == '?') return true;
            return nullable(*it.body);  // '+' and exactly once
        }
        const TNode& n = *it.leaf;
        if (n.isNonterminal()) {
            const auto f = nullableRule.find(n.nonterminalSymbol.get());
            return f != nullableRule.end() && f->second;
        }
        return !n.isTerminal();  // empty, cut, recover, predict
    }
    bool nullable(const GSeq& s) const {
        for (const auto& it : s.items) {
            if (!nullable(it)) return false;
        }
        return true;
    }
    bool nullable(const GAlt& a) const {
        for (const auto& b : a.branches) {
            if (nullable(b)) return true;
        }
        return false;
    }

    // The rules a body may enter before it reads a token.
    void leftCalls(const GAlt& a, std::vector<const TRule*>& out) const {
        for (const auto& b : a.branches) leftCalls(b, out);
    }
    void leftCalls(const GSeq& s, std::vector<const TRule*>& out) const {
        for (const auto& it : s.items) {
            if (it.isBracket()) leftCalls(*it.body, out);
            else if (it.leaf->isNonterminal()) out.push_back(it.leaf->nonterminalSymbol.get());
            if (!nullable(it)) return;
        }
    }

    // Every edge is set once. Overwriting one is how the old construction lost
    // nested brackets, so it is refused rather than assumed away.
    void link(PNode& slot, const PNode& to) {
        if (slot && slot != to) {
            self.ReportAt(to->origin, 1,
                          "Internal: the rule graph would lose an edge here (BUCLE/PARSER-2).", 54);
            return;
        }
        slot = to;
    }

    static PNode fork(std::vector<PNode> branches, int defaultBranch, const NodeOrigin& at) {
        auto f = std::make_shared<TNode>(syntax::TK_FORK, nullptr, nullptr);
        f->terminalLexeme = "fork";
        f->origin = at;
        f->forkBranches = std::move(branches);
        f->forkDefault = defaultBranch;
        return f;
    }

    // Fails without reading input exactly when its branch cannot start here,
    // and is reached from nowhere else that would read its alt differently.
    bool chainable(const PNode& h) const {
        if (h->altNode || loopTargets.count(h.get())) return false;
        if (h->isTerminal()) return true;
        if (!h->isNonterminal()) return false;
        const auto f = nullableRule.find(h->nonterminalSymbol.get());
        return f == nullableRule.end() || !f->second;
    }

    // A choice between branches, then `exit` when there is one (a bracket's way
    // out). Returns the node the choice is entered at.
    PNode choice(const std::vector<Frag>& br, const std::vector<bool>& canBeEmpty,
                 const PNode& exit, const NodeOrigin& at) {
        if (br.size() == 1 && !exit) return br.front().head;

        if (br.front().head->isPredict()) {
            PNode anchor = br.front().head;
            for (std::size_t i = 1; i < br.size(); ++i) {
                PNode h = br[i].head;
                if (h->altNode || loopTargets.count(h.get()))
                    h = fork({h}, canBeEmpty[i] ? 0 : -1, h->origin);
                link(anchor->altNode, h);
                anchor = h;
            }
            if (exit) link(anchor->altNode, exit);
            return br.front().head;
        }

        const std::size_t followed = exit ? br.size() : br.size() - 1;
        bool chain = true;
        for (std::size_t i = 0; i < followed && chain; ++i) chain = chainable(br[i].head);
        if (chain) {
            for (std::size_t i = 0; i + 1 < br.size(); ++i) link(br[i].head->altNode, br[i + 1].head);
            if (exit) link(br.back().head->altNode, exit);
            return br.front().head;
        }

        std::vector<PNode> targets;
        for (const auto& f : br) targets.push_back(f.head);
        int defaultBranch = -1;
        if (exit) {
            targets.push_back(exit);
            defaultBranch = static_cast<int>(targets.size()) - 1;
        } else {
            for (std::size_t i = 0; i < br.size(); ++i) {
                if (canBeEmpty[i]) { defaultBranch = static_cast<int>(i); break; }
            }
        }
        return fork(std::move(targets), defaultBranch, at);
    }

    Frag lower(GSeq& s) {
        Frag out;
        for (auto& it : s.items) {
            Frag f = lower(it);
            if (!out.head) out.head = f.head;
            else for (const auto& t : out.tails) link(t->nextNode, f.head);
            out.tails = std::move(f.tails);
        }
        return out;
    }

    Frag lower(GItem& it) {
        if (!it.isBracket()) return Frag{it.leaf, {it.leaf}};

        std::vector<Frag> br;
        std::vector<bool> canBeEmpty;
        for (auto& b : it.body->branches) {
            br.push_back(lower(b));
            canBeEmpty.push_back(nullable(b));
        }
        auto continueAt = [&](const PNode& to) {
            for (const auto& f : br)
                for (const auto& t : f.tails) link(t->nextNode, to);
        };

        PNode entry;
        switch (it.quant) {
            case '*':  // zero or more: every pass returns to the choice, which may leave
                entry = choice(br, canBeEmpty, it.out, it.origin);
                continueAt(entry);
                loopTargets.insert(entry.get());
                break;
            case '?':  // zero or one
                entry = choice(br, canBeEmpty, it.out, it.origin);
                continueAt(it.out);
                break;
            case '+':  // one or more: the first pass has no way out
                entry = choice(br, canBeEmpty, nullptr, it.origin);
                continueAt(fork({entry, it.out}, 1, it.origin));
                loopTargets.insert(entry.get());
                break;
            default:   // exactly once
                entry = choice(br, canBeEmpty, nullptr, it.origin);
                continueAt(it.out);
                break;
        }
        return Frag{entry, {it.out}};
    }

    PNode lower(GAlt& body, const NodeOrigin& at) {
        std::vector<Frag> br;
        std::vector<bool> canBeEmpty;
        for (auto& b : body.branches) {
            br.push_back(lower(b));
            canBeEmpty.push_back(nullable(b));
        }
        return choice(br, canBeEmpty, nullptr, at);
    }
};

// -----------------------------------------------------------------------------
// Factor
// Contract: consumes ≥1 token on success.
// Leaves lookahead at the first token NOT part of the factor (or right after the code block tail).
// -----------------------------------------------------------------------------
void SyntaxParser::ParseFactor(GItem& item) {
    const Token t = peek();
    PNode& startNode = item.leaf;

    if (t.id == TK_NONTERM || t.id == TK_TERMINAL ||
        t.id == TK_NUM_PLACEHOLDER || t.id == TK_IDENT_PLACEHOLDER || t.id == TK_STRING_PLACEHOLDER ||
        t.id == TK_CHAR_PLACEHOLDER ||
        t.id == TK_EMPTY_KW || t.id == TK_NEWLINE_KW || t.id == TK_CUT_KW || t.id == TK_RECOVER_KW ||
        t.id == TK_PREDICT_KW)
    {
        if (t.id == TK_NONTERM) {
            PRule currentRule;
            FindRule(t.lexeme, currentRule);
            // A rule first met as a reference takes that reference's site until
            // its definition records its own: an undefined rule is reported there.
            if (currentRule->origin.line == 0) currentRule->origin = makeOriginFrom(t);
            consume(); // eat NONTERM
            startNode = std::make_shared<TNode>(currentRule, nullptr, nullptr);
            startNode->origin = makeOriginFrom(t); // record which syntax grammar file references this rule
        }
        else if (t.id == TK_TERMINAL) {
            if (!termSink_) {
                Error("Internal: TerminalCatalog not configured in SyntaxParser.", 99);
                return;
            }

            // Use the current rule name (if available) as the occurrence context.
            const std::string occur_ctx = ruleStack_.empty() ? std::string() : ruleStack_.back();

            // Register/lookup terminal spelling → stable TokenId for CODE lexer.
            auto [termId, firstSeen] = termSink_->note(t.lexeme, occur_ctx, /*forcedId=*/-1);
            (void)firstSeen; // not needed here, but available if you want diagnostics

            if (termId == bucle::lex::TK_INVALID) {
                Error("Internal: no TokenId assigned for terminal " + formatGotToken(t) + ".", 98);
                return;
            }

            consume(); // eat TERMINAL
            startNode = std::make_shared<TNode>(termId, nullptr, nullptr);
            // Keep human-readable spelling for debug printers (optional)
            startNode->terminalLexeme = t.lexeme;
            startNode->origin = makeOriginFrom(t); // record which syntax grammar file references this terminal
        } else if (t.id == TK_EMPTY_KW) {
            consume(); // 'empty'
            startNode = std::make_shared<TNode>(); // TK_EMPTY
            startNode->origin = makeOriginFrom(t);
            maybeAttachCode(startNode); // allow ": { ... }" after 'empty' if you like
            return;
        } else if (t.id == TK_NEWLINE_KW) {
            consume(); // 'nl'
            // Creates a real terminal node matching TK_NEWLINE (builtin id=2), not an epsilon.
            startNode = std::make_shared<TNode>(bucle::lex::TK_NEWLINE, nullptr, nullptr);
            startNode->terminalLexeme = "nl";
            startNode->origin = makeOriginFrom(t);
            maybeAttachCode(startNode);
            return;
        } else if (t.id == TK_CUT_KW) {
            consume(); // 'cut'
            // SYNERR-2: commit marker. Epsilon-like (matches nothing, consumes no
            // input token), but flagged TK_CUT so the parser sets its per-rule
            // committed state — a mismatch past this point becomes a hard fail.
            startNode = std::make_shared<TNode>(syntax::TK_CUT, nullptr, nullptr);
            startNode->terminalLexeme = "cut";
            startNode->origin = makeOriginFrom(t);
            maybeAttachCode(startNode); // allow ": { ... }" after 'cut' (unusual, but consistent)
            return;
        } else if (t.id == TK_PREDICT_KW) {
            consume(); // 'predict'
            // SYNERR-4: predictive-dispatch marker. Epsilon-like (matches nothing,
            // consumes no input token), flagged TK_PREDICT. Placed as the leading
            // factor of a fork rule: the parser selects the unique alternative whose
            // FIRST set contains the lookahead token instead of backtracking.
            startNode = std::make_shared<TNode>(syntax::TK_PREDICT, nullptr, nullptr);
            startNode->terminalLexeme = "predict";
            startNode->origin = makeOriginFrom(t);
            // SYNERR-4b: `predict!` marks a mandatory fork (hard "expected one of").
            if (peek().id == TK_BANG) {
                consume();
                startNode->predictMandatory = true;
                startNode->terminalLexeme = "predict!";
            }
            maybeAttachCode(startNode); // allow ": { ... }" after 'predict' (unusual, but consistent)
            return;
        } else if (t.id == TK_RECOVER_KW) {
            consume(); // 'recover'
            // SYNERR-3: recovery boundary. Epsilon-like (matches nothing, consumes
            // no input token), flagged TK_RECOVER, and carrying a stop set of
            // terminal ids parsed from `recover( 'a', 'b', ... )`. When a later
            // item in this rule hard-fails (-1, past a cut), the parser emits the
            // diagnostic, skips to one of these tokens (or EOF), and resumes.
            startNode = std::make_shared<TNode>(syntax::TK_RECOVER, nullptr, nullptr);
            startNode->terminalLexeme = "recover";
            startNode->origin = makeOriginFrom(t);

            if (!expectAndConsume(TK_LPAREN, "to open recover(...) sync set")) return;

            // Use the current rule name (if available) as the occurrence context
            // for terminal registration, mirroring the TERMINAL factor path.
            const std::string occur_ctx = ruleStack_.empty() ? std::string() : ruleStack_.back();
            if (!termSink_) {
                Error("Internal: TerminalCatalog not configured for recover(...).", 99);
                return;
            }
            // Parse one-or-more quoted terminals, separated by optional ',' .
            for (;;) {
                const Token e = peek();
                if (e.id == TK_RPAREN) break;
                if (e.id != TK_TERMINAL) {
                    Error("recover(...) expects quoted terminals; got " + formatGotToken(e) + ".", 97);
                    return;
                }
                auto [termId, firstSeen] = termSink_->note(e.lexeme, occur_ctx, /*forcedId=*/-1);
                (void)firstSeen;
                if (termId == bucle::lex::TK_INVALID) {
                    Error("Internal: no TokenId for recover terminal " + formatGotToken(e) + ".", 96);
                    return;
                }
                startNode->recoverSet.push_back(termId);
                consume(); // eat the terminal
                if (peek().id == TK_ALTERNATIVE) consume(); // optional ',' separator
            }
            if (!expectAndConsume(TK_RPAREN, "to close recover(...) sync set")) return;
            if (startNode->recoverSet.empty()) {
                Error("recover(...) sync set must list at least one terminal.", 95);
                return;
            }

            maybeAttachCode(startNode);
            return;
        } else { // placeholders (<#>, <$>)
            consume(); // eat placeholder
            startNode = std::make_shared<TNode>(t.id, nullptr, nullptr);
            startNode->origin = makeOriginFrom(t); // record which syntax grammar file references this placeholder
        }

        maybeAttachCode(startNode);
        return;
    }

    if (t.id == TK_LBRACK) {
        consume(); // '['

        // A bracket holds alternatives, as a rule body does (BUCLE/PARSER-2).
        item.body = std::make_unique<GAlt>();
        ParseExpression(*item.body);
        if (error) return;

        // Expect closing ']'
        if (!expectAndConsume(TK_RBRACK, "to close '['")) return;

        // Optional postfix quantifier after ']' : '*', '+', '?'
        char q = 0;
        switch (peek().id) {
            case TK_STAR:  q = '*'; consume(); break;
            case TK_PLUS:  q = '+'; consume(); break;
            case TK_QMARK: q = '?'; consume(); break;
            default:       break;
        }

        // Choose semantics for bare [] (keeps backward compatibility)
        if (q == 0) {
            switch (bracketDefault_) {
                case BracketDefault::Star:       q = '*'; break; // current behavior
                case BracketDefault::Optional:   q = '?'; break;
                case BracketDefault::ExactlyOne: break;          // stays 0
            }
        }

        item.quant  = q;
        item.origin = makeOriginFrom(t); // use '[' origin for the bracket's nodes
        item.out    = std::make_shared<TNode>(); // TK_EMPTY: the bracket's exit
        item.out->origin = item.origin;

        // Attach code to the *exit* of the group so it fires once on completion
        maybeAttachCode(item.out);
        return;
    }

    const auto expected = joinExpected({ TK_NONTERM, TK_TERMINAL, TK_IDENT_PLACEHOLDER, TK_NUM_PLACEHOLDER, TK_STRING_PLACEHOLDER, TK_CHAR_PLACEHOLDER, TK_NEWLINE_KW, TK_LBRACK });
    Error("Expected factor (" + expected + "), got " + formatGotToken(t) + ".", 4);
}

// -----------------------------------------------------------------------------
// Term
// Contract: parses one or more factors in sequence.
// -----------------------------------------------------------------------------
void SyntaxParser::ParseTerm(GSeq& seq) {
    if (!isFactorStart(peek().id)) {
        const auto expected = joinExpected({ TK_NONTERM, TK_TERMINAL, TK_IDENT_PLACEHOLDER, TK_NUM_PLACEHOLDER, TK_STRING_PLACEHOLDER, TK_CHAR_PLACEHOLDER, TK_NEWLINE_KW, TK_LBRACK });
        Error("Expected factor at start of term (" + expected + "), got " + formatGotToken(peek()) + ".", 43);
        return;
    }

    do {
        seq.items.emplace_back();
        ParseFactor(seq.items.back());
        if (error) return;
    } while (isFactorStart(peek().id));

    // A second ": { ... }" after the last element replaces its code.
    PNode last = seq.items.back().end();
    maybeAttachCode(last);
}

// -----------------------------------------------------------------------------
// Expression
// Contract: parses a term and zero or more ", term" alternatives.
// -----------------------------------------------------------------------------
void SyntaxParser::ParseExpression(GAlt& alt) {
    alt.branches.emplace_back();
    ParseTerm(alt.branches.back());
    if (error) return;

    while (peek().id == TK_ALTERNATIVE) {
        consume(); // ','
        alt.branches.emplace_back();
        ParseTerm(alt.branches.back());
        if (error) return;
    }
}

// -----------------------------------------------------------------------------
// After every rule is read
// -----------------------------------------------------------------------------
void SyntaxParser::ReportAt(const NodeOrigin& at, int width, const std::string& message, int errorCode) {
    bucle::lex::SourceLocation loc;
    loc.fileId = at.fileId;
    loc.unitId = at.unitId;
    loc.line   = at.line;
    loc.column = at.column;
    L.reportErrorAt(loc, std::max(1, width), message, /*tabWidth=*/4, /*useColor=*/false, std::cerr);
    error = errorCode;
}

// What no walker can honour is refused, at a position (BUCLE/PARSER-2).
bool SyntaxParser::CheckGrammar(const std::vector<RuleDef>& defs, const Lowering& low) {
    // `predict` placement, and loops whose body can match nothing.
    struct Walk {
        SyntaxParser& self;
        const Lowering& low;

        bool check(const GAlt& a) {
            for (std::size_t bi = 0; bi < a.branches.size(); ++bi) {
                const auto& items = a.branches[bi].items;
                for (std::size_t ii = 0; ii < items.size(); ++ii) {
                    const GItem& it = items[ii];
                    if (it.isBracket()) {
                        if ((it.quant == '*' || it.quant == '+') && low.nullable(*it.body)) {
                            self.ReportAt(it.origin, 1,
                                          "This [ ] repeats a body that can match nothing, so it would "
                                          "repeat forever. Make the body read at least one token.", 51);
                            return false;
                        }
                        if (!check(*it.body)) return false;
                    } else if (it.leaf->isPredict() && (bi != 0 || ii != 0)) {
                        const std::string& word = it.leaf->terminalLexeme;
                        self.ReportAt(it.leaf->origin, static_cast<int>(word.size()),
                                      "'" + word + "' must begin the first alternative of a rule "
                                      "or of a [ ].", 53);
                        return false;
                    }
                }
            }
            return true;
        }
    };
    Walk walk{*this, low};
    for (const auto& d : defs) {
        if (!walk.check(*d.body)) return false;
    }

    // Left recursion: a rule that can enter itself before reading a token.
    std::unordered_map<const TRule*, std::vector<const TRule*>> calls;
    for (const auto& d : defs) low.leftCalls(*d.body, calls[d.rule.get()]);

    std::unordered_map<const TRule*, int> state; // 0 unseen, 1 on the path, 2 done
    std::vector<const TRule*> path;
    std::function<bool(const TRule*)> visit = [&](const TRule* r) -> bool {
        state[r] = 1;
        path.push_back(r);
        for (const TRule* c : calls[r]) {
            if (state[c] == 1) {
                std::string cycle;
                for (auto p = std::find(path.begin(), path.end(), c); p != path.end(); ++p)
                    cycle += "<" + (*p)->ruleName + "> -> ";
                cycle += "<" + c->ruleName + ">";
                ReportAt(c->origin, static_cast<int>(c->ruleName.size()) + 2,
                         "Rule <" + c->ruleName + "> is left-recursive: " + cycle +
                         ". A parser that reads from the left would enter it forever.", 52);
                return false;
            }
            if (state[c] == 0 && !visit(c)) return false;
        }
        state[r] = 2;
        path.pop_back();
        return true;
    };
    for (const auto& d : defs) {
        if (state[d.rule.get()] == 0 && !visit(d.rule.get())) return false;
    }
    return true;
}

bool SyntaxParser::LowerRules(std::vector<RuleDef>& defs, Lowering& low) {
    for (auto& d : defs) {
        d.rule->inputNode = low.lower(*d.body, d.site);
        if (error) return false;
    }
    return true;
}

// -----------------------------------------------------------------------------
// Syntax Parsing
// -----------------------------------------------------------------------------
bool SyntaxParser::parseSyntaxFile(const std::string& fileName) {
    Log("Parsing syntax file: " + fileName, 1);

    // Fresh lexer state for each parse (fixed SYNTAX spec)
    L.resetSpec(spec_);
    // A grammar is not program source: it never appears in a program diagnostic,
    // so it takes no identity from the shared file registry. Letting it do so
    // would shift the ids of the real source in dynamic mode only - where a
    // grammar is read - and token dumps print `fileId`, so the two compilation
    // modes would disagree.
    L.useIsolatedFileIds();
    if (!fileName.empty()) {
        // setFileName returns true on success
        if (!L.setFileName(fileName)) {
            Error("Unable to open syntax file: " + fileName, 6);
            return false;
        }
        // --- PRIME THE LEXER: advance once to materialize the first token
        consume();
    }

    unsigned int rulesCount = 0;
    endRule  = std::make_shared<TRule>("\x01", nullptr, nullptr);
    listRule = endRule;
    FindRule("start", startRule);

    std::vector<RuleDef> defs;
    std::unordered_map<const TRule*, std::size_t> defined; // rule -> its index in defs

    // Drive by lookahead only; no priming consume.
    while (!atEnd()) {
        if (peek().id != TK_NONTERM) {
            Error("Expected <NonTerminal> at rule start, got " + formatGotToken(peek()) + ".", 10);
            return false;
        }
        bucle::lex::Token ruleTok = peek();

        PRule h;
        FindRule(peek().lexeme, h);

        // A second definition would silently replace the first.
        if (const auto d = defined.find(h.get()); d != defined.end()) {
            const NodeOrigin& first = defs[d->second].site;
            ReportAt(makeOriginFrom(ruleTok), static_cast<int>(h->ruleName.size()) + 2,
                     "Rule <" + h->ruleName + "> is defined twice; its first definition is at " +
                     first.fileName + ":" + std::to_string(first.line) + ":" +
                     std::to_string(first.column) + ".", 50);
            return false;
        }

        h->origin = makeOriginFrom(ruleTok);    // record which syntax grammar file defines this rule
        consume();                              // eat rule name

        if (!expectAndConsume(TK_ASSIGN, "after rule name")) return false; // '='

        RuleDef def;
        def.rule = h;
        def.site = h->origin;
        def.body = std::make_unique<GAlt>();
        {
            RuleScope _rs(this, h->ruleName);    // rule context for diagnostics
            ParseExpression(*def.body);
            if (error) return false;
        }
        defined.emplace(h.get(), defs.size());
        defs.push_back(std::move(def));

        ++rulesCount;

        if (match(TK_DOT)) {
            // ended by '.'
        } else {
            if (!expectAndConsume(TK_SEMI, "after rule")) return false;
        }
    }

    // Undefined nonterminal check
    auto it = listRule;
    isValid = true;
    while (it != endRule) {
        if (defined.count(it.get()) == 0) {
            const std::string message = "Undefined symbol '" + it->ruleName + "'";
            if (it->origin.line == 0) {
                Error(message, 9); // never referenced (<start>): no site to name
            } else {
                // The first reference, underlined with its '<' and '>'.
                bucle::lex::SourceLocation loc;
                loc.fileId = it->origin.fileId;
                loc.unitId = it->origin.unitId;
                loc.line   = it->origin.line;
                loc.column = it->origin.column;
                L.reportErrorAt(loc, static_cast<int>(it->ruleName.size()) + 2, message,
                                /*tabWidth=*/4, /*useColor=*/false, std::cerr);
                error = 9;
            }
            isValid = false;
            break; // strict: stop at first undefined
        }
        it = it->nextRule;
    }
    if (!isValid) return false;

    Lowering low(*this, defs);
    if (!CheckGrammar(defs, low) || !LowerRules(defs, low)) {
        isValid = false;
        return false;
    }

    Log("Compiled " + std::to_string(rulesCount) + " rules", 1);
    return true;
}

// -----------------------------------------------------------------------------
// Printing
// -----------------------------------------------------------------------------
void SyntaxParser::PrintNodes(const PNode root, const PNode /*stopNode*/, int /*depth*/) {
    if (!root) { std::cout << "  (empty)\n"; return; }

    // Local walker that assigns small IDs and prints tree with cross-links.
    struct Walker {
        SyntaxParser* self{};
        std::unordered_map<const TNode*, std::size_t> idOf; // stable per run
        std::unordered_set<const TNode*> path;               // path-based cycle guard
        std::size_t nextId{1};

        std::size_t ensureId(const TNode* n) {
            auto it = idOf.find(n);
            if (it != idOf.end()) return it->second;
            auto id = nextId++;
            idOf.emplace(n, id);
            return id;
        }

        void printNodeHeader(const PNode& n, const std::string& prefix, bool withConnector, bool isLast) {
            const auto id = ensureId(n.get());
            if (withConnector) {
                std::cout << prefix << (isLast ? "L-- " : "+-- ");
            }
            std::cout << "[n" << id << "] " << nodeLabel(*n);
            if (self->optPrintCode && !n->codeRaw.empty()) {
                std::cout << " : {" << oneLineSnippet(n->codeRaw) << "}";
            }
            std::cout << "\n";
        }

        static std::vector<std::pair<std::string, PNode>> childrenOf(const PNode& n) {
            std::vector<std::pair<std::string, PNode>> kids;
            if (n->nextNode) kids.emplace_back("next", n->nextNode);
            if (n->altNode)  kids.emplace_back("alt",  n->altNode);
            for (std::size_t b = 0; b < n->forkBranches.size(); ++b) {
                const bool isDefault = static_cast<int>(b) == n->forkDefault;
                kids.emplace_back(isDefault ? "default" : "branch" + std::to_string(b + 1),
                                  n->forkBranches[b]);
            }
            return kids;
        }

        void visitChildEdge(const std::string& edgeName,
                            const PNode& child,
                            const std::string& prefix,
                            bool isLastChild)
        {
            if (!child) return;

            // Cross-link to an already-seen node?
            const bool seen = idOf.find(child.get()) != idOf.end();
            const bool cycle = path.count(child.get());

            if (seen) {
                const auto id = ensureId(child.get());
                std::cout << prefix << (isLastChild ? "L-- " : "+-- ")
                          << edgeName << " -> "
                          << "[n" << id << "] " << nodeLabel(*child)
                          << (cycle ? "  (cycle)" : "")
                          << "\n";
                return;
            }

            // Normal expansion
            std::cout << prefix << (isLastChild ? "L-- " : "+-- ")
                      << edgeName << ": ";
            printNodeHeader(child, /*prefix*/"", /*withConnector*/false, /*isLast*/false);

            path.insert(child.get());
            const std::string childPrefix = prefix + (isLastChild ? "   " : "|  ");

            // Children of this child: next first, then alt, then a fork's branches
            const auto kids = childrenOf(child);

            for (std::size_t i = 0; i < kids.size(); ++i) {
                visitChildEdge(kids[i].first, kids[i].second, childPrefix, i + 1 == kids.size());
            }
            path.erase(child.get());
        }

        void run(const PNode& root) {
            // Root header (no connector)
            ensureId(root.get());
            printNodeHeader(root, /*prefix*/"", /*withConnector*/false, /*isLast*/false);

            // Root children: next then alt, then a fork's branches
            const auto kids = childrenOf(root);

            path.insert(root.get());
            for (std::size_t i = 0; i < kids.size(); ++i) {
                visitChildEdge(kids[i].first, kids[i].second, /*prefix*/"", /*isLastChild*/ i + 1 == kids.size());
            }
            path.erase(root.get());
        }
    };

    Walker w{this};
    w.run(root);
}


void SyntaxParser::PrintRules(const PRule /*printRule*/) {
    PRule r = listRule;
    if (!r) { std::cout << "(no rules)\n"; return; }

    while (r && r != endRule) {
        std::cout << "\n<" << r->ruleName << "> =\n";
        if (r->inputNode) {
            // PrintNodes assigns fresh [nX] per rule for clarity
            PrintNodes(r->inputNode, nullptr, 0);
        } else {
            std::cout << "  (empty)\n";
        }
        r = r->nextRule;
    }
}

void SyntaxParser::printSyntax() {
    Log("Syntax rules:", 0);
    PrintRules(startRule);
}

// -----------------------------------------------------------------------------
// Accessors
// -----------------------------------------------------------------------------
const PRule& SyntaxParser::getStartRule() const noexcept { return startRule; }
const std::vector<bucle::lex::LexerEngine::CapturedDirective>&
SyntaxParser::lexerDirectives() const noexcept { return L.capturedDirectives(); }
const int SyntaxParser::getError() const noexcept { return error; }

} // namespace bucle::syntax
