// =============================================
// File: include\bucle\syntax\catalog_to_lexerspec.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_SYNTAX_CATALOG_TO_LEXERSPEC_HPP
#define BUCLE_SYNTAX_CATALOG_TO_LEXERSPEC_HPP

#include <string>
#include <vector>
#include <bucle/compiler/frontend/syntax/terminal_catalog.hpp>
#include <bucle/compiler/frontend/lexer/lexer_config.hpp>

namespace bucle::lex {

struct ValidationIssue {
    enum class Kind { Warning, Error } kind;
    std::string message;
};

// Basic validation independent of enum emission.
// Checks: empty spelling, duplicate explicit IDs.
bool validate_catalog_basic(const bucle::syntax::TerminalCatalog& cat,
                            std::vector<ValidationIssue>& issues);

// Build a LexerSpec from the catalog (deterministic).
// identifiersCaseSensitive: global switch for identifiers; terminals are keywords.
lex::LexerSpec build_lexer_spec_from_catalog(const bucle::syntax::TerminalCatalog& cat,
                                             int idBase = 1000,
                                             bool identifiersCaseSensitive = true);

} // namespace bucle::lex

#endif // BUCLE_SYNTAX_CATALOG_TO_LEXERSPEC_HPP
