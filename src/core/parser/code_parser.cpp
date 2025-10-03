// =============================================
// File: src\core\parser\code_parser.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include <buchar/ast/ast_node_factory.hpp>  // for buchar::ast::TokenSeedMode
#include <buchar/parser/code_parser.hpp>
#include <buchar/ast/ast_assembler_ir.hpp>
#include <buchar/ast/ast_assembler_exec.hpp>

namespace buchar::parser {

// Turn a grammar token id (and optional grammar node) into a user-facing expectation.
static std::string describeExpected(buchar::lex::TokenId id, const buchar::syntax::TNode* node) {
    using namespace buchar;
    // Map placeholders to readable names (handles either syntax placeholders or lexer builtins)
    if (id == syntax::TK_IDENT_PLACEHOLDER || id == lex::TK_IDENTIFIER) return "<identifier>";
    if (id == syntax::TK_NUM_PLACEHOLDER   || id == lex::TK_NUMBER)     return "<number>";
    if (id == lex::TK_STRING)                                            return "<string>";

    // If the grammar node carried a spelling, use it
    if (node && !node->terminalLexeme.empty()) {
        return "'" + node->terminalLexeme + "'";
    }

    // Fallback: numeric id
    return "token#" + std::to_string(id);
}

// --------------------------------- Ctor / Dtor --------------------------------

CodeParser::~CodeParser() = default;

CodeParser::CodeParser(const std::shared_ptr<buchar::syntax::TRule>& startRule_,
                       const buchar::syntax::TerminalCatalog* catalog)
    : startRule(startRule_)
    , isValid(false)
    , optLogVerbosity(0)
    , optCopySources(false)
    , error(0)
    , machine()
    , rootNode(nullptr)
    , L(buchar::lex::LexerSpec{})   // construct with a trivial spec; we reset below
    , spec_()
    , catalog_(catalog)
{
    // Parser/driver setup
    //-------- I need to fix this -------------v
    machine.bindTokenSupplier([this]() {
        return this->peek(); 
    });
    machine.setDefaultCreateTokenMode(buchar::ast::TokenSeedMode::CopyLocOnly); // cheap default

    // Build a base spec now; we’ll refresh from catalog on each parse.
    buildSpecFromCatalog();
    L.resetSpec(spec_);
    for (const auto& p : includePaths_) L.addIncludePath(p);
}

// ------------------------------ Root accessors --------------------------------

[[nodiscard]] const buchar::ast::BaseASTNode* CodeParser::root() const noexcept {
    return rootNode.get();
}

[[nodiscard]] std::unique_ptr<buchar::ast::BaseASTNode>& CodeParser::rootHandle() noexcept {
    return rootNode;
}

// ------------------------------ Identifier/Literal -----------------------------

std::optional<std::string> CodeParser::currentIdentifier() const {
    const auto& t = L.current();
    // Accept either by kind or by explicit ID (both are fine)
    if (t.kind == buchar::lex::TokenKind::Identifier ||
        t.id   == buchar::lex::TK_IDENTIFIER) {
        return t.lexeme;
    }
    // If your language wants keywords to count as identifiers, add:
    // if (t.kind == buchar::lex::TokenKind::Keyword) return t.lexeme;
    return std::nullopt;
}

std::optional<std::string> CodeParser::currentLexeme() const {
    const auto& t = L.current();
    // if (t.kind == buchar::lex::TokenKind::Number ||
    //     t.id   == buchar::lex::TK_NUMBER) {
    //     return t.lexeme;               // e.g., "42", "3.14", "1e-9"
    // }
    // if (t.kind == buchar::lex::TokenKind::String ||
    //     t.id   == buchar::lex::TK_STRING) {
    //     return t.lexeme;               // lexer already stripped/kept quotes per your spec
    // }
    // If you support block-text as a literal, uncomment:
    // if (t.kind == buchar::lex::TokenKind::BlockText ||
    //     t.id   == buchar::lex::TK_BLOCKTEXT) {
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


// --------------------------------- Token API ----------------------------------

buchar::lex::Token CodeParser::peek() const {
    // In this parser, "peek" == current token (we don't need the lookahead buffer).
    return L.current();
}

buchar::lex::Token CodeParser::consume() {
    L.nextSymbol();
    return L.current();
}

bool CodeParser::match(buchar::lex::TokenId id) {
    if (peek().id == id) { consume(); return true; }
    return false;
}

// ------------------------------- Lifecycle ------------------------------------

void CodeParser::prepareForParse() {
    // Reset diagnostics/state
    error   = 0;
    isValid = false;
    pendingErr_ = PendingError{}; // clear any previous hint

    // Reset AST/VM
    clearRootNode();
    machine.clear();

    // Rebuild spec from the catalog (keeps IDs in lockstep with the grammar).
    buildSpecFromCatalog();
    L.resetSpec(spec_);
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
    spec_ = buchar::lex::LexerSpec{}; // start clean

    // Global knobs (tune as you like)
    spec_.identifiersCaseSensitive = true;
    spec_.skipCommentsToWhitespace = true;
    spec_.handleDirectives         = true;

    // Export fixed terminals from the grammar catalog (spelling + explicit id + name)
    if (catalog_) {
        catalog_->exportTo(spec_, /*clearExisting=*/false);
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

// --------------------------------- Analyze Code -------------------------------

// Helper: treat syntax placeholders as equivalent to lexer builtins.
static inline bool idsEquivalent(buchar::lex::TokenId grammarId, buchar::lex::TokenId codeId) {
    using namespace buchar;
    // Exact match
    if (grammarId == codeId) return true;
    // Placeholder ↔ builtin compatibility (until grammar stores builtin ids directly)
    if (grammarId == syntax::TK_IDENT_PLACEHOLDER && codeId == lex::TK_IDENTIFIER) return true;
    if (grammarId == syntax::TK_NUM_PLACEHOLDER   && codeId == lex::TK_NUMBER)     return true;
    return false;
}

/*
void CodeParser::analyzeCode(const buchar::syntax::PRule& targetRule,
                             int& matchResult,
                             int recursionTest)
{
    if (recursionTest >= recursionLimit) {
        Error("Recursion limit reached: " + std::to_string(recursionLimit) +
              ". Structure too complicated. Cannot continue in compilation.", 10);
        matchResult = -1;
        return;
    }
    if (error != 0) return;

    // Track the current rule for diagnostics (auto-pop on scope exit).
    RuleScope _rs(this, targetRule->ruleName);

    // Map IR reg -> ASTComputer reg
    auto toReg = [](buchar::ast::assembler::Reg r) -> buchar::ast::Register {
        switch (r) {
            case buchar::ast::assembler::Reg::RA: return buchar::ast::Register::RA;
            case buchar::ast::assembler::Reg::RB: return buchar::ast::Register::RB;
            case buchar::ast::assembler::Reg::RC: return buchar::ast::Register::RC;
        }
        return buchar::ast::Register::RA; // default/fallback
    };

    // Resolve SET values and placeholders on demand
    auto resolveValue = [this](const buchar::ast::assembler::Value& v) -> std::optional<std::string> {
        switch (v.kind) {
            case buchar::ast::assembler::ValueKind::Literal:
                return v.text;
            case buchar::ast::assembler::ValueKind::PlaceholderDollar: {   // '$' → identifier
                return this->currentIdentifier();
            }
            case buchar::ast::assembler::ValueKind::PlaceholderHash: {     // '#' → literal/lexeme
                return this->currentLexeme();
            }
        }
        return std::nullopt;
    };

    // Inline IR interpreter that drives ASTComputer
    auto runIR = [&, this](const buchar::syntax::PNode& node) -> bool {
        if (!node || node->codeIR.empty()) return true;

        for (const auto& ins : node->codeIR) {
            switch (ins.op) {
                case buchar::ast::assembler::Op::Create:
                    this->machine.create(toReg(ins.dst), ins.nodeType);
                    break;

                case buchar::ast::assembler::Op::Push:
                    this->machine.push(toReg(ins.dst));
                    break;

                case buchar::ast::assembler::Op::Pop:
                    this->machine.pop(toReg(ins.dst));
                    break;

                case buchar::ast::assembler::Op::Set: {
                    auto val = resolveValue(ins.value);
                    if (!val) {
                        Error("Assembler IR: unresolved placeholder in SET", 41); // 41 = error code for IR exec
                        return false;
                    }
                    this->machine.setField(toReg(ins.dst), ins.field, *val);
                    break;
                }

                case buchar::ast::assembler::Op::SetNode:
                    this->machine.setNode(toReg(ins.dst), ins.field, toReg(ins.src));
                    break;

                case buchar::ast::assembler::Op::PushToken:
                    this->machine.pushToken(ins.value.adopt);
                    break;

                case buchar::ast::assembler::Op::PopToken:
                    this->machine.popToken(toReg(ins.dst), ins.value.adopt);
                    break;
            }
        }
        return true;
    };

    buchar::syntax::PNode s = targetRule->inputNode;

    while (s) {
        if (s->isNonterminal()) {
            // Recurse
            analyzeCode(s->nonterminalSymbol, matchResult, recursionTest + 1);

            if (matchResult == 1) {
                // Execute IR attached to the nonterminal node on success
                if (!runIR(s)) { matchResult = -1; return; }
            }
        } else if (s->isEpsilon()) {
            // Epsilon: match without consuming
            matchResult = 1;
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
                if (!pendingErr_.has) {
                    pendingErr_.has       = true;
                    pendingErr_.loc       = t.loc;
                    pendingErr_.gotId     = t.id;
                    pendingErr_.gotLexeme = t.lexeme;
                    pendingErr_.expected  = describeExpected(s->terminalId, s.get());
                    pendingErr_.atRule    = targetRule->ruleName;
                }
                matchResult = 0;
            }
        }

        // Follow result
        if (matchResult == 0) {
            s = s->altNode;              // try alternative
        } else if (matchResult == 1) {
            s = s->nextNode;             // continue the sequence
        } else {
            // matchResult < 0: propagate error/abort
            return;
        }
    }
}
*/

void CodeParser::analyzeCode(const buchar::syntax::PRule& targetRule,
                             int& matchResult,
                             int recursionTest)
{
    if (recursionTest >= recursionLimit) {
        Error("Recursion limit reached: " + std::to_string(recursionLimit) +
              ". Structure too complicated. Cannot continue in compilation.", 10);
        matchResult = -1;
        return;
    }
    if (error != 0) return;

    // Track the current rule for diagnostics (auto-pop on scope exit).
    RuleScope _rs(this, targetRule->ruleName);

    // Shared assembler exec options (consistent with the generated parser):
    //   $ → identifier,  # → literal/lexeme
    buchar::ast::assembler::ExecOptions execOpt;
    execOpt.dollarResolver = [this]() -> std::optional<std::string> {
        return this->currentIdentifier();
    };
    execOpt.hashResolver   = [this]() -> std::optional<std::string> {
        return this->currentLexeme();
    };

    // Small helper that runs the IR attached to a node via the unified executor.
    auto runIR = [&](const buchar::syntax::PNode& node) -> bool {
        if (!node || node->codeIR.empty()) return true;
        buchar::ast::assembler::ExecError er;
        if (!buchar::ast::assembler::executeIR(node->codeIR, this->machine, execOpt, &er)) {
            std::string msg = "Assembler IR execution failed";
            if (!er.message.empty()) msg += (": " + er.message);
            Error(msg, /*errorCode*/ 41);
            return false;
        }
        return true;
    };

    buchar::syntax::PNode s = targetRule->inputNode;

    while (s) {
        if (s->isNonterminal()) {
            // Recurse
            analyzeCode(s->nonterminalSymbol, matchResult, recursionTest + 1);

            if (matchResult == 1) {
                // Execute IR attached to the nonterminal node on success
                if (!runIR(s)) { matchResult = -1; return; }
            }
        } else if (s->isEpsilon()) {
            // Epsilon: match without consuming
            matchResult = 1;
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
                if (!pendingErr_.has) {
                    pendingErr_.has       = true;
                    pendingErr_.loc       = t.loc;
                    pendingErr_.gotId     = t.id;
                    pendingErr_.gotLexeme = t.lexeme;
                    pendingErr_.expected  = describeExpected(s->terminalId, s.get());
                    pendingErr_.atRule    = targetRule->ruleName;
                }
                matchResult = 0;
            }
        }

        // Follow result
        if (matchResult == 0) {
            s = s->altNode;              // try alternative
        } else if (matchResult == 1) {
            s = s->nextNode;             // continue the sequence
        } else {
            // matchResult < 0: propagate error/abort
            return;
        }
    }
}


// --------------------------------- Parse Code ---------------------------------

bool CodeParser::parseCode(const std::string& programPath) {
    prepareForParse();

    // Open file via lexer and prime the stream.
    if (!L.setFileName(programPath)) {
        Error("Unable to open the program file: " + programPath, 11);
        finalizeParse(false);
        return false;
    }

    // Prime once to materialize the first token
    consume();

    Log("Parsing the program: " + programPath, 0);

    int result = 1;
    try {
        analyzeCode(startRule, result, /*recursionTest=*/0);
    } catch (const std::exception& e) {
        Log(std::string("Exception during parsing: ") + e.what(), 0);
        error = 12;
    }

    // Optional: enforce full consumption (no trailing tokens)
    if (result == 1 && error == 0 && L.current().id != buchar::lex::TK_EOF) {
        result = 0; // trailing junk
    }

    // Optional: enforce full consumption (no trailing tokens)
    if (result == 1 && error == 0 && L.current().id != buchar::lex::TK_EOF) {
        // Treat as a failure with "expected EOF"
        if (!pendingErr_.has) {
            pendingErr_.has       = true;
            pendingErr_.loc       = L.current().loc;
            pendingErr_.gotId     = L.current().id;
            pendingErr_.gotLexeme = L.current().lexeme;
            pendingErr_.expected  = "<end of file>";
            pendingErr_.atRule    = startRule ? startRule->ruleName : std::string{};
        }
        result = 0;
    }

    if (result == 1 && error == 0) {
        // Successful parse: take AST from RA (your convention)
        machine.pop(buchar::ast::Register::RA);
        auto newRoot = machine.take(buchar::ast::Register::RA);
        if (!newRoot) {
            Error("Parsing failed: no AST in RA.", 1);
            finalizeParse(false);
            return false;
        }
        rootNode = std::move(newRoot);
        isValid = true;

        if (optCopySources) {
            auto disp = expandTabs(L.currentLineStr());
            Log(disp, 0);
        }

        Log("Program parsed successfully.", 0);
        finalizeParse(true);
        return true;
    }

    // Failure path
    if (error == 0) {
        // Build a precise message from the pending hint if we have one.
        if (pendingErr_.has) {
            const bool gotEOF = (pendingErr_.gotId == buchar::lex::TK_EOF);
            std::string got = gotEOF ? "<end of file>"
                                    : (pendingErr_.gotLexeme.empty()
                                        ? ("token#" + std::to_string(pendingErr_.gotId))
                                        : "'" + pendingErr_.gotLexeme + "'");

            std::string msg = "Unexpected token. Expected " + pendingErr_.expected + ", got " + got + ".";
            if (!pendingErr_.atRule.empty()) {
                msg += " While matching rule: " + pendingErr_.atRule + ".";
            }
            Error(msg, /*code*/ 21);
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

// --------------------------------- Verbosity / CopySources --------------------

void CodeParser::setVerbosity(int verbosity) {
    optLogVerbosity = verbosity;
}

void CodeParser::setCopySources(bool copy) {
    optCopySources = copy;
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

} // namespace buchar::parser
