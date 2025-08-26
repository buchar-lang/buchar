// =============================================
// File: include\buchar\syntax\lexerspec_export.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_SYNTAX_LEXSPEC_EXPORT_HPP
#define BUCHAR_SYNTAX_LEXSPEC_EXPORT_HPP

#include <string>
#include <buchar/syntax/terminal_catalog.hpp>

namespace buchar::syntax {

// Export a TerminalCatalog as an INI file via DTO round-trip.
// Returns false on failure and writes diagnostics to `err` if provided.
bool exportLexerSpecIni(const TerminalCatalog& cat,
                        const std::string& out_ini_path,
                        int idBase = 1000,
                        bool identifiersCaseSensitive = true,
                        std::string* err = nullptr);

} // namespace buchar::syntax

#endif // BUCHAR_SYNTAX_LEXSPEC_EXPORT_HPP
