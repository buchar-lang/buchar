// =============================================
// File: include\bucle\ast\ast_computer.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_AST_COMPUTER_HPP
#define BUCLE_AST_COMPUTER_HPP

#include "ast_node_factory.hpp"
#include "ast_kernel.hpp"
#include <bucle/compiler/frontend/lexer/lexer_kernel.hpp>
#include <bucle/compiler/frontend/ast/ast_node_factory.hpp> // for TokenSeedMode enum
#include <functional>
#include <optional>
#include <memory>
#include <vector>
#include <string>

// For logging output stream
#include <iosfwd>   // for std::ostream


namespace bucle::ast {

/// Which of the four registers
enum class Register { RA, RB, RC, RD };

/// Holds the four registers and the stack of AST nodes,
/// and exposes the primitive operations.
class ASTComputer {
public:
    enum class LogLevel : uint8_t { Error = 0, Log = 1, Ops = 2, Verbose = 3 };

    ASTComputer();

    // Optional convenience (read-only)
    size_t stackDepth() const noexcept { return stack_.size(); }

    // --- logging API ---
    void setLogger(std::ostream* os, LogLevel lvl = LogLevel::Ops) noexcept;
    void setLogLevel(LogLevel lvl) noexcept;
    void clearLogger() noexcept;

    // Always required: set the language key once before any CREATE.
    // Accepts "buchar" or "bucle::"; stored as "bucle::".
    void setLanguageKey(std::string langKey);
    const std::string& languagePrefix()  const noexcept;

    void setPreserveHandleOnAttach(bool on) noexcept;

    void setSyntaxCheck(bool enable);

    /// CREATE: make a new node of given type into reg, always resolves to (langPrefix_ + nodeType)
    void create(Register reg, const std::string& nodeType);
    void create(Register r, const std::string& type, TokenSeedMode overrideMode);

    // --- token plumbing ---
    using TokenSupplier = std::function<bucle::lex::Token()>; // by value (move-friendly)

    void bindTokenSupplier(TokenSupplier s);         // where to get the “current/last” token
    void setDefaultCreateTokenMode(TokenSeedMode m); // None / CopyFull / CopyLocOnly / AdoptFull

    // One-shot override for the *next* create (priority over supplier+default)
    void seedNextCreateWithToken(bucle::lex::Token t, bool adopt = true);

    /// PUSH: move the node from reg onto the stack (as a non-owning handle)
    void push(Register reg);

    /// POP: pop top of stack back into reg (non-owning handle)
    void pop(Register reg);

    /// SETx: set a field on the node in reg.
    ///   If `value` parses as a double, calls setField(name, double),
    ///   otherwise calls setField(name, std::string).
    void setField(Register reg, const std::string& field, const std::string& value);

    /// SETFIELD(dest <- src): move-attach an arena-owned child into `dest`.
    /// The `src` handle is preserved by default; legacy mode can clear it.
    void setField(Register dest, const std::string& field, Register src);

    /// SETNODE(dest <- src): same as setField for node-typed fields; kept for script clarity.
    void setNode(Register dest, const std::string& field, Register src);

    /// Pull a token from the bound supplier and push it onto the pending seed stack.
    /// If adopt==true, the node will adopt (move) this token on CREATE.
    void pushToken(bool adopt = true);

    // Attach the top pending seed to the node in the given register.
    // If no seed or register empty, it's a no-op.
    void popToken(Register r, bool adopt = true);

    // Record the current lexer token's location as the closing location of
    // the node in the given register. If no supplier or register empty, no-op.
    void endToken(Register r);

    // DUP: duplicate the top of stack. Error if the stack is empty.
    void dup();

    // SWAP: swap the top two elements on the stack. Error if fewer than two elements.
    void swap(); 

    // OVER: duplicate the second element on the stack and push it on top. Error if fewer than two elements.
    void over();

    // LOG: log a custom message at Ops level.
    void logMessage(const std::string& message);

    // Increase log indent by n levels.
    void logIndentUp(int n = 1) noexcept;

    // Decrease log indent by n levels.
    void logIndentDown(int n = 1) noexcept;

    // Log the current stack contents.
    void logStack(LogLevel lvl = LogLevel::Ops) const;

    // Log the contents of a register.
    void logReg(Register r, LogLevel lvl = LogLevel::Ops) const;
    void logRegAll(LogLevel lvl = LogLevel::Ops) const;

    // Set exact log indent level.
    void setLogIndent(int v) noexcept;   // optional convenience

    // Get current log indent level.
    int  getLogIndent() const noexcept;  // optional convenience

    /// Transfer ownership of the node from `reg` out to the caller.
    /// After this call, the register becomes empty (nullptr).
    /// Extracts the unique_ptr from the arena so there is a single owner.
    std::unique_ptr<BaseASTNode> take(Register reg);

    /// For inspection / testing
    BaseASTNode* getRegister(Register reg) const;

    /// Clear everything: RA/RB/RC/RD, the stack and the arena.
    void clear() noexcept;

    /// Clear only the given register (non-owning handle).
    void clearRegister(Register reg) noexcept;

    /// Clear only the stack (non-owning handles).
    void clearStack() noexcept;

    /// Introspection helpers (handy for assertions / tests)
    bool stackEmpty() const noexcept { return stack_.empty(); }
    std::size_t stackSize() const noexcept { return stack_.size(); }
    bool empty(Register reg) const noexcept;

private:
    // ---- Ownership & handles ----
    // Arena owns all nodes for the duration of the computation
    std::vector<std::unique_ptr<BaseASTNode>> arena_;

    // Operand stack carries non-owning handles
    std::vector<BaseASTNode*> stack_;

    // Registers are non-owning handles
    BaseASTNode* ra_ = nullptr;
    BaseASTNode* rb_ = nullptr;
    BaseASTNode* rc_ = nullptr;
    BaseASTNode* rd_ = nullptr;

    // ---- Token plumbing ----
    TokenSupplier   tokenSupplier_{};
    TokenSeedMode   defaultCreateTokMode_ = TokenSeedMode::None;

    struct PendingSeed {
        bucle::lex::Token tok;
        bool adopt = true; // adopt = move; false = copy
    };
    std::vector<PendingSeed> pendingSeeds_; // LIFO stack

    std::string langPrefix_; // normalized "bucle::"; empty means "not set" => error

    static std::string normalizePrefix(std::string p);

    // Build a node (unique_ptr) seeded with a token according to mode
    std::unique_ptr<BaseASTNode> buildNodeWithToken(const std::string& type, TokenSeedMode mode);

    // Helper to look up a register by enum
    BaseASTNode*& regRef(Register reg);

    // If true, SETNODE/SETFIELD do not clear the src register after attaching
    bool preserveHandleOnAttach_ = true; // new: keep src register after SETNODE/SETFIELD owning attach

    // Extract ownership of a node pointer from the arena (returns null if not found)
    std::unique_ptr<BaseASTNode> extractFromArena(BaseASTNode* ptr);

    bool optSyntaxCheck_ = false;

    // ---- Logging ----
    std::ostream* logOs_ = nullptr;
    LogLevel      logLevel_ = LogLevel::Error;
    int           logIndent_ = 0;

    const char* regName(Register r) const noexcept;
    const char* lvlString(LogLevel lvl) const noexcept;
    std::string pad() const; // returns string of spaces of size 2*logIndent_
    void log(LogLevel lvl, std::string_view msg) const;
    struct IndentGuard {
        const ASTComputer* self;
        explicit IndentGuard(const ASTComputer* s) : self(s) { const_cast<ASTComputer*>(self)->logIndent_++; }
        ~IndentGuard() { const_cast<ASTComputer*>(self)->logIndent_--; }
    };

};

} // namespace bucle::ast

#endif // BUCLE_AST_COMPUTER_HPP
