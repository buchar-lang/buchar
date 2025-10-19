#include <buchar/ast/ast_computer.hpp>
#include <buchar/ast/ast_node_factory.hpp>
#include <buchar/ast/ast_kernel.hpp>
#include <utility>
#include <stdexcept>
#include <sstream>
#include <algorithm>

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

void ASTComputer::clearLogger() noexcept 
{ 
    setLogger(nullptr, LogLevel::Error); 
}

void ASTComputer::setLanguageKey(std::string langKey) {
    langPrefix_ = normalizePrefix(std::move(langKey));
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
    log(LogLevel::Ops, std::string("LANG = '") + langPrefix_ + "'");
#endif
}

const std::string& ASTComputer::languagePrefix() const noexcept 
{ 
    return langPrefix_; 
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

    // existing token seeding ...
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
// CREATE: Build with token seeding policy and place raw handle into a register.
void ASTComputer::create(Register reg, const std::string& nodeType) {
    auto ptr = buildNodeWithToken(nodeType, defaultCreateTokMode_);
    BaseASTNode* raw = ptr.get();
    arena_.push_back(std::move(ptr));              // arena owns
    regRef(reg) = raw;                             // register holds non-owning handle
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
    log(LogLevel::Ops, std::string("-> ") + regName(reg) + " := node");
#endif
}

// CREATE: Optional build with per-call overridden seeding policy
void ASTComputer::create(Register reg, const std::string& nodeType, TokenSeedMode overrideMode) {
    auto ptr = buildNodeWithToken(nodeType, overrideMode);
    BaseASTNode* raw = ptr.get();
    arena_.push_back(std::move(ptr));
    regRef(reg) = raw;
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
    log(LogLevel::Ops, std::string("-> ") + regName(reg) + " := node (override mode)");
#endif
}

//----------------------------------------------------------------------
// PUSH (handles only)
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
    stack_.push_back(r);  // duplicate handle
    r = nullptr;          // registers are move-like: clear after push
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
    log(LogLevel::Verbose, "stack size = " + std::to_string(stack_.size()));
#endif
}

//----------------------------------------------------------------------
// POP (handles only)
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
    regRef(reg) = stack_.back();
    stack_.pop_back();
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
    log(LogLevel::Verbose, "stack size = " + std::to_string(stack_.size()));
#endif
}

// 1) STRING version — this satisfies the linker
void ASTComputer::setField(Register reg,
                           const std::string& field,
                           const std::string& rawValue)
{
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
    BaseASTNode*& dstHandle = regRef(dest);
    BaseASTNode*& srcHandle = regRef(src);

    if (!dstHandle) {
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
        log(LogLevel::Error, "SETFIELD(dest <- src) dest empty");
#endif
        throw std::runtime_error("ASTComputer::setField(dest<-src)> no node in dest register");
    }
    if (!srcHandle) {
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
        log(LogLevel::Error, "SETFIELD(dest <- src) src empty");
#endif
        throw std::runtime_error("ASTComputer::setField(dest<-src)> no node in src register");
    }

#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
    log(LogLevel::Ops, std::string("SETFIELD ") + regName(dest) + "." + field +
                       " <- move(" + regName(src) + ")");
#endif

    // 1) extract unique ownership of the child from the arena
    std::unique_ptr<BaseASTNode> child = extractFromArena(srcHandle);
    if (!child) {
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
        log(LogLevel::Error, " --- SETFIELD failed: child not found in arena (already moved?)");
#endif
        throw std::runtime_error("ASTComputer::setField(dest<-src)> child not found in arena");
    }

    // 2) move-attach into parent's (owning) field
    if (!dstHandle->setField(field, std::move(child))) {
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
        log(LogLevel::Error, " --- SETFIELD failed: parent rejected child");
#endif
        throw std::runtime_error("ASTComputer::setField(dest<-src)> failed to set node field");
    }

    // 3) clear source register handle (it’s now owned by the parent)
    if (!preserveHandleOnAttach_) srcHandle = nullptr;  // <-- keep handle by default
}

// 2) NODE version — own child by extracting from arena and moving into parent
void ASTComputer::setNode(Register dest, const std::string& field, Register src)
{
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
    log(LogLevel::Ops,
        std::string("SETNODE ") + regName(dest) + "." + field +
        " <- move(" + regName(src) + ") [preserve=" + (preserveHandleOnAttach_ ? "yes" : "no") + "]");
#endif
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

//----------------------------------------------------------------------
// DUP: duplicate top of stack
void ASTComputer::dup() {
    if (stack_.empty()) {
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
    log(LogLevel::Ops, std::string("DUP on empty stack"));
#endif
        throw std::runtime_error("DUP on empty stack");
    }
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
    log(LogLevel::Ops, std::string("DUP"));
#endif
    stack_.push_back(stack_.back()); // duplicate non-owning handle
}

//----------------------------------------------------------------------
// SWAP: swap top two elements on stack
void ASTComputer::swap() {
    if (stack_.size() < 2) {
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
        log(LogLevel::Ops, std::string("SWAP on shallow stack"));
#endif
        throw std::runtime_error("SWAP on shallow stack");
    }
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
    log(LogLevel::Ops, std::string("SWAP"));
#endif
    std::swap(stack_[stack_.size()-1], stack_[stack_.size()-2]);
}

//----------------------------------------------------------------------
// OVER: duplicate second element on stack and push on top
void ASTComputer::over() {
    if (stack_.size() < 2) {
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
        log(LogLevel::Ops, std::string("OVER on shallow stack"));
#endif
        throw std::runtime_error("OVER on shallow stack");
    }
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
    log(LogLevel::Ops, std::string("OVER"));
#endif
    stack_.push_back(stack_[stack_.size()-2]); // duplicate second element
}

//----------------------------------------------------------------------
// LOG: log a custom message at Ops level
void ASTComputer::logMessage(const std::string& message) {
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
    log(LogLevel::Ops, std::string("LOG: ") + message); 
#endif
}

//----------------------------------------------------------------------
// Extract ownership of a node from the arena by raw pointer
std::unique_ptr<BaseASTNode> ASTComputer::extractFromArena(BaseASTNode* ptr) {
    if (!ptr) return nullptr;
    auto it = std::find_if(arena_.begin(), arena_.end(),
                           [ptr](const std::unique_ptr<BaseASTNode>& p){ return p.get() == ptr; });
    if (it == arena_.end()) {
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
        log(LogLevel::Error, "extractFromArena: pointer not in arena (already moved?)");
#endif
        return nullptr;
    }
    auto out = std::move(*it);
    arena_.erase(it);
    return out;
}

//----------------------------------------------------------------------
// Transfer ownership of the node from `reg` out to the caller.
std::unique_ptr<BaseASTNode> ASTComputer::take(Register reg) {
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
    log(LogLevel::Ops, std::string("TAKE ") + regName(reg));
#endif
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
        default: return nullptr;
    }
}

//----------------------------------------------------------------------
// Clear all registers, stack, and arena.
void ASTComputer::clear() noexcept {
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
    log(LogLevel::Ops, "CLEAR all");
#endif
    ra_ = rb_ = rc_ = nullptr;
    stack_.clear();      // non-owning handles
    arena_.clear();      // destroys all nodes
}

//----------------------------------------------------------------------
// Clear only the given register.
void ASTComputer::clearRegister(Register reg) noexcept {
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
    log(LogLevel::Ops, std::string("CLEAR ") + regName(reg));
#endif
    regRef(reg) = nullptr;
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
        case Register::RA: return ra_ == nullptr;
        case Register::RB: return rb_ == nullptr;
        case Register::RC: return rc_ == nullptr;
    }
    return true; // unreachable in practice
}

} // namespace buchar::ast
