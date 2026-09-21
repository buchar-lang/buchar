// =============================================
// File: src\core\syntax\lexerspec_export.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/frontend/syntax/lexerspec_export.hpp>
#include <bucle/compiler/frontend/syntax/catalog_to_lexerspec.hpp>
#include <bucle/compiler/frontend/lexer/lexer_specs_ini.hpp>  // dtoFromLexerSpec, writeLexerSpecsIni

using namespace bucle;

bool syntax::exportLexerSpecIni(const syntax::TerminalCatalog& cat,
                                const std::string& out_ini_path,
                                int idBase,
                                bool identifiersCaseSensitive,
                                std::string* err)
{
    // 1) Basic validation
    std::vector<lex::ValidationIssue> issues;
    const bool ok = lex::validate_catalog_basic(cat, issues);

    if (!ok) {
        if (err) {
            std::string msg;
            for (const auto& i : issues) {
                msg += (i.kind == lex::ValidationIssue::Kind::Error ? "error: " : "warning: ");
                msg += i.message + "\n";
            }
            *err = std::move(msg);
        }
        return false;
    }

    // 2) Build spec and write INI
    auto spec = lex::build_lexer_spec_from_catalog(cat, idBase, identifiersCaseSensitive);

    bucle::lex::LexerSpecsDTO dto;
    dtoFromLexerSpec(spec, dto);  // matches your API style

    if (!bucle::lex::writeLexerSpecsIni(out_ini_path, dto)) {
        if (err) *err = "Failed to write INI: " + out_ini_path;
        return false;
    }
    return true;
}
