// =============================================
// File: include\buchar\ast\ast_assembler_engine.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_AST_ASSEMBLER_ENGINE_HPP
#define BUCHAR_AST_ASSEMBLER_ENGINE_HPP

#include <string>
#include <functional>
#include <optional>
#include "ast_computer.hpp"


namespace buchar::ast {

/// Parses a semicolon-delimited script of CREATE/PUSH/POP/SETx
/// and dispatches each onto an injected ASTComputer.
///
/// NOTE: Placeholders in SETA/SETB/SETC:
///   - Unquoted single tokens `#` and `$` are treated as placeholders.
///   - They resolve through user-provided resolvers (callbacks). If a resolver
///     is not bound or returns std::nullopt, optional static values (set via
///     setPlaceholderHash / setPlaceholderDollar) are used.
///   - If still unresolved, run() throws.
///   - Quoted "#"/"$" are treated as literal strings and NOT resolved.
class ASTAssemblerEngine {
public:
    explicit ASTAssemblerEngine(ASTComputer& computer);

    /// Run a full script: statements separated by ';'
    void run(const std::string& script);

    // -------------------------
    // Placeholder configuration
    // -------------------------

    using Resolver = std::function<std::optional<std::string>()>;

    /// Bind a resolver for the `#` placeholder.
    void bindHashResolver(Resolver r);

    /// Bind a resolver for the `$` placeholder.
    void bindDollarResolver(Resolver r);

    /// Clear both resolvers.
    void clearResolvers();

    /// Set optional static values used if resolvers are missing or return nullopt.
    /// Pass std::nullopt to clear.
    void setPlaceholderHash(std::optional<std::string> v = std::nullopt);
    void setPlaceholderDollar(std::optional<std::string> v = std::nullopt);

private:
    ASTComputer& comp_;

    // Placeholder sources (kept minimal; no other behavior changed)
    Resolver hashResolver_{};
    Resolver dollarResolver_{};
    std::optional<std::string> hashStatic_{};
    std::optional<std::string> dollarStatic_{};

    /// Execute a single instruction, e.g. "CREATE RA, NumberASTNode"
    void executeInstruction(const std::string& instr);

    /// Helper to trim whitespace from both ends of a string
    static void trim(std::string& s);

    /// Resolve SET value:
    /// - If quoted → strip quotes, return literal (no placeholder resolution).
    /// - If unquoted '#' or '$' → resolve via resolver or static value; throw if unset.
    /// - Otherwise return token as-is.
    std::string resolveSetValue(const std::string& rawValue) const;

    /// helpers used by resolveSetValue (declared here, defined in .cpp)
    static bool isQuoted(const std::string& s);
    static std::string stripQuotes(const std::string& s);
};

} // namespace buchar::ast

#endif // BUCHAR_AST_ASSEMBLER_ENGINE_HPP
