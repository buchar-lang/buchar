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

std::string ASTComputer::normalizePrefix(std::string p) {
    if (p.empty()) return p;
    while (p.size() >= 2 && p[0] == ':' && p[1] == ':') p.erase(0, 2); // strip leading ::
    if (p.size() < 2 || p[p.size()-1] != ':' || p[p.size()-2] != ':') p.append("::"); // ensure trailing ::
    return p;
}

void ASTComputer::setLanguageKey(std::string langKey) {
    langPrefix_ = normalizePrefix(std::move(langKey));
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
}

void ASTComputer::setDefaultCreateTokenMode(TokenSeedMode m) {
    defaultCreateTokMode_ = m;
}

void ASTComputer::seedNextCreateWithToken(lex::Token t, bool adopt) {
    pendingSeeds_.push_back(PendingSeed{ std::move(t), adopt });
}

std::unique_ptr<BaseASTNode>
ASTComputer::buildNodeWithToken(const std::string& type, TokenSeedMode mode) {
    if (langPrefix_.empty()) {
        throw std::runtime_error(
          "ASTComputer: language key not set. Call setLanguageKey(\"<lang>\") before CREATE.");
    }

    // create "<lang>::<type>" node
    const std::string fullName = langPrefix_ + type;
    auto node = ASTNodeFactory::create(fullName);
    if (!node) return node;

    // existing token seeding (unchanged) ...
    if (!tokenSupplier_ || mode == TokenSeedMode::None) return node;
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
}

// CREATE: Optional build with per-call overriden seeding policy
void ASTComputer::create(Register reg, const std::string& nodeType, TokenSeedMode overrideMode) {
    regRef(reg) = buildNodeWithToken(nodeType, overrideMode);
}

//----------------------------------------------------------------------
// PUSH
void ASTComputer::push(Register reg) {
    auto& r = regRef(reg);
    if (!r) throw std::runtime_error("ASTComputer::push> PUSH from empty register");
    stack_.push_back(std::move(r));
}

//----------------------------------------------------------------------
// POP
void ASTComputer::pop(Register reg) {
    if (stack_.empty()) throw std::runtime_error("ASTComputer::pop> POP from empty stack");
    regRef(reg) = std::move(stack_.back());
    stack_.pop_back();
}

//----------------------------------------------------------------------
// SETFIELD (string-only version)
void ASTComputer::setField(Register reg, const std::string& field, const std::string& rawValue)
{
    auto& node = regRef(reg);
    if (!node) {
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
    node->setField(field, value);
}

//----------------------------------------------------------------------
// SETLINK (overload: move child-node from 'src' into 'dest.field')
void ASTComputer::setField(Register dest, const std::string& field, Register src)
{
    auto& dstPtr = regRef(dest);
    auto& srcPtr = regRef(src);

    if (!dstPtr)
        throw std::runtime_error(
            "ASTComputer::setField(dest↦field↦src)> no node in dest register");
    if (!srcPtr)
        throw std::runtime_error(
            "ASTComputer::setField(dest↦field↦src)> no node in src register");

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

    if (!dstPtr)
        throw std::runtime_error(
            "ASTComputer::setNode> no node in DEST register");
    if (!srcPtr)
        throw std::runtime_error(
            "ASTComputer::setNode> no node in SRC register");

    // *** Move the unique_ptr into the parent's field ***
    dstPtr->setField(field, std::move(srcPtr));
    // srcPtr is now null
}

void ASTComputer::pushToken(bool adopt) {
    if (!tokenSupplier_) return;
    lex::Token t = tokenSupplier_();                 // current token (peek) at call site
    seedNextCreateWithToken(std::move(t), adopt);    // reuses your existing stack-based seeding
}

void ASTComputer::popToken(Register r, bool adopt) {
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
    ra_.reset();
    rb_.reset();
    rc_.reset();
    stack_.clear();                // destroys any unattached nodes on the stack
}

//----------------------------------------------------------------------
// Clear only the given register.
void ASTComputer::clearRegister(Register reg) noexcept {
    regRef(reg).reset();
}

//----------------------------------------------------------------------
// Clear only the stack.
void ASTComputer::clearStack() noexcept {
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
