// =============================================
// File: include\bucle\syntax\terminal_catalog.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_SYNTAX_TERMINAL_CATALOG_HPP
#define BUCLE_SYNTAX_TERMINAL_CATALOG_HPP

#include <string>
#include <string_view>
#include <vector>
#include <unordered_map>

#include <bucle/compiler/frontend/lexer/lexer_kernel.hpp>  // bucle::lex::TokenId
#include <bucle/compiler/frontend/lexer/lexer_config.hpp>  // bucle::lex::LexerSpec, TerminalDef

namespace bucle::syntax {

// Choose a range safely away from your TK_* sentinels.
inline constexpr bucle::lex::TokenId FIRST_DYNAMIC_TOKEN_ID = 2000;

// One canonical record per unique spelling (first-seen wins).
struct TerminalRecord {
    std::string              spelling;       // e.g., "begin", "+", ":="
    std::string              canonicalName;  // token name for codegen/diagnostics (prefix_ + base)
    bucle::lex::TokenId     id{0};          // assigned once at note(...)
    std::vector<std::string> occur_contexts; // where seen (rule names, etc.)
};

// Order-preserving catalog for terminals seen during grammar parsing.
class TerminalCatalog {
public:
    // Construct with a token-name prefix (e.g., "TK_", "TOK_", "tok_"; default "tok_"),
    // and a starting TokenId for dynamically assigned terminals.
    explicit TerminalCatalog(std::string tokenNamePrefix = "tok_",
                             bucle::lex::TokenId startId = FIRST_DYNAMIC_TOKEN_ID);

    // Change / inspect the token-name prefix (affects tokenName() / canonicalName).
    void setTokenNamePrefix(std::string p) noexcept { prefix_ = std::move(p); }
    const std::string& tokenNamePrefix() const noexcept { return prefix_; }

    // Register or retrieve a terminal by spelling.
    // Returns {assigned_id, first_seen}. If spelling already exists, returns existing id and first_seen=false.
    // If forcedId >= 0 on a *new* spelling, that id is used; on an existing spelling, forcedId is ignored.
    std::pair<bucle::lex::TokenId, bool>
    note(const std::string& spelling,
         const std::string& occur_ctx = {},
         int forcedId = -1);

    // Lookups
    const TerminalRecord* findBySpelling(std::string_view s) const;
    const TerminalRecord* findById(bucle::lex::TokenId id) const;

    // Canonical token name for diagnostics/codegen, e.g., "TOK_PLUS", "TOK_COLON_EQ".
    std::string tokenName(bucle::lex::TokenId id) const;

    // Export fixed terminals into a LexerSpec so LexerEngine will emit the *same* ids.
    // When clearExisting==true, spec.terminals is cleared first.
    void exportTo(bucle::lex::LexerSpec& spec, bool clearExisting = false) const;

    // Introspection
    const std::vector<TerminalRecord>& list() const { return ordered_; }
    bool   empty() const noexcept { return ordered_.empty(); }
    size_t size()  const noexcept { return ordered_.size(); }

private:
    // Produces the *base* canonical name from spelling (UPPER words joined by '_', no prefix).
    static std::string canonicalBaseFromSpelling(const std::string& spelling);

    // Heuristic: is a spelling “keyword-like”? (alpha/_ followed by alnum/_ only)
    static bool isKeywordLike(std::string_view spelling);

    std::string prefix_; // tokenName() = prefix_ + canonicalBaseFromSpelling(spelling)

    // Indices
    std::unordered_map<std::string, size_t>          bySpelling_; // spelling → ordered_ idx
    std::unordered_map<bucle::lex::TokenId, size_t> byId_;       // id       → ordered_ idx

    // Ordered first-seen storage
    std::vector<TerminalRecord> ordered_;

    // Next id to assign for new terminals
    bucle::lex::TokenId nextId_;
};

} // namespace bucle::syntax

#endif // BUCLE_SYNTAX_TERMINAL_CATALOG_HPP
