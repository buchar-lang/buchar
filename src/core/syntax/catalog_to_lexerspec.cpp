// =============================================
// File: src\core\syntax\catalog_to_lexerspec.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include "buchar/syntax/catalog_to_lexerspec.hpp"
#include <unordered_map>
#include <sstream>

using namespace buchar;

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
    spec.handleDirectives         = false;

    int nextId = idBase;
    for (auto rec : cat.list()) {
        if (rec.id < 0) rec.id = nextId++;
        lex::TerminalDef d;
        d.id            = static_cast<lex::TokenId>(rec.id);
        d.name          = rec.canonicalName; // can be swapped to your centralized naming policy
        d.spelling      = rec.spelling;
        d.caseSensitive = true;
        d.isKeyword     = true;
        spec.terminals.push_back(std::move(d));
    }
    return spec;
}
