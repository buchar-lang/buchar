// =============================================
// File: src\core\ast\ast_computer.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/frontend/ast/ast_computer.hpp>
#include <bucle/compiler/frontend/ast/ast_node_factory.hpp>
#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/ast_node_print.hpp>
#include <utility>
#include <stdexcept>
#include <sstream>
#include <algorithm>

// For logging output stream
#include <iosfwd>   // for std::ostream

namespace bucle::ast {

//----------------------------------------------------------------------
// Constructor
ASTComputer::ASTComputer() = default;

// --- logging impl ---
void ASTComputer::setLogger(std::ostream* os, LogLevel lvl) noexcept {
    logOs_ = os; logLevel_ = (os ? lvl : LogLevel::Error);
}

void ASTComputer::setLogLevel(LogLevel lvl) noexcept {
    if (logOs_) logLevel_ = lvl; else logLevel_ = LogLevel::Error;
}

const char* ASTComputer::regName(Register r) const noexcept {
    switch (r) {
        case Register::RA: return "RA";
        case Register::RB: return "RB";
        case Register::RC: return "RC";
        case Register::RD: return "RD";
    }
    return "?";
}

const char* ASTComputer::lvlString(LogLevel lvl) const noexcept {
    switch (lvl) {
        case LogLevel::Error:   return "ERROR";
        case LogLevel::Log:     return "LOG  ";
        case LogLevel::Ops:     return "OPS  ";
        case LogLevel::Verbose: return "DEBUG";
    }
    return "?";
}

std::string ASTComputer::pad() const { 
    return std::string(static_cast<size_t>(2 * std::max(0, logIndent_)), ' '); 
}

void ASTComputer::log(LogLevel lvl, std::string_view msg) const {
    if (!logOs_ || logLevel_ == LogLevel::Error || static_cast<int>(lvl) > static_cast<int>(logLevel_)) return;
    (*logOs_)
        << "ASTComputer: \t"
        << lvlString(lvl) << "\t"
        << pad() << msg << '\n';
}

std::string ASTComputer::normalizePrefix(std::string p) {
    if (p.empty()) return p;
    while (p.size() >= 2 && p[0] == ':' && p[1] == ':') p.erase(0, 2); // strip leading ::
    if (p.size() < 2 || p[p.size()-1] != ':' || p[p.size()-2] != ':') p.append("::"); // ensure trailing ::
    return p;
}

void ASTComputer::clearLogger() noexcept 
{ 
    setLogger(nullptr, LogLevel::Error); 
}

void ASTComputer::setLanguageKey(std::string langKey) {
    langPrefix_ = normalizePrefix(std::move(langKey));
    log(LogLevel::Ops, std::string("LANG = '") + langPrefix_ + "'");
}

const std::string& ASTComputer::languagePrefix() const noexcept 
{ 
    return langPrefix_; 
}

void ASTComputer::setSyntaxCheck(bool enable) {
    optSyntaxCheck_ = enable;
    log(LogLevel::Ops, std::string("Syntax check ") + (enable ? "enabled" : "disabled"));
}

void ASTComputer::setPreserveHandleOnAttach(bool on) noexcept 
{ 
    preserveHandleOnAttach_ = on; 
}

//----------------------------------------------------------------------
// Map Register enum to the corresponding handle
BaseASTNode*& ASTComputer::regRef(Register reg) {
    switch (reg) {
        case Register::RA: return ra_;
        case Register::RB: return rb_;
        case Register::RC: return rc_;
        case Register::RD: return rd_;
    }
    throw std::runtime_error("ASTComputer::regRef> Invalid register");
}

void ASTComputer::bindTokenSupplier(TokenSupplier s) {
    tokenSupplier_ = std::move(s);
    log(LogLevel::Verbose, "bindTokenSupplier()");
}

void ASTComputer::setDefaultCreateTokenMode(TokenSeedMode m) {
    defaultCreateTokMode_ = m;
    log(LogLevel::Verbose, "defaultCreateTokMode set");
}

void ASTComputer::seedNextCreateWithToken(lex::Token t, bool adopt) {
    pendingSeeds_.push_back(PendingSeed{ std::move(t), adopt });
    log(LogLevel::Verbose, adopt ? "seedNextCreateWithToken(adopt)" : "seedNextCreateWithToken(copy)");
}

std::unique_ptr<BaseASTNode>
ASTComputer::buildNodeWithToken(const std::string& type, TokenSeedMode mode) {
    if (langPrefix_.empty()) {
        log(LogLevel::Error, "CREATE failed: language key not set");
        throw std::runtime_error(
          "Language key not set. Call setLanguageKey(\"<lang>\") before CREATE.");
    }

    // create "<lang>::<type>" node
    const std::string fullName = langPrefix_ + type;
    auto node = ASTNodeFactory::create(fullName);
    if (!node) {
        log(LogLevel::Error, "CREATE returned nullptr");
        return node;
    }

    // existing token seeding ...
    if (!tokenSupplier_ || mode == TokenSeedMode::None) return node;

    lex::Token t = tokenSupplier_();
    switch (mode) {
        case TokenSeedMode::None: break;
        case TokenSeedMode::CopyFull:   
            node->setToken(t); 
            log(LogLevel::Verbose, "Seeding token (COPYFULL): " + t.lexeme);
            break;
        case TokenSeedMode::CopyLocOnly:
            node->setTokenId(t.id);
            node->setTokenKind(t.kind);
            node->setSourceLoc(t.loc);
            log(LogLevel::Verbose, "Seeding token (COPYLOCONLY): " + t.lexeme);
            break;
        case TokenSeedMode::AdoptFull:
            node->adoptToken(std::move(t)); 
            log(LogLevel::Verbose, "Seeding token (ADOPTFULL): " + node->getToken().lexeme);
            break;
    }
    return node;
}

//----------------------------------------------------------------------
// CREATE: Build with token seeding policy and place raw handle into a register.
void ASTComputer::create(Register reg, const std::string& nodeType) {
    // Skip CREATE Check syntax check mode
    if (optSyntaxCheck_) {return; }
    // Ensure language key, so we don't log a bogus header:
    if (langPrefix_.empty()) {
        log(LogLevel::Error, "CREATE failed: language key not set");
        throw std::runtime_error(
            "ASTComputer: language key not set. Call setLanguageKey(\"<lang>\") before CREATE.");
    }

    const std::string fullName = langPrefix_ + nodeType;

    // 1) Header at base indent (no guard yet)
    log(LogLevel::Ops, std::string("CREATE node=") + fullName);

    // 2) Indent everything that follows
    IndentGuard guard(this);

    // 3) Build + (indented) token seeding logs happen inside this call
    auto ptr = buildNodeWithToken(nodeType, defaultCreateTokMode_);
    
    BaseASTNode* raw = ptr.get();
    arena_.push_back(std::move(ptr));              // arena owns
    regRef(reg) = raw;                             // register holds non-owning handle
    log(LogLevel::Ops, std::string("") + regName(reg) + " := node");
}

// CREATE: Optional build with per-call overridden seeding policy
void ASTComputer::create(Register reg, const std::string& nodeType, TokenSeedMode overrideMode) {
    // Skip CREATE in syntax-check mode
    if (optSyntaxCheck_) {return; }
    // Ensure language key, so we don't log a bogus header:
    if (langPrefix_.empty()) {
        log(LogLevel::Error, "CREATE failed: language key not set");
        throw std::runtime_error(
            "ASTComputer: language key not set. Call setLanguageKey(\"<lang>\") before CREATE.");
    }

    const std::string fullName = langPrefix_ + nodeType;

    // 1) Header at base indent (no guard yet)
    log(LogLevel::Ops, std::string("CREATE node=") + fullName);

    // 2) Indent everything that follows
    IndentGuard guard(this);

    // 3) Build + (indented) token seeding logs happen inside this call
    auto ptr = buildNodeWithToken(nodeType, overrideMode);

    BaseASTNode* raw = ptr.get();
    arena_.push_back(std::move(ptr));
    regRef(reg) = raw;
    log(LogLevel::Ops, std::string("") + regName(reg) + " := node (override mode)");
}

//----------------------------------------------------------------------
// PUSH (handles only)
void ASTComputer::push(Register reg) {
    // Skip PUSH in syntax-check mode
    if (optSyntaxCheck_) {return; }

    auto& r = regRef(reg);
    if (!r) {
        log(LogLevel::Error, std::string("PUSH from empty ") + regName(reg));
        throw std::runtime_error("ASTComputer::push> PUSH from empty register");
    }
    log(LogLevel::Ops, std::string("PUSH <- ") + regName(reg));
    stack_.push_back(r);  // duplicate handle
    r = nullptr;          // registers are move-like: clear after push
    IndentGuard guard(this);
    log(LogLevel::Verbose, "Stack size = " + std::to_string(stack_.size()));
}

//----------------------------------------------------------------------
// POP (handles only)
void ASTComputer::pop(Register reg) {
    // Skip POP in syntax-check mode
    if (optSyntaxCheck_) {return; }

    if (stack_.empty()) {
        log(LogLevel::Error, "POP from empty stack");
        throw std::runtime_error("ASTComputer::pop> POP from empty stack");
    }
    log(LogLevel::Ops, std::string("POP -> ") + regName(reg));
    regRef(reg) = stack_.back();
    stack_.pop_back();
    IndentGuard guard(this);
    log(LogLevel::Verbose, "Stack size = " + std::to_string(stack_.size()));
}

//----------------------------------------------------------------------
// 1) STRING version — this satisfies the linker
void ASTComputer::setField(Register reg,
                           const std::string& field,
                           const std::string& rawValue)
{
    // Skip SETFIELD in syntax-check mode
    if (optSyntaxCheck_) {return; }
    
    BaseASTNode* node = regRef(reg);
    if (!node) throw std::runtime_error("ASTComputer::setField> empty register");

    // dequote (kept from your version)
    std::string value = rawValue;
    if (value.size() >= 2) {
        char a = value.front(), b = value.back();
        if ((a=='"' && b=='"') || (a=='\'' && b=='\'')) value = value.substr(1, value.size()-2);
    }

    if (!node->setField(field, value))
        throw std::runtime_error("ASTComputer::setField> failed to set field");
}

//----------------------------------------------------------------------
// SETFIELD (dest <- src) : move-attach child from arena into parent field (owning)
void ASTComputer::setField(Register dest, const std::string& field, Register src)
{
    // Skip CREATE in syntax-check mode
    if (optSyntaxCheck_) {return; }

    BaseASTNode*& dstHandle = regRef(dest);
    BaseASTNode*& srcHandle = regRef(src);

    if (!dstHandle) {
        log(LogLevel::Error, "SETFIELD(dest <- src) dest empty");
        throw std::runtime_error("ASTComputer::setField(dest<-src)> no node in dest register");
    }
    if (!srcHandle) {
        log(LogLevel::Error, "SETFIELD(dest <- src) src empty");
        throw std::runtime_error("ASTComputer::setField(dest<-src)> no node in src register");
    }

    log(LogLevel::Ops, std::string("SETFIELD ") + regName(dest) + "." + field +
                       " <- move(" + regName(src) + ")");

    // 1) extract unique ownership of the child from the arena
    std::unique_ptr<BaseASTNode> child = extractFromArena(srcHandle);
    if (!child) {
        log(LogLevel::Error, " --- SETFIELD failed: child not found in arena (already moved?)");
        throw std::runtime_error("ASTComputer::setField(dest<-src)> child not found in arena");
    }

    // 2) move-attach into parent's (owning) field
    if (!dstHandle->setField(field, std::move(child))) {
        log(LogLevel::Error, " --- SETFIELD failed: parent rejected child");
        throw std::runtime_error("ASTComputer::setField(dest<-src)> failed to set node field");
    }

    // 3) clear source register handle (it’s now owned by the parent)
    if (!preserveHandleOnAttach_) srcHandle = nullptr;  // <-- keep handle by default
}

// 2) NODE version — own child by extracting from arena and moving into parent
void ASTComputer::setNode(Register dest, const std::string& field, Register src)
{
    // Skip CREATE in syntax-check mode
    if (optSyntaxCheck_) {return; }

    log(LogLevel::Ops,
        std::string("SETNODE ") + regName(dest) + "." + field +
        " <- move(" + regName(src) + ") [preserve=" + (preserveHandleOnAttach_ ? "yes" : "no") + "]");
    BaseASTNode*& dstHandle = regRef(dest);
    BaseASTNode*& srcHandle = regRef(src);
    if (!dstHandle) throw std::runtime_error("ASTComputer::setNode> dest empty");
    if (!srcHandle) throw std::runtime_error("ASTComputer::setNode> src empty");

    // take ownership from arena
    std::unique_ptr<BaseASTNode> child = extractFromArena(srcHandle);
    if (!child) throw std::runtime_error("ASTComputer::setNode> child not in arena");

    // move-attach into parent's owning field (your BaseASTNode::setField(unique_ptr<...>) overload)
    if (!dstHandle->setField(field, std::move(child)))
        throw std::runtime_error("ASTComputer::setNode> parent rejected child");

    if (!preserveHandleOnAttach_) srcHandle = nullptr;  // <-- keep handle by default
}


void ASTComputer::pushToken(bool adopt) {
    // Skip PUSHTOKEN in syntax-check mode
    if (optSyntaxCheck_) {return; }

    if (!tokenSupplier_) return;
    log(LogLevel::Verbose, adopt ? "pushToken(adopt)" : "pushToken(copy)");
    lex::Token t = tokenSupplier_();                 // current token (peek) at call site
    seedNextCreateWithToken(std::move(t), adopt);    // reuses your existing stack-based seeding
}

void ASTComputer::popToken(Register r, bool adopt) {
    // Skip PUSHTOKEN in syntax-check mode
    if (optSyntaxCheck_) {return; }

    log(LogLevel::Verbose, std::string("popToken -> ") + regName(r) + (adopt ? " (adopt)" : " (copy)"));
    if (pendingSeeds_.empty()) {
        return;
    }
    BaseASTNode* slot = regRef(r);
    if (!slot) {
        pendingSeeds_.pop_back();     // consume anyway (or keep if you prefer)
        return;
    }
    auto s = std::move(pendingSeeds_.back());
    pendingSeeds_.pop_back();

    if (adopt) slot->adoptToken(std::move(s.tok));
    else       slot->setToken(s.tok);
}

void ASTComputer::endToken(Register r) {
    // Skip ENDTOKEN in syntax-check mode
    if (optSyntaxCheck_) {return; }

    if (!tokenSupplier_) return;
    log(LogLevel::Verbose, std::string("endToken -> ") + regName(r));
    BaseASTNode* slot = regRef(r);
    if (!slot) return;
    slot->setEndLoc(tokenSupplier_().loc);
}

//----------------------------------------------------------------------
// DUP: duplicate top of stack
void ASTComputer::dup() {
    // Skip CREATE in syntax-check mode
    if (optSyntaxCheck_) {return; }

    if (stack_.empty()) {
    log(LogLevel::Ops, std::string("DUP on empty stack"));
        throw std::runtime_error("DUP on empty stack");
    }
    log(LogLevel::Ops, std::string("DUP"));
    stack_.push_back(stack_.back()); // duplicate non-owning handle
    IndentGuard guard(this);
    log(LogLevel::Verbose, "Stack size = " + std::to_string(stack_.size()));
}

//----------------------------------------------------------------------
// SWAP: swap top two elements on stack
void ASTComputer::swap() {
    // Skip SWAP in syntax-check mode
    if (optSyntaxCheck_) {return; }

    if (stack_.size() < 2) {
        log(LogLevel::Ops, std::string("SWAP on shallow stack"));
        throw std::runtime_error("SWAP on shallow stack");
    }
    log(LogLevel::Ops, std::string("SWAP"));
    std::swap(stack_[stack_.size()-1], stack_[stack_.size()-2]);
}

//----------------------------------------------------------------------
// OVER: duplicate second element on stack and push on top
void ASTComputer::over() {
    // Skip OVER in syntax-check mode
    if (optSyntaxCheck_) {return; }

    if (stack_.size() < 2) {
        log(LogLevel::Ops, std::string("OVER on shallow stack"));
        throw std::runtime_error("OVER on shallow stack");
    }
    log(LogLevel::Ops, std::string("OVER"));
    stack_.push_back(stack_[stack_.size()-2]); // duplicate second element
    IndentGuard guard(this);
    log(LogLevel::Verbose, "Stack size = " + std::to_string(stack_.size()));
}

//----------------------------------------------------------------------
// LOG: log a custom message at Ops level
void ASTComputer::logMessage(const std::string& message) {
    log(LogLevel::Ops, std::string("LOG ") + message); 
}

// ----------------------------------------------------------------------
// Increase log indent by n levels.
void ASTComputer::logIndentUp(int n) noexcept {
    if (n <= 0) return;
    log(LogLevel::Log, std::string("LOGINDENT ("));
    logIndent_ += n;
    if (logIndent_ < 0) logIndent_ = 0; // paranoia (int)
}

// ----------------------------------------------------------------------
// Decrease log indent by n levels.
void ASTComputer::logIndentDown(int n) noexcept {
    if (n <= 0) return;
    logIndent_ -= n;
    if (logIndent_ < 0) {
        logIndent_ = 0;
        log(LogLevel::Log, "LOGINDENT DOWN at 0 (clamped)");
    } else {
        log(LogLevel::Log, std::string(") LOGINDENT DOWN"));
    }
}

// ----------------------------------------------------------------------
// Set exact log indent level.
void ASTComputer::setLogIndent(int v) noexcept {
    log(LogLevel::Log, std::string("LOGINDENT SET -> ") + std::to_string(std::max(0, v)));
    logIndent_ = std::max(0, v);
}

// ----------------------------------------------------------------------
// Log the current stack contents.
void ASTComputer::logStack(LogLevel lvl) const {
    // Skip LOGSTACK in syntax-check mode
    if (optSyntaxCheck_) {return; }
    
    log(lvl, "LOGSTACK (top -> bottom)");
    IndentGuard guard(this);

    if (stack_.empty()) {
        log(lvl, "(empty)");
        return;
    }

    int idx = 0;
    for (auto it = stack_.rbegin(); it != stack_.rend(); ++it, ++idx) {
        BaseASTNode* n = *it;
        if (!n) {
            log(lvl, "[" + std::to_string(idx) + "] <null>");
            continue;
        }

        ASTPrintOptions opt;
        opt.printChild = false; // only the root line
        opt.print = [this, lvl, idx](std::string_view line) {
            this->log(lvl, "[" + std::to_string(idx) + "] " + std::string(line));
        };
        printAST(*n, opt);
    }
}

// ----------------------------------------------------------------------
// Log the contents of a register.
void ASTComputer::logReg(Register r, LogLevel lvl) const {
    // Skip LOGREG in syntax-check mode
    if (optSyntaxCheck_) {return; }

    BaseASTNode* p = const_cast<ASTComputer*>(this)->regRef(r); // non-owning
    if (!p) {
        log(lvl, std::string("LOGREG ") + std::string(regName(r)) + ": <null>");
        return;
    }
    ASTPrintOptions opt;
    opt.printChild = false; // root-only line
    opt.print = [this, lvl, r](std::string_view line) {
        this->log(lvl, std::string("LOGREG ") + std::string(regName(r)) + ": " + std::string(line));
    };
    printAST(*p, opt);
}

// ----------------------------------------------------------------------
// Log the contents of all registers.
void ASTComputer::logRegAll(LogLevel lvl) const {
    // Skip LOGREGALL in syntax-check mode
    if (optSyntaxCheck_) {return; }
    log(lvl, "LOGREGALL");
    IndentGuard guard(this);
    logReg(Register::RA, lvl);
    logReg(Register::RB, lvl);
    logReg(Register::RC, lvl);
    logReg(Register::RD, lvl);
}

// ----------------------------------------------------------------------
// Get current log indent level.
int ASTComputer::getLogIndent() const noexcept { 
    return std::max(0, logIndent_); 
}

//----------------------------------------------------------------------
// Extract ownership of a node from the arena by raw pointer
std::unique_ptr<BaseASTNode> ASTComputer::extractFromArena(BaseASTNode* ptr) {
    if (!ptr) return nullptr;
    auto it = std::find_if(arena_.begin(), arena_.end(),
                           [ptr](const std::unique_ptr<BaseASTNode>& p){ return p.get() == ptr; });
    if (it == arena_.end()) {
        log(LogLevel::Error, "extractFromArena: pointer not in arena (already moved?)");
        return nullptr;
    }
    auto out = std::move(*it);
    arena_.erase(it);
    return out;
}

//----------------------------------------------------------------------
// Transfer ownership of the node from `reg` out to the caller.
std::unique_ptr<BaseASTNode> ASTComputer::take(Register reg) {
    if (optSyntaxCheck_) {return nullptr; }
    log(LogLevel::Ops, std::string("TAKE ") + regName(reg));
    BaseASTNode*& slot = regRef(reg);
    auto out = extractFromArena(slot);
    slot = nullptr;
    return out;   // may be null if not found in arena
}

//----------------------------------------------------------------------
// Inspection
BaseASTNode* ASTComputer::getRegister(Register reg) const {
    switch (reg) {
        case Register::RA: return ra_;
        case Register::RB: return rb_;
        case Register::RC: return rc_;
        case Register::RD: return rd_;
    }
    return nullptr;
}

//----------------------------------------------------------------------
// Clear all registers, stack, and arena.
void ASTComputer::clear() noexcept {
    log(LogLevel::Ops, "CLEAR all");
    ra_ = rb_ = rc_ = rd_ = nullptr;
    stack_.clear();      // non-owning handles
    arena_.clear();      // destroys all nodes
}

//----------------------------------------------------------------------
// Clear only the given register.
void ASTComputer::clearRegister(Register reg) noexcept {
    log(LogLevel::Ops, std::string("CLEAR ") + regName(reg));
    regRef(reg) = nullptr;
}

//----------------------------------------------------------------------
// Clear only the stack.
void ASTComputer::clearStack() noexcept {
    log(LogLevel::Ops, "CLEAR stack");
    stack_.clear();
}

//----------------------------------------------------------------------
// Introspection helpers (handy for assertions / tests)
bool ASTComputer::empty(Register reg) const noexcept {
    switch (reg) {
        case Register::RA: return ra_ == nullptr;
        case Register::RB: return rb_ == nullptr;
        case Register::RC: return rc_ == nullptr;
        case Register::RD: return rd_ == nullptr;
    }
    return true; // unreachable in practice
}

} // namespace bucle::ast
