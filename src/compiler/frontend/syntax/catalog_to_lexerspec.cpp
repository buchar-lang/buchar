// =============================================
// File: src\core\syntax\catalog_to_lexerspec.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/frontend/syntax/catalog_to_lexerspec.hpp>
#include <unordered_map>
#include <sstream>

using namespace bucle;

bool lex::validate_catalog_basic(const syntax::TerminalCatalog& cat,
                                 std::vector<ValidationIssue>& issues)
{
    bool ok = true;

    // 1) empty spelling
    const auto& L = cat.list();
    for (size_t i = 0; i < L.size(); ++i) {
        if (L[i].spelling.empty()) {
            ok = false;
            issues.push_back({ValidationIssue::Kind::Error,
                              "Empty terminal spelling at index " + std::to_string(i)});
        }
    }

    // 2) duplicate explicit IDs
    std::unordered_map<int, size_t> id_owner;
    for (size_t i = 0; i < L.size(); ++i) {
        int id = L[i].id;
        if (id >= 0) {
            auto it = id_owner.find(id);
            if (it == id_owner.end()) {
                id_owner[id] = i;
            } else {
                ok = false;
                std::ostringstream oss;
                oss << "Duplicate explicit TokenId " << id
                    << " for spellings '" << L[it->second].spelling
                    << "' and '" << L[i].spelling << "'";
                issues.push_back({ValidationIssue::Kind::Error, oss.str()});
            }
        }
    }
    return ok;
}

lex::LexerSpec lex::build_lexer_spec_from_catalog(const syntax::TerminalCatalog& cat,
                                                  int idBase,
                                                  bool identifiersCaseSensitive)
{
    lex::LexerSpec spec{};
    spec.identifiersCaseSensitive = identifiersCaseSensitive;
    spec.skipCommentsToWhitespace = true;
    spec.handleDirectives         = true;  // match dynamic CodeParser

    // Reuse the same logic dynamic uses (includes keyword heuristic and longest-first order)
    cat.exportTo(spec, /*clearExisting=*/true);

    // post-processing token names in the generated spec to follow the chosen enum prefix (e.g. “TK_” instead of the catalog’s original “TOK_”)
    for (auto& t : spec.terminals) t.name = cat.tokenName(t.id);

    return spec;
}
