// =============================================
// File: src\core\ast\ast_computer.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include <buchar/ast/ast_computer.hpp>
#include <buchar/ast/ast_node_factory.hpp>
#include <buchar/ast/ast_kernel.hpp>
#include <utility>
#include <stdexcept>
#include <sstream>

namespace buchar::ast {

//----------------------------------------------------------------------
// Constructor
ASTComputer::ASTComputer() = default;

// --- logging impl ---
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
void ASTComputer::setLogger(std::ostream* os, LogLevel lvl) noexcept {
    logOs_ = os; logLevel_ = (os ? lvl : LogLevel::Error);
}
void ASTComputer::setLogLevel(LogLevel lvl) noexcept {
    if (logOs_) logLevel_ = lvl; else logLevel_ = LogLevel::Error;
}
const char* ASTComputer::regName(Register r) const noexcept {
    switch (r) { case Register::RA: return "RA"; case Register::RB: return "RB"; case Register::RC: return "RC"; }
    return "?";
}
std::string ASTComputer::pad() const { return std::string(static_cast<size_t>(2 * std::max(0, logIndent_)), ' '); }
void ASTComputer::log(LogLevel lvl, std::string_view msg) const {
    if (!logOs_ || logLevel_ == LogLevel::Error || static_cast<int>(lvl) > static_cast<int>(logLevel_)) return;
    (*logOs_) << pad() << msg << '\n';
}
#endif

std::string ASTComputer::normalizePrefix(std::string p) {
    if (p.empty()) return p;
    while (p.size() >= 2 && p[0] == ':' && p[1] == ':') p.erase(0, 2); // strip leading ::
    if (p.size() < 2 || p[p.size()-1] != ':' || p[p.size()-2] != ':') p.append("::"); // ensure trailing ::
    return p;
}

void ASTComputer::setLanguageKey(std::string langKey) {
    langPrefix_ = normalizePrefix(std::move(langKey));
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
    log(LogLevel::Ops, std::string("LANG = '") + langPrefix_ + "'");
#endif    
}

//----------------------------------------------------------------------
// Map Register enum to the corresponding unique_ptr member
std::unique_ptr<BaseASTNode>& ASTComputer::regRef(Register reg) {
    switch (reg) {
        case Register::RA: return ra_;
        case Register::RB: return rb_;
        case Register::RC: return rc_;
        default: throw std::runtime_error("ASTComputer::regRef> Invalid register");
    }
}

void ASTComputer::bindTokenSupplier(TokenSupplier s) {
    tokenSupplier_ = std::move(s);
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
    log(LogLevel::Verbose, "bindTokenSupplier()");
#endif
}

void ASTComputer::setDefaultCreateTokenMode(TokenSeedMode m) {
    defaultCreateTokMode_ = m;
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
    log(LogLevel::Verbose, "defaultCreateTokMode set");
#endif    
}

void ASTComputer::seedNextCreateWithToken(lex::Token t, bool adopt) {
    pendingSeeds_.push_back(PendingSeed{ std::move(t), adopt });
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
    log(LogLevel::Verbose, adopt ? "seedNextCreateWithToken(adopt)" : "seedNextCreateWithToken(copy)");
#endif    
}

std::unique_ptr<BaseASTNode>
ASTComputer::buildNodeWithToken(const std::string& type, TokenSeedMode mode) {
    if (langPrefix_.empty()) {
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
        log(LogLevel::Error, "CREATE failed: language key not set");
#endif
        throw std::runtime_error(
          "ASTComputer: language key not set. Call setLanguageKey(\"<lang>\") before CREATE.");
    }

    // create "<lang>::<type>" node
    const std::string fullName = langPrefix_ + type;
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
    log(LogLevel::Ops, std::string("CREATE type=") + fullName);
#endif    
    auto node = ASTNodeFactory::create(fullName);
    if (!node) {
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
        log(LogLevel::Error, "CREATE returned nullptr");
#endif        
        return node;
    }

    // existing token seeding (unchanged) ...
    if (!tokenSupplier_ || mode == TokenSeedMode::None) return node;

#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
    log(LogLevel::Verbose, "Token seeding...");
#endif    
    lex::Token t = tokenSupplier_();
    switch (mode) {
        case TokenSeedMode::None: break;
        case TokenSeedMode::CopyFull:   node->setToken(t); break;
        case TokenSeedMode::CopyLocOnly:
            node->setTokenId(t.id);
            node->setTokenKind(t.kind);
            node->setSourceLoc(t.loc);
            break;
        case TokenSeedMode::AdoptFull:
            node->adoptToken(std::move(t)); break;
    }
    return node;
}

//----------------------------------------------------------------------
// CREATE: Build with token seeding policy.
void ASTComputer::create(Register reg, const std::string& nodeType) {
    regRef(reg) = buildNodeWithToken(nodeType, defaultCreateTokMode_);
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
    log(LogLevel::Ops, std::string("-> ") + regName(reg) + " := node");
#endif    
}

// CREATE: Optional build with per-call overriden seeding policy
void ASTComputer::create(Register reg, const std::string& nodeType, TokenSeedMode overrideMode) {
    regRef(reg) = buildNodeWithToken(nodeType, overrideMode);
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
    log(LogLevel::Ops, std::string("-> ") + regName(reg) + " := node (override mode)");
#endif    
}

//----------------------------------------------------------------------
// PUSH
void ASTComputer::push(Register reg) {
    auto& r = regRef(reg);
    if (!r) {
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
        log(LogLevel::Error, std::string("PUSH from empty ") + regName(reg));
#endif       
        throw std::runtime_error("ASTComputer::push> PUSH from empty register");
    }
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
    log(LogLevel::Ops, std::string("PUSH ") + regName(reg));
#endif    
    stack_.push_back(std::move(r));
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
    log(LogLevel::Verbose, "stack size = " + std::to_string(stack_.size()));
#endif
}

//----------------------------------------------------------------------
// POP
void ASTComputer::pop(Register reg) {
    if (stack_.empty()) {
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
        log(LogLevel::Error, "POP from empty stack");
#endif
        throw std::runtime_error("ASTComputer::pop> POP from empty stack");
    }
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
    log(LogLevel::Ops, std::string("POP -> ") + regName(reg));
#endif    
    regRef(reg) = std::move(stack_.back());
    stack_.pop_back();
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
    log(LogLevel::Verbose, "stack size = " + std::to_string(stack_.size()));
#endif    
}

//----------------------------------------------------------------------
// SETFIELD (string-only version)
void ASTComputer::setField(Register reg, const std::string& field, const std::string& rawValue)
{
    auto& node = regRef(reg);
    if (!node) {
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
        log(LogLevel::Error, std::string("SETFIELD on empty ") + regName(reg));
#endif        
        throw std::runtime_error(
            "ASTComputer::setField> no node in register for SETFIELD");
    }
    // Strip matching quotes if present
    std::string value = rawValue;
    if (value.size() >= 2) {
        char first = value.front(), last = value.back();
        if ((first == '"' && last == '"') ||
            (first == '\'' && last == '\'')) 
        {
            value = value.substr(1, value.size() - 2);
        }
    }
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
    log(LogLevel::Ops, std::string("SETFIELD ") + regName(reg) + "." + field + " := \"" + value + "\"");
#endif    
    node->setField(field, value);
}

//----------------------------------------------------------------------
// SETLINK (overload: move child-node from 'src' into 'dest.field')
void ASTComputer::setField(Register dest, const std::string& field, Register src)
{
    auto& dstPtr = regRef(dest);
    auto& srcPtr = regRef(src);

    if (!dstPtr) {
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
        log(LogLevel::Error, "SETFIELD(dest <- src) dest empty");
#endif        
        throw std::runtime_error(
            "ASTComputer::setField(dest->field->src)> no node in dest register");
    }
    if (!srcPtr) {
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
        log(LogLevel::Error, "SETFIELD(dest <- src) src empty");
#endif    
        throw std::runtime_error(
            "ASTComputer::setField(dest->field->src)> no node in src register");
    }
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
    log(LogLevel::Ops, std::string("SETFIELD ") + regName(dest) + "." + field + " ← " + regName(src) + " (ptr)");
#endif

    // 1) grab the raw pointer
    BaseASTNode* childRaw = srcPtr.get();

    // 2) call the pointer‐field overload
    //    this invokes setField<T = BaseASTNode*> exactly,
    //    so your FieldDescriptor for LHS/RHS (which is typed
    //    as BaseASTNode*) will store it properly.
    dstPtr->setField(field, childRaw);

    // 3) now clear the source, transferring ownership
    srcPtr.reset();
}

void ASTComputer::setNode(Register dest, const std::string& field, Register src)
{
    auto& dstPtr = regRef(dest);
    auto& srcPtr = regRef(src);

    if (!dstPtr) {
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
        log(LogLevel::Error, "SETNODE dest empty");
#endif        
        throw std::runtime_error(
            "ASTComputer::setNode> no node in DEST register");
        }        
    if (!srcPtr) {
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
        log(LogLevel::Error, "SETNODE src empty");
#endif        
        throw std::runtime_error(
            "ASTComputer::setNode> no node in SRC register");
        }
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
    log(LogLevel::Ops, std::string("SETNODE ") + regName(dest) + "." + field + " <- move(" + regName(src) + ")");
#endif
    // *** Move the unique_ptr into the parent's field ***
    dstPtr->setField(field, std::move(srcPtr));
    // srcPtr is now null
}

void ASTComputer::pushToken(bool adopt) {
    if (!tokenSupplier_) return;
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
    log(LogLevel::Verbose, adopt ? "pushToken(adopt)" : "pushToken(copy)");
#endif
    lex::Token t = tokenSupplier_();                 // current token (peek) at call site
    seedNextCreateWithToken(std::move(t), adopt);    // reuses your existing stack-based seeding
}

void ASTComputer::popToken(Register r, bool adopt) {
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
    log(LogLevel::Verbose, std::string("popToken -> ") + regName(r) + (adopt ? " (adopt)" : " (copy)"));
#endif
    if (pendingSeeds_.empty()) {
        return;
    }
    auto& slot = regRef(r);           // your existing register accessor
    if (!slot) {                      // nothing to attach to
        pendingSeeds_.pop_back();     // consume anyway (or keep if you prefer)
        return;
    }
    auto s = std::move(pendingSeeds_.back());
    pendingSeeds_.pop_back();

    if (adopt) slot->adoptToken(std::move(s.tok));
    else       slot->setToken(s.tok);
}

//----------------------------------------------------------------------
// Transfer ownership of the node from `reg` out to the caller.
std::unique_ptr<BaseASTNode> ASTComputer::take(Register reg) {
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
    log(LogLevel::Ops, std::string("TAKE ") + regName(reg));
#endif    
    auto& slot = regRef(reg);
    return std::move(slot);   // slot becomes nullptr
}

//----------------------------------------------------------------------
// Inspection
BaseASTNode* ASTComputer::getRegister(Register reg) const {
    switch (reg) {
        case Register::RA: return ra_.get();
        case Register::RB: return rb_.get();
        case Register::RC: return rc_.get();
        default: return nullptr;
    }
}

//----------------------------------------------------------------------
// Clear all registers and the stack.   
void ASTComputer::clear() noexcept {
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
    log(LogLevel::Ops, "CLEAR all");
#endif    
    ra_.reset();
    rb_.reset();
    rc_.reset();
    stack_.clear();                // destroys any unattached nodes on the stack
}

//----------------------------------------------------------------------
// Clear only the given register.
void ASTComputer::clearRegister(Register reg) noexcept {
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
    log(LogLevel::Ops, std::string("CLEAR ") + regName(reg));
#endif    
    regRef(reg).reset();
}

//----------------------------------------------------------------------
// Clear only the stack.
void ASTComputer::clearStack() noexcept {
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
    log(LogLevel::Ops, "CLEAR stack");
#endif    
    stack_.clear();
}

//----------------------------------------------------------------------
// Introspection helpers (handy for assertions / tests)
bool ASTComputer::empty(Register reg) const noexcept {
    switch (reg) {
        case Register::RA: return !ra_;
        case Register::RB: return !rb_;
        case Register::RC: return !rc_;
    }
    return true; // unreachable, but silences warnings on some compilers
}

} // namespace buchar::ast
