// =============================================
// File: include\buchar\ast\ast_computer.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_AST_COMPUTER_HPP
#define BUCHAR_AST_COMPUTER_HPP

#include "ast_node_factory.hpp"
#include "ast_kernel.hpp"
#include "buchar/lexer/lexer_kernel.hpp"
#include "buchar/ast/ast_node_factory.hpp" // for TokenSeedMode enum
#include <functional>
#include <optional>
#include <memory>
#include <vector>
#include <string>

namespace buchar::ast {

/// Which of the three registers
enum class Register { RA, RB, RC };

/// Holds the 3 registers and the stack of AST nodes,
/// and exposes the primitive operations.
class ASTComputer {
public:
    enum class LogLevel : uint8_t { Error = 0, Ops = 1, Verbose = 2 };

    ASTComputer();

    // --- logging API ---
    void setLogger(std::ostream* os, LogLevel lvl = LogLevel::Ops) noexcept;
    void setLogLevel(LogLevel lvl) noexcept;
    void clearLogger() noexcept { setLogger(nullptr, LogLevel::Error); }

    // Always required: set the language key once before any CREATE.
    // Accepts "buchar" or "buchar::"; stored as "buchar::".
    void setLanguageKey(std::string langKey);
    const std::string& languagePrefix() const noexcept { return langPrefix_; }

    /// CREATE: make a new node of given type into reg, always resolves to (langPrefix_ + nodeType)
    void create(Register reg, const std::string& nodeType);
    void create(Register r, const std::string& type, TokenSeedMode overrideMode);

    // --- token plumbing ---
    using TokenSupplier = std::function<buchar::lex::Token()>; // by value (move-friendly)

    void bindTokenSupplier(TokenSupplier s);         // where to get the “current/last” token
    void setDefaultCreateTokenMode(TokenSeedMode m); // None / CopyFull / CopyLocOnly / AdoptFull

    // One-shot override for the *next* create (priority over supplier+default)
    void seedNextCreateWithToken(buchar::lex::Token t, bool adopt = true);

    /// PUSH: move the node from reg onto the stack
    void push(Register reg);

    /// POP: pop top of stack back into reg
    void pop(Register reg);

    /// SETx: set a field on the node in reg.
    ///   If `value` parses as a double, calls setField(name, double),
    ///   otherwise calls setField(name, std::string).
    void setField(Register reg, const std::string& field, const std::string& value);

    /// SETLINKx: set a field on the node in reg from another register.
    void setField(Register dest, const std::string& field, Register src);

    /// Move the node from `src` into the field `field` of the node in `dest`.
    /// After this, `src` is empty and the parent owns the child.
    void setNode(Register dest, const std::string& field, Register src);    

    /// Pull a token from the bound supplier and push it onto the pending seed stack.
    /// If adopt==true, the node will adopt (move) this token on CREATE.
    void pushToken(bool adopt = true);

    // Attach the top pending seed to the node in the given register.
    // If no seed or register empty, it's a no-op.
    void popToken(Register r, bool adopt = true);

    /// Transfer ownership of the node from `reg` out to the caller.
    /// After this call, the register becomes empty (nullptr).
    std::unique_ptr<BaseASTNode> take(Register reg); 

    /// For inspection / testing
    BaseASTNode* getRegister(Register reg) const;

    /// Clear everything: RA/RB/RC and the stack.
    void clear() noexcept;

    /// Clear only the given register.
    void clearRegister(Register reg) noexcept;

    /// Clear only the stack.
    void clearStack() noexcept;

    /// Introspection helpers (handy for assertions / tests)
    bool stackEmpty() const noexcept { return stack_.empty(); }

    std::size_t stackSize() const noexcept { return stack_.size(); }

    bool empty(Register reg) const noexcept;
private:
    std::vector<std::unique_ptr<BaseASTNode>> stack_;
    std::unique_ptr<BaseASTNode> ra_, rb_, rc_;

    TokenSupplier   tokenSupplier_{};
    TokenSeedMode   defaultCreateTokMode_ = TokenSeedMode::None;

    struct PendingSeed {
        buchar::lex::Token tok;
        bool adopt = true; // adopt = move; false = copy
    };
    std::vector<PendingSeed> pendingSeeds_; // LIFO stack

    std::string langPrefix_; // normalized "buchar::"; empty means "not set" => error

    static std::string normalizePrefix(std::string p);
    std::unique_ptr<BaseASTNode> buildNodeWithToken(const std::string& type, TokenSeedMode mode);

    /// Helper to map Register → member
    std::unique_ptr<BaseASTNode>& regRef(Register reg);
    
#if !defined(BUCHAR_ASTCOMPUTER_LOGGING_OFF)
    std::ostream* logOs_ = nullptr;
    LogLevel      logLevel_ = LogLevel::Error;
    int           logIndent_ = 0;

    const char* regName(Register r) const noexcept;
    std::string pad() const; // returns string of spaces of size 2*logIndent_
    void log(LogLevel lvl, std::string_view msg) const;
    struct IndentGuard {
        const ASTComputer* self;
        explicit IndentGuard(const ASTComputer* s) : self(s) { const_cast<ASTComputer*>(self)->logIndent_++; }
        ~IndentGuard() { const_cast<ASTComputer*>(self)->logIndent_--; }
    };
#endif    
};

} // namespace buchar::ast

#endif // BUCHAR_AST_COMPUTER_HPP