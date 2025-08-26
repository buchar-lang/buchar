// =============================================
// File: include\buchar\syntax\catalog_to_lexerspec.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_SYNTAX_CATALOG_TO_LEXERSPEC_HPP
#define BUCHAR_SYNTAX_CATALOG_TO_LEXERSPEC_HPP

#include <string>
#include <vector>
#include "buchar/syntax/terminal_catalog.hpp"
#include "buchar/lexer/lexer_config.hpp"

namespace buchar::lex {

struct ValidationIssue {
    enum class Kind { Warning, Error } kind;
    std::string message;
};

// Basic validation independent of enum emission.
// Checks: empty spelling, duplicate explicit IDs.
bool validate_catalog_basic(const buchar::syntax::TerminalCatalog& cat,
                            std::vector<ValidationIssue>& issues);

// Build a LexerSpec from the catalog (deterministic).
// identifiersCaseSensitive: global switch for identifiers; terminals are keywords.
lex::LexerSpec build_lexer_spec_from_catalog(const buchar::syntax::TerminalCatalog& cat,
                                             int idBase = 1000,
                                             bool identifiersCaseSensitive = true);

} // namespace buchar::lex

#endif // BUCHAR_SYNTAX_CATALOG_TO_LEXERSPEC_HPP
