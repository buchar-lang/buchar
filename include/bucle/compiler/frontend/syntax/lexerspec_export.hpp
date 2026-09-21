// =============================================
// File: include\bucle\syntax\lexerspec_export.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_SYNTAX_LEXSPEC_EXPORT_HPP
#define BUCLE_SYNTAX_LEXSPEC_EXPORT_HPP

#include <string>
#include <bucle/compiler/frontend/syntax/terminal_catalog.hpp>

namespace bucle::syntax {

// Export a TerminalCatalog as an INI file via DTO round-trip.
// Returns false on failure and writes diagnostics to `err` if provided.
bool exportLexerSpecIni(const TerminalCatalog& cat,
                        const std::string& out_ini_path,
                        int idBase = 1000,
                        bool identifiersCaseSensitive = true,
                        std::string* err = nullptr);

} // namespace bucle::syntax

#endif // BUCLE_SYNTAX_LEXSPEC_EXPORT_HPP
