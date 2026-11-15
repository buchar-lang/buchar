// =============================================
// File: src\core\parser\code_parser.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/frontend/lexer/token_print.hpp> // for bucle::lex::TokenNameIndex
#include <bucle/compiler/frontend/ast/ast_node_factory.hpp>  // for bucle::ast::TokenSeedMode
#include <bucle/compiler/frontend/parser/code_parser.hpp>
#include <bucle/compiler/frontend/syntax/rule_depth.hpp>
#include <bucle/compiler/frontend/ast/ast_assembler_ir.hpp>
#include <bucle/compiler/frontend/ast/ast_assembler_exec.hpp>

namespace bucle::parser {

// Turn a grammar token id (and optional grammar node) into a user-facing expectation.
static std::string describeExpected(bucle::lex::TokenId id, const bucle::syntax::TNode* node) {
    using namespace bucle;
    // Map placeholders to readable names (handles either syntax placeholders or lexer builtins)
    if (id == syntax::TK_IDENT_PLACEHOLDER || id == lex::TK_IDENTIFIER) return "<identifier>";
    if (id == syntax::TK_NUM_PLACEHOLDER   || id == lex::TK_NUMBER)     return "<number>";
    if (id == syntax::TK_STRING_PLACEHOLDER || id == lex::TK_STRING)    return "<string>";
    if (id == syntax::TK_CHAR_PLACEHOLDER   || id == lex::TK_CHARLIT)   return "<char>";
    if (id == lex::TK_NEWLINE)                                           return "<newline>";

    // If the grammar node carried a spelling, use it
    if (node && !node->terminalLexeme.empty()) {
        return "'" + node->terminalLexeme + "'";
    }

    // Fallback: numeric id
    return "token#" + std::to_string(id);
}

// SYNERR-6: the diagnostic for a keyword where the grammar wanted a name. The
// generated parser scaffold renders the identical text.
static std::string keywordAsNameMessage(const std::string& lexeme) {
    return "'" + lexeme + "' is a keyword and cannot be used as a name.";
}

static bool sameLocation(const bucle::lex::SourceLocation& a,
                         const bucle::lex::SourceLocation& b) {
    return a.fileId == b.fileId && a.unitId == b.unitId &&
           a.line == b.line && a.column == b.column;
}

// --------------------------------- Ctor / Dtor --------------------------------

CodeParser::~CodeParser() = default;

CodeParser::CodeParser(const std::shared_ptr<bucle::syntax::TRule>& startRule_,
                       const bucle::syntax::TerminalCatalog* catalog)
    : startRule(startRule_)
    , isValid(false)
    , optLogVerbosity(0)
    , optLogLexer(false)
    , error(0)
    , machine()
    , rootNode(nullptr)
    , L(bucle::lex::LexerSpec{})   // construct with a trivial spec; we reset below
    , spec_()
    , catalog_(catalog)
{
    // Parser/driver setup
    //-------- I need to fix this -------------v
    machine.bindTokenSupplier([this]() {
        return this->peek(); 
    });
    machine.setDefaultCreateTokenMode(bucle::ast::TokenSeedMode::CopyLocOnly); // cheap default

    // Build a base spec now; we’ll refresh from catalog on each parse.
    buildSpecFromCatalog();
    L.resetSpec(spec_);
    for (const auto& p : includePaths_) L.addIncludePath(p);
}

// ------------------------------ Root accessors --------------------------------

[[nodiscard]] const bucle::ast::BaseASTNode* CodeParser::root() const noexcept {
    return rootNode.get();
}

[[nodiscard]] std::unique_ptr<bucle::ast::BaseASTNode>& CodeParser::rootHandle() noexcept {
    return rootNode;
}

// ------------------------------ Identifier/Literal -----------------------------

std::optional<std::string> CodeParser::currentIdentifier() const {
    const auto& t = L.current();
    // Accept either by kind or by explicit ID (both are fine)
    if (t.kind == bucle::lex::TokenKind::Identifier ||
        t.id   == bucle::lex::TK_IDENTIFIER) {
        return t.lexeme;
    }
    // If your language wants keywords to count as identifiers, add:
    // if (t.kind == bucle::lex::TokenKind::Keyword) return t.lexeme;
    return std::nullopt;
}

std::optional<std::string> CodeParser::currentLexeme() const {
    const auto& t = L.current();
    // if (t.kind == bucle::lex::TokenKind::Number ||
    //     t.id   == bucle::lex::TK_NUMBER) {
    //     return t.lexeme;               // e.g., "42", "3.14", "1e-9"
    // }
    // if (t.kind == bucle::lex::TokenKind::String ||
    //     t.id   == bucle::lex::TK_STRING) {
    //     return t.lexeme;               // lexer already stripped/kept quotes per your spec
    // }
    // If you support block-text as a literal, uncomment:
    // if (t.kind == bucle::lex::TokenKind::BlockText ||
    //     t.id   == bucle::lex::TK_BLOCKTEXT) {
    //     return t.lexeme;
    // }
    //return std::nullopt;
    return t.lexeme; // Accept any literal token as a fallback
}

// --------------------------------- Logging ------------------------------------

void CodeParser::Log(const std::string& message, int verbosity /*=1*/) {
    if (verbosity <= optLogVerbosity) {
        printf("%s\n", message.c_str());
    }
}

// --------------------------------- Errors -------------------------------------

void CodeParser::Error(const std::string& message, int errorCode) {
    // 1) Primary, include-aware caret diagnostic from the lexer at the current token.
    //    (Shows file:line:col header, include chain, source line, caret.)
    L.reportCurrentError(message, /*tabWidth=*/4, /*useColor=*/false, std::cerr);

    // 2) Optional UX: show where we were in the grammar when this failed.
    if (!ruleStack_.empty()) {
        // Current (innermost) rule:
        std::cerr << "  while matching rule: " << ruleStack_.back() << "\n";

        // Full stack (root -> current), if it adds value:
        if (ruleStack_.size() > 1) {
            std::cerr << "  rule stack: ";
            for (size_t i = 0; i < ruleStack_.size(); ++i) {
                //if (i) std::cerr << " \u2192 "; // Unicode arrow "→"; replace with " -> " if you prefer ASCII
                if (i) std::cerr << " -> "; // Replace with " \u2192 " if you prefer Unicode arrow "→"
                std::cerr << ruleStack_[i];
            }
            std::cerr << "\n";
        }
    }

    // 3) (Optional) Show the token we actually saw, to complement the message.
    //    Keep this light; the detailed "expected ..." text should be crafted by callers where appropriate.
    const auto& t = L.current();
    std::cerr << "  got token: id=" << t.id;
    if (!t.lexeme.empty()) std::cerr << ", lexeme='" << t.lexeme << "'";
    std::cerr << "\n";

    error = errorCode;
}

void CodeParser::ErrorAt(const bucle::lex::SourceLocation& loc,
                         int width,
                         const std::string& message,
                         int errorCode)
{
    // Anchored, include-aware caret (uses LexerEngine's file/line map)
    L.reportErrorAt(loc, width, message, /*tabWidth=*/4, /*useColor=*/false, std::cerr);

    if (!ruleStack_.empty()) {
        std::cerr << "  while matching rule: " << ruleStack_.back() << "\n";
    }

    error = errorCode;
}

// --------------------------------- Token API ----------------------------------

bucle::lex::Token CodeParser::peek() const {
    // In this parser, "peek" == current token (we don't need the lookahead buffer).
    return L.current();
}

bucle::lex::Token CodeParser::consume() {
    L.nextSymbol();
    bucle::lex::Token t = L.current();
    this->logCurrentTokenIfEnabled(t);
    return t;
}

bool CodeParser::match(bucle::lex::TokenId id) {
    if (peek().id == id) { consume(); return true; }
    return false;
}

// Prefer farther token (by seq if available; else line/col)
bool CodeParser::farther(const bucle::lex::Token& t,
                    uint64_t newSeq,
                    int newDepth,
                    const bucle::parser::CodeParser::PendingError& e) {
    // SYNERR-2: a sticky (committed-cut) error is the real, localized diagnostic —
    // never let a later farther-failure overwrite it.
    if (e.sticky) return false;
    // Primary: prefer later position in the stream
    if (newSeq && e.gotSeq) {
        if (newSeq != e.gotSeq) return newSeq > e.gotSeq;
    } else if (t.loc.unitId == e.loc.unitId) {
        if (t.loc.line != e.loc.line)   return t.loc.line > e.loc.line;
        if (t.loc.column != e.loc.column) return t.loc.column > e.loc.column;
    } else {
        // Different units → prefer the newer token
        return true;
    }

    // Position tie → prefer shallower (outer) rule; at equal depth the older
    // mismatch stays, as in the generated parser's fartherThanBest().
    return newDepth < e.ruleDepth;
}

// ------------------------------- Lifecycle ------------------------------------

void CodeParser::prepareForParse() {
    // Reset diagnostics/state
    error   = 0;
    isValid = false;
    pendingErr_ = PendingError{}; // clear any previous hint
    syntaxErrorCount_ = 0;        // SYNERR-3: reset recovered-error counter
    depthAborted_ = false;        // BUCLE/PARSER-2: rule-depth limit not reached
    kwNameHas_ = false;           // SYNERR-6: forget the last keyword-as-name token

    // Reset AST/VM
    clearRootNode();
    machine.clear();

    // Rebuild spec from the catalog (keeps IDs in lockstep with the grammar).
    buildSpecFromCatalog();
    L.resetSpec(spec_);
    tokenNames_ = std::make_unique<bucle::lex::TokenNameIndex>(spec_);
    for (const auto& p : includePaths_) L.addIncludePath(p);    
}

void CodeParser::finalizeParse(bool success) noexcept {
    if (!success) {
        clearRootNode();
        machine.clear();
    }
}

// --------------------------------- Spec build ---------------------------------

void CodeParser::buildSpecFromCatalog() {
    spec_ = bucle::lex::LexerSpec{}; // start clean

    // Global knobs (manifest presets; keep old defaults if not set)
    spec_.identifiersCaseSensitive = presets_.identifiersCaseSensitive;
    spec_.skipCommentsToWhitespace = presets_.skipCommentsToWhitespace;
    spec_.handleDirectives         = presets_.handleDirectives;
    spec_.emitNewline              = presets_.emitNewline;

    // Export fixed terminals from the grammar catalog (spelling + explicit id + name)
    if (catalog_) {
        catalog_->exportTo(spec_, /*clearExisting=*/false);
    }

    // Delimiters (manifest-defined; grammar cannot define these)
    for (const auto& d : presets_.delimiters) {
        spec_.delimiters.push_back(d);
    }

    // Include paths for the lexer engine (manifest-sourced)
    for (const auto& p : presets_.includePaths) {
        spec_.includePaths.push_back(p);
    }

    // NOTE:
    //   - Identifier/Number tokens are produced by LexerEngine as TK_IDENTIFIER / TK_NUMBER.
    //   - Grammar placeholder nodes should therefore compare against those builtins.
    //     (We keep a compatibility shim in analyzeCode() in case your grammar used syntax-layer IDs.)
}

void CodeParser::addIncludePath(std::string dir) {
    spec_.includePaths.push_back(dir);
    includePaths_.push_back(std::move(dir));
    // If the engine is already constructed, add immediately as well.
    L.addIncludePath(includePaths_.back());
}

void CodeParser::applyLexerPresets(const SpecPresets& p) {
    presets_ = p;
    // Rebuild spec & reset engine so presets take effect immediately
    buildSpecFromCatalog();
    L.resetSpec(spec_);
    // Re-apply any include paths set via CLI after the presets
    for (const auto& inc : includePaths_) {
        L.addIncludePath(inc);
    }
}

// --------------------------------- Analyze Code -------------------------------

// Helper: treat syntax placeholders as equivalent to lexer builtins.
static inline bool idsEquivalent(bucle::lex::TokenId grammarId, bucle::lex::TokenId codeId) {
    using namespace bucle;
    // Exact match
    if (grammarId == codeId) return true;
    // Placeholder ↔ builtin compatibility (until grammar stores builtin ids directly)
    if (grammarId == syntax::TK_IDENT_PLACEHOLDER && codeId == lex::TK_IDENTIFIER) return true;
    if (grammarId == syntax::TK_NUM_PLACEHOLDER   && codeId == lex::TK_NUMBER)     return true;
    if (grammarId == syntax::TK_STRING_PLACEHOLDER && codeId == lex::TK_STRING)    return true;
    if (grammarId == syntax::TK_CHAR_PLACEHOLDER   && codeId == lex::TK_CHARLIT)   return true;
    return false;
}

void CodeParser::analyzeCode(const bucle::syntax::PRule& targetRule,
                             int& matchResult,
                             int recursionTest)
{
    // BUCLE/PARSER-2: the rule-depth limit both parsers share. Reaching it ends
    // the parse with one diagnostic; the generated parser's rule prologue
    // tests and reports the same.
    if (depthAborted_) {
        matchResult = -1;
        return;
    }
    if (recursionTest >= bucle::syntax::kRuleDepthLimit) {
        const auto& t = L.current();
        L.reportErrorAt(t.loc, std::max(1, static_cast<int>(t.lexeme.size())),
                        bucle::syntax::rule_depth_message(), /*tabWidth=*/4, /*useColor=*/false,
                        std::cerr);
        std::cerr << "  while matching rule: " << targetRule->ruleName << "\n";
        depthAborted_ = true;
        error = 10;
        matchResult = -1;
        return;
    }
    if (error != 0) return;

    // Track the current rule for diagnostics (auto-pop on scope exit).
    RuleScope _rs(this, targetRule->ruleName);

    // Shared assembler exec options (consistent with the generated parser):
    //   $ → identifier,  # → literal/lexeme
    bucle::ast::assembler::ExecOptions execOpt;
    execOpt.dollarResolver = [this]() -> std::optional<std::string> {
        return this->currentIdentifier();
    };
    execOpt.hashResolver   = [this]() -> std::optional<std::string> {
        return this->currentLexeme();
    };
    execOpt.atResolver     = [this]() -> std::optional<std::string> {
        return this->currentLexeme();
    };
    execOpt.ampResolver    = [this]() -> std::optional<std::string> {
        return this->currentLexeme();
    };

    // Small helper that runs the IR attached to a node via the unified executor.
    auto runIR = [&](const bucle::syntax::PNode& node) -> bool {
        if (!node || node->codeIR.empty()) return true;
        if (snippetObserver_) {
            // The generated parser names the same site from the generator's
            // constants (CLI/BUCLE-LAB-4); the file string outlives the call.
            const std::string_view leaf = bucle::syntax::grammar_file_leaf(node->origin.fileName);
            bucle::syntax::SnippetSite site;
            site.rule = targetRule->ruleName.c_str();
            site.file = node->origin.fileName.c_str() + (node->origin.fileName.size() - leaf.size());
            site.line = node->origin.line;
            site.column = node->origin.column;
            snippetObserver_(site);
        }
        bucle::ast::assembler::ExecError er;
        if (!bucle::ast::assembler::executeIR(node->codeIR, this->machine, execOpt, &er)) {
            const auto& t = L.current();
            // Wire into pendingErr_ so reportFailure() has location info.
            const int depthNow = static_cast<int>(ruleStack_.size());
            if (!pendingErr_.has || farther(t, t.seq, depthNow, pendingErr_)) {
                pendingErr_.has       = true;
                pendingErr_.loc       = t.loc;
                pendingErr_.gotSeq    = t.seq;
                pendingErr_.gotId     = t.id;
                pendingErr_.gotLexeme = t.lexeme;
                pendingErr_.expected  = "<grammar action>";
                pendingErr_.atRule    = ruleStack_.empty() ? std::string() : ruleStack_.back();
                pendingErr_.ruleDepth = depthNow;
                pendingErr_.width     = int(std::max<size_t>(1, t.lexeme.size()));
            }
            // Position-aware diagnostic via the lexer's caret reporter.
            std::string msg = "Grammar action failed";
            if (!er.message.empty()) msg += ": " + er.message;
            ErrorAt(t.loc, int(std::max<size_t>(1, t.lexeme.size())), msg, 41);
            return false;
        }
        return true;
    };

    bucle::syntax::PNode s = targetRule->inputNode;
    bool committed = false; // SYNERR-2: set by a 'cut' node in this rule invocation
    bucle::syntax::PNode predictEntry = nullptr; // SYNERR-4b: branch a 'predict' committed to

    // SYNERR-3: panic-mode recovery handler installed by a 'recover(...)' node in
    // this rule invocation (mirrors the generated parser's per-rule recovery state).
    bool hasRecover = false;
    const std::vector<bucle::lex::TokenId>* recSet = nullptr;
    bucle::syntax::PNode recResume = nullptr;
    std::size_t recDepth = 0;

    while (s) {
        bool consumedThenFailed = false; // SYNERR-6: a callee failed after consuming input
        if (s->isNonterminal()) {
            // Recurse
            const uint64_t seq0 = peek().seq;
            analyzeCode(s->nonterminalSymbol, matchResult, recursionTest + 1);

            if (matchResult == 1) {
                // Execute IR attached to the nonterminal node on success
                if (!runIR(s)) { matchResult = -1; return; }
            } else if (matchResult == 0 && s != predictEntry && peek().seq != seq0) {
                consumedThenFailed = true;
            }
        } else if (s->isCut()) {
            // SYNERR-2: commit this rule; consumes no input, then falls through.
            committed = true;
            matchResult = 1;
            if (!runIR(s)) { matchResult = -1; return; }
        } else if (s->isRecover()) {
            // SYNERR-3: install sync set + resume target; consumes no input.
            hasRecover = true;
            recSet     = &s->recoverSet;
            recResume  = s->nextNode;
            recDepth   = machine.stackSize();
            matchResult = 1;
            if (!runIR(s)) { matchResult = -1; return; }
        } else if (s->isPredict()) {
            // SYNERR-4: predictive (FIRST-set) dispatch — mirrors the generated
            // parser's `case 5` exactly (same plan, same selection, same message).
            if (!runIR(s)) { matchResult = -1; return; }
            const auto& plan = predictPlanFor(s.get());
            if (!plan.isLL1) {
                // Parity with the generated parser's #error: a non-LL(1) predict
                // fork is a grammar authoring error.
                Error("SYNERR-4: predict fork in rule '" + targetRule->ruleName +
                      "' is not LL(1) (FIRST sets overlap or >1 epsilon branch).", 13);
                matchResult = -1;
                return;
            }
            const bucle::lex::TokenId la = peek().id;
            int chosen = -1;       // branch index (plan order = next, then alt chain)
            for (int bi = 0; bi < (int)plan.branches.size(); ++bi) {
                if (bi == plan.epsilonBranch) continue;
                for (auto tok : plan.branches[bi].first) {
                    if (tok == la) { chosen = bi; break; }
                }
                if (chosen >= 0) break;
            }
            bool tookEpsilon = false;
            if (chosen < 0 && plan.epsilonBranch >= 0) {
                chosen = plan.epsilonBranch;
                tookEpsilon = true;
                forgetKeywordWants(peek()); // SYNERR-6
            }
            if (chosen < 0) {
                for (const auto& b : plan.branches)
                    for (std::size_t k = 0; k < b.first.size(); ++k)
                        noteKeywordAsName(b.first[k], peek(), b.leadsName[k] != 0);
                // No alternative's FIRST set contains the lookahead: localized error.
                // SYNERR-4b: a mandatory (`predict!`) fork hard-fails so the message
                // surfaces; an optional fork soft-fails (e.g. a list closer ends it).
                const bool hard = committed || s->predictMandatory;
                recordExpectedOneOf(plan.expectedOneOf, targetRule->ruleName, hard);
                matchResult = hard ? -1 : 0;
                return;
            }
            // Resolve the chosen branch index to its node via the shared graph:
            // branch 0 = predict->next; branch i>0 = the i-th node on predict->alt.
            bucle::syntax::PNode branchHead;
            if (chosen == 0) {
                branchHead = s->nextNode;
            } else {
                branchHead = s->altNode;
                for (int k = 1; k < chosen && branchHead; ++k) branchHead = branchHead->altNode;
            }
            // SYNERR-4b commit-after-predict: commit to a token-matched branch and
            // mark it so an internal failure localizes there instead of walking the
            // remaining (non-matching) siblings. The ε branch is the soft default and
            // does not commit.
            if (!tookEpsilon) { committed = true; predictEntry = branchHead; }
            s = branchHead;
            continue; // bypass the normal next/alt follow below
        } else if (s->isFork()) {
            // BUCLE/PARSER-2: a choice decided by the next token. It reads nothing
            // and commits nothing; with no branch for the token and no default it
            // fails like a terminal that does not match. Mirrors the generated
            // parser's `case 6` (same plan, same order, same message).
            const auto& plan = predictPlanFor(s.get());
            const bucle::lex::TokenId la = peek().id;
            int chosen = -1;
            for (int bi = 0; bi < (int)plan.branches.size() && chosen < 0; ++bi) {
                if (bi == plan.epsilonBranch) continue;
                for (auto tok : plan.branches[bi].first) {
                    if (tok == la) { chosen = bi; break; }
                }
            }
            if (chosen < 0 && plan.epsilonBranch >= 0) {
                chosen = plan.epsilonBranch;
                forgetKeywordWants(peek()); // SYNERR-6
            }
            if (chosen >= 0) {
                const bucle::syntax::PNode branch = s->forkBranches[chosen];
                s = branch;
                continue; // bypass the normal next/alt follow below
            }
            for (const auto& b : plan.branches)
                for (std::size_t k = 0; k < b.first.size(); ++k)
                    noteKeywordAsName(b.first[k], peek(), b.leadsName[k] != 0);
            recordExpectedOneOf(plan.expectedOneOf, targetRule->ruleName, /*sticky=*/false);
            matchResult = 0;
        } else if (s->isEpsilon()) {
            // Epsilon: match without consuming
            matchResult = 1;
            forgetKeywordWants(peek()); // SYNERR-6
            if (!runIR(s)) { matchResult = -1; return; }
        } else {
            // Terminal (including placeholders)
            const auto t = peek();
            if (idsEquivalent(s->terminalId, t.id)) {
                matchResult = 1;

                // Execute IR BEFORE consuming (same semantics as previous engine.run)
                if (!runIR(s)) { matchResult = -1; return; }

                consume(); // advance on terminal match
            } else {
                // Mismatch. Do NOT raise an error here (alternatives might still match).
                // Record a best-effort hint ONCE so we can surface it if the whole parse fails.
                noteKeywordAsName(s->terminalId, t,
                                  t.kind == bucle::lex::TokenKind::Keyword &&
                                  terminalLeadsName(s.get()));
                const int depthNow = static_cast<int>(ruleStack_.size());
                const uint64_t seqNow = t.seq; // filled by your LexerEngine
                if (!pendingErr_.has ||
                    farther(t, seqNow, depthNow, pendingErr_)) {
                    pendingErr_.has       = true;
                    pendingErr_.loc       = t.loc;
                    pendingErr_.gotSeq    = seqNow;
                    pendingErr_.gotId     = t.id;
                    pendingErr_.gotLexeme = t.lexeme;
                    pendingErr_.expected  = describeExpected(s->terminalId, s.get());
                    pendingErr_.atRule    = targetRule->ruleName;
                    pendingErr_.ruleDepth = depthNow;
                    pendingErr_.width     = int(std::max<size_t>(1, t.lexeme.size()));
                }
                matchResult = 0;
            }
        }

        // SYNERR-4b: a predicted branch that soft-failed must not backtrack to its
        // siblings; promote it to a hard fail so its deep error localizes here (and
        // is caught by an enclosing recover) instead of misattributing to the last
        // sibling. Mirrors the generated parser's `s == predictEntry` handling.
        if (matchResult == 0 && s == predictEntry) matchResult = -1;

        // SYNERR-6: the parser never rewinds, so a callee that consumed input
        // before failing leaves no position a sibling alternative could start
        // from. Fail here and keep the callee's error instead of trying one
        // (committed, it pins below exactly as with no alternative left).
        if (consumedThenFailed && !committed) matchResult = -1;

        // Follow result
        if (matchResult == 0) {
            // SYNERR-2: committed (past a cut) and no local alternative → pin a
            // sticky, localized error at the current token and hard-fail. Mirrors
            // the generated parser's pinMismatch(...) + return -1.
            if ((!s->altNode || consumedThenFailed) && committed) {
                const auto& ct = peek();
                pendingErr_.has       = true;
                pendingErr_.sticky    = true;
                pendingErr_.loc       = ct.loc;
                pendingErr_.gotSeq    = ct.seq;
                pendingErr_.gotId     = ct.id;
                pendingErr_.gotLexeme = ct.lexeme;
                pendingErr_.expected  = (s->isNonterminal() && s->nonterminalSymbol)
                                        ? ("<" + s->nonterminalSymbol->ruleName + ">")
                                        : s->isFork()
                                        ? ("one of { " + predictPlanFor(s.get()).expectedOneOf + " }")
                                        : describeExpected(s->terminalId, s.get());
                pendingErr_.atRule    = targetRule->ruleName;
                pendingErr_.ruleDepth = static_cast<int>(ruleStack_.size());
                pendingErr_.width     = int(std::max<size_t>(1, ct.lexeme.size()));
                matchResult = -1;
                return;
            }
            // When a nonterminal has no alternative, record a rule-level mismatch so the
            // reported error bubbles to the shallowest failing rule — mirroring the generated
            // hardcoded parser's rememberMismatch(-1, N.expected, ruleName) call.
            if (s->isNonterminal() && !s->altNode && s->nonterminalSymbol) {
                const int depthNow = static_cast<int>(ruleStack_.size());
                const auto& nt = peek();
                const uint64_t seqNow = nt.seq;
                if (!pendingErr_.has || farther(nt, seqNow, depthNow, pendingErr_)) {
                    pendingErr_.has       = true;
                    pendingErr_.loc       = nt.loc;
                    pendingErr_.gotSeq    = seqNow;
                    pendingErr_.gotId     = nt.id;
                    pendingErr_.gotLexeme = nt.lexeme;
                    pendingErr_.expected  = "<" + s->nonterminalSymbol->ruleName + ">";
                    pendingErr_.atRule    = targetRule->ruleName;
                    pendingErr_.ruleDepth = depthNow;
                    pendingErr_.width     = int(std::max<size_t>(1, nt.lexeme.size()));
                }
            }
            s = s->altNode;              // try alternative (null if none)
        } else if (matchResult == 1) {
            s = s->nextNode;             // continue the sequence
        } else {
            // matchResult < 0: a committed item hard-failed. SYNERR-3: if a
            // recover(...) handler is active and the budget is not exhausted,
            // emit the pinned diagnostic, discard the partial AST, skip to a sync
            // token, and resume the next item instead of aborting. Mirrors the
            // generated parser's recovery in emit_parser_rules.cpp.
            if (hasRecover && !depthAborted_ && recoveryBudgetLeft()) {
                emitPendingSyntaxError();
                unwindAstTo(recDepth);
                skipToSync(*recSet);
                s = recResume;
                if (!s) { matchResult = 1; return; }
                continue;
            }
            return;
        }
    }
}


// --------------------------------- Parse Code ---------------------------------

bool CodeParser::parseCode(const std::string& programPath) {
    Log("Parsing the program: " + programPath, 2);

    prepareForParse();

    // Open file via lexer and prime the stream.
    if (!L.setFileName(programPath)) {
        Error("Unable to open the program file: " + programPath, 11);
        finalizeParse(false);
        return false;
    }

    // Prime once to materialize the first token
    consume();

    int result = 1;
    try {
        analyzeCode(startRule, result, /*recursionTest=*/0);
    } catch (const std::exception& e) {
        // ASTComputer or other internal exception during parsing.
        // pendingErr_ holds the deepest terminal mismatch seen so far — the actual
        // syntax error that triggered the cascade (e.g., wrong token after ';').
        // BUCHAR/1-94: a lexer error token carries its message as its lexeme;
        // it is reported as that message at its own position, never as source.
        const bool lexError = pendingErr_.has && pendingErr_.gotId == bucle::lex::TK_ERROR;
        const std::string msg = lexError ? pendingErr_.gotLexeme
            : pendingErr_.has
            ? ("Syntax error (unexpected '" + pendingErr_.gotLexeme +
               "' while matching " + pendingErr_.atRule + ")")
            : (std::string("Parse error: ") + e.what());
        if (pendingErr_.has)
            ErrorAt(pendingErr_.loc, lexError ? 1 : pendingErr_.width, msg, 12);
        else
            Error("Parse error: " + std::string(e.what()), 12);
        finalizeParse(false);
        return false;
    }

    // Optional: enforce full consumption (no trailing tokens)
    if (result == 1 && error == 0 && L.current().id != bucle::lex::TK_EOF) {
        result = 0; // trailing junk
    }

    // Optional: enforce full consumption (no trailing tokens)
    if (result == 1 && error == 0 && L.current().id != bucle::lex::TK_EOF) {
        // Treat as a failure with "expected EOF"
        if (!pendingErr_.has) {
            pendingErr_.has       = true;
            pendingErr_.loc       = L.current().loc;
            pendingErr_.gotSeq    = L.current().seq;
            pendingErr_.gotId     = L.current().id;
            pendingErr_.gotLexeme = L.current().lexeme;
            pendingErr_.expected  = "<end of file>";
            pendingErr_.atRule    = startRule ? startRule->ruleName : std::string{};
            pendingErr_.ruleDepth = 0;
            pendingErr_.width     = int(std::max<size_t>(1, L.current().lexeme.size()));
        }
        result = 0;
    }

    // SYNERR-3: the parse may have completed via panic-mode recovery, but if any
    // syntax error was emitted the AST is partial/unreliable — fail the parse
    // (the errors were already printed in source order during recovery).
    if (result == 1 && error == 0 && syntaxErrorCount_ > 0) {
        finalizeParse(false);
        return false;
    }

    if (result == 1 && error == 0) {
        // Successful parse: take AST from RA (your convention)
        if (!optSyntaxCheck) {
            machine.pop(bucle::ast::Register::RA);
            auto newRoot = machine.take(bucle::ast::Register::RA);
            if (!newRoot) {
                Error("Parsing failed: no AST in RA.", 1);
                finalizeParse(false);
                return false;
            }
            rootNode = std::move(newRoot);
            Log("Program parsed successfully. AST generated.", 1);
        } else {
            rootNode = nullptr;
            Log("Syntax check passed. No AST generated.", 1);
        }
        isValid = true;

        finalizeParse(true);
        return true;
    }

    // Failure path
    if (error == 0) {
        // Build a precise message from the pending hint if we have one.
        if (pendingIsKeywordAsName()) {
            ErrorAt(pendingErr_.loc, pendingErr_.width,
                    keywordAsNameMessage(pendingErr_.gotLexeme), /*code*/ 21);
        } else if (pendingErr_.has && pendingErr_.gotId == bucle::lex::TK_ERROR) {
            // BUCHAR/1-94: the lexer's own message, at the lexer's position.
            ErrorAt(pendingErr_.loc, 1, pendingErr_.gotLexeme, /*code*/ 21);
        } else if (pendingErr_.has) {
            const bool gotEOF = (pendingErr_.gotId == bucle::lex::TK_EOF);
            std::string got = gotEOF ? "<end of file>"
                                    : (pendingErr_.gotLexeme.empty()
                                        ? ("token#" + std::to_string(pendingErr_.gotId))
                                        : "'" + pendingErr_.gotLexeme + "'");

            std::string msg = "Unexpected token. Expected " + pendingErr_.expected + ", got " + got + ".";
            if (!pendingErr_.atRule.empty()) {
                msg += " While matching rule: " + pendingErr_.atRule + ".";
            }
            ErrorAt(pendingErr_.loc, pendingErr_.width, msg, /*code*/ 21);
            // Match the generated hardcoded parser's reportFailure() "got token" line.
            std::cerr << "  got token: id=" << pendingErr_.gotId;
            if (!pendingErr_.gotLexeme.empty())
                std::cerr << ", lexeme='" << pendingErr_.gotLexeme << "'";
            std::cerr << '\n';
        } else {
            // Generic fallback
            Error("Program has a syntax error.", /*code*/ 2);
        }
    }

    finalizeParse(false);
    return false;
}

// --------------------------------- AST Management -----------------------------

void CodeParser::clearRootNode() noexcept {
    rootNode.reset();
}

// --------------------------------- SYNERR-3 recovery --------------------------

// Emit the current pinned error as one diagnostic at a recovery point, count it,
// and clear pendingErr_ so the next statement collects a fresh error. Calls
// L.reportErrorAt directly (NOT ErrorAt) so no extra "while matching rule" line
// is appended mid-walk — byte-identical to the generated parser's
// emitPendingSyntaxError(), preserving the multi-error sequence parity.
void CodeParser::emitPendingSyntaxError() {
    if (!pendingErr_.has) return;
    const bool gotEOF = (pendingErr_.gotId == bucle::lex::TK_EOF);
    std::string got = gotEOF ? std::string("<end of file>")
                             : (pendingErr_.gotLexeme.empty()
                                ? ("token#" + std::to_string(pendingErr_.gotId))
                                : ("'" + pendingErr_.gotLexeme + "'"));
    std::string msg = "Unexpected token. Expected " + pendingErr_.expected + ", got " + got + ".";
    if (!pendingErr_.atRule.empty()) msg += " While matching rule: " + pendingErr_.atRule + ".";
    if (pendingIsKeywordAsName()) msg = keywordAsNameMessage(pendingErr_.gotLexeme);
    const bool lexError = pendingErr_.gotId == bucle::lex::TK_ERROR;
    if (lexError) msg = pendingErr_.gotLexeme;
    L.reportErrorAt(pendingErr_.loc, lexError ? 1 : std::max(1, pendingErr_.width), msg,
                    /*tabWidth=*/4, /*useColor=*/false, std::cerr);
    ++syntaxErrorCount_;
    pendingErr_ = PendingError{}; // clear (incl. sticky) for the next item
}

void CodeParser::unwindAstTo(std::size_t depth) {
    // Drop partial AST handles left by the broken statement. Handles are
    // non-owning (the arena owns the nodes), so discarding them is safe.
    while (machine.stackSize() > depth) machine.pop(bucle::ast::Register::RD);
}

void CodeParser::skipToSync(const std::vector<bucle::lex::TokenId>& syncSet) {
    // Convention: syncSet[0] is the consumable separator (e.g. ';') — consumed on
    // a match so parsing resumes at the next statement; syncSet[1..] are
    // stop-before tokens (e.g. the block closer '::') left for the enclosing rule.
    for (;;) {
        const auto t = peek();
        if (t.id == bucle::lex::TK_EOF) return;
        for (std::size_t i = 0; i < syncSet.size(); ++i) {
            if (idsEquivalent(syncSet[i], t.id)) {
                if (i == 0) consume();
                return;
            }
        }
        consume();
    }
}

// --------------------------------- SYNERR-6 keyword as a name -----------------

// Accumulate what the grammar wanted at a keyword token. Called on every
// terminal mismatch and for every FIRST token of a predict fork that matched no
// branch. The keyword sits where a name belongs when an identifier was wanted
// and nothing else word-like was: a wanted literal means a value could start
// here, a wanted keyword that a statement, expression or type could. SYNERR-8:
// a wanted keyword a name follows (`ref` in `'ref' <ident>`) says neither.
void CodeParser::noteKeywordAsName(bucle::lex::TokenId grammarId, const bucle::lex::Token& t,
                                   bool leadsName) {
    using namespace bucle;
    if (t.kind != lex::TokenKind::Keyword) return;
    if (!kwNameHas_ || !sameLocation(kwNameLoc_, t.loc)) {
        kwNameHas_   = true;
        kwNameLoc_   = t.loc;
        kwWantName_  = false;
        kwWantOther_ = false;
    }
    if (idsEquivalent(grammarId, lex::TK_IDENTIFIER)) {
        kwWantName_ = true;
    } else if (idsEquivalent(grammarId, lex::TK_NUMBER) ||
               idsEquivalent(grammarId, lex::TK_STRING) ||
               idsEquivalent(grammarId, lex::TK_CHARLIT) ||
               (L.isKeywordId(grammarId) && !leadsName)) {
        kwWantOther_ = true;
    }
}

// An optional element resolved to empty at this token: the alternatives it
// passed over no longer describe what may stand here. SYNERR-8: where they
// wanted a name and nothing else word-like, a name still could stand here
// (`def f(record: int)`, whose parameter list may be empty); where a value or
// construct could also start (`P( end`), the name went with it.
void CodeParser::forgetKeywordWants(const bucle::lex::Token& t) {
    if (!kwNameHas_ || !sameLocation(kwNameLoc_, t.loc)) return;
    if (kwWantOther_) kwWantName_ = false;
    kwWantOther_ = false;
}

// SYNERR-8: the element after this terminal can begin only with a name.
bool CodeParser::terminalLeadsName(const bucle::syntax::TNode* n) {
    ensurePredictTables();
    return bucle::syntax::terminal_leads_name(predictFirst_, n);
}

// The pending error sits on a keyword where only a name was wanted.
bool CodeParser::pendingIsKeywordAsName() const {
    return pendingErr_.has && kwNameHas_ && kwWantName_ && !kwWantOther_ &&
           !pendingErr_.gotLexeme.empty() && sameLocation(pendingErr_.loc, kwNameLoc_);
}

// --------------------------------- SYNERR-4 predictive dispatch --------------

void CodeParser::ensurePredictTables() {
    if (predictReady_) return;
    // Same shared syntax solver the generated emitter uses → identical FIRST sets,
    // identical "expected one of {…}" text (parity fixpoint).
    predictFirst_     = bucle::syntax::compute_first_tables(startRule.get());
    predictSpellings_ = bucle::syntax::build_terminal_spellings(startRule.get());
    predictReady_     = true;
}

const bucle::syntax::PredictPlan&
CodeParser::predictPlanFor(const bucle::syntax::TNode* n) {
    ensurePredictTables();
    auto it = predictPlanCache_.find(n);
    if (it != predictPlanCache_.end()) return it->second;
    bucle::syntax::PredictPlan plan =
        n->isFork() ? bucle::syntax::analyze_fork(n, predictFirst_, predictSpellings_)
                    : bucle::syntax::analyze_predict_fork(n, predictFirst_, predictSpellings_);
    auto res = predictPlanCache_.emplace(n, std::move(plan));
    return res.first->second;
}

void CodeParser::recordExpectedOneOf(const std::string& oneOf,
                                     const std::string& ruleName, bool sticky) {
    const auto t = peek();
    const int depth = static_cast<int>(ruleStack_.size());
    if (!sticky && !farther(t, t.seq, depth, pendingErr_)) return;
    pendingErr_.has       = true;
    pendingErr_.sticky    = sticky;
    pendingErr_.loc       = t.loc;
    pendingErr_.gotSeq    = t.seq;
    pendingErr_.gotId     = t.id;
    pendingErr_.gotLexeme = t.lexeme;
    pendingErr_.expected  = std::string("one of { ") + oneOf + " }";
    pendingErr_.atRule    = ruleName;
    pendingErr_.ruleDepth = depth;
    pendingErr_.width     = int(std::max<size_t>(1, t.lexeme.size()));
}

// --------------------------------- Language Management --------------------

void CodeParser::setAstLanguageKey(const std::string& langKey) {
    machine.setLanguageKey(langKey);
}

void CodeParser::setAstEngineLogger(std::ostream* os, bucle::ast::ASTComputer::LogLevel level) {
    machine.setLogger(os, level);
}

void CodeParser::setSyntaxCheck(bool enable) {
    optSyntaxCheck = enable;
    machine.setSyntaxCheck(enable);
}

void CodeParser::setSnippetObserver(bucle::syntax::SnippetObserver observer) {
    snippetObserver_ = std::move(observer);
}

// --------------------------------- Verbosity / CopySources --------------------

void CodeParser::setVerbosity(int verbosity) {
    optLogVerbosity = verbosity;
}

void bucle::parser::CodeParser::setLogLexer(bool enable) {
  optLogLexer = enable;
}

// Centralized logging hook: prints the given token if logging is enabled.
void bucle::parser::CodeParser::logCurrentTokenIfEnabled(const bucle::lex::Token& t) {
  if (!optLogLexer) return;
  if (!tokenNames_) {
    tokenNames_ = std::make_unique<bucle::lex::TokenNameIndex>(spec_);
  };
  std::cout << "LexerEngine: ";
  bucle::lex::print_token(t, *tokenNames_, std::cout);
}

// --------------------------------- Caret helpers ------------------------------

std::string CodeParser::expandTabs(const std::string& s, int tabW) {
    std::string out;
    out.reserve(s.size());
    int col = 1;
    for (char c : s) {
        if (c == '\t') {
            int spaces = tabW - ((col - 1) % tabW);
            out.append(spaces, ' ');
            col += spaces;
        } else {
            out.push_back(c);
            col += 1;
        }
    }
    return out;
}

int CodeParser::visualColumnFor(const std::string& raw, int column1Based, int tabW) {
    int visCol = 1;
    int limit  = std::max(1, column1Based) - 1; // chars BEFORE the caret
    for (int i = 0; i < limit && i < static_cast<int>(raw.size()); ++i) {
        if (raw[i] == '\t') {
            int spaces = tabW - ((visCol - 1) % tabW);
            visCol += spaces;
        } else {
            visCol += 1;
        }
    }
    return visCol;
}

std::string CodeParser::caretLine(int visualCol) {
    if (visualCol < 1) visualCol = 1;
    return std::string(static_cast<std::size_t>(visualCol - 1), '-') + "^";
}

} // namespace bucle::parser
