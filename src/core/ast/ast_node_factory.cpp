// =============================================
// File: src\core\ast\ast_node_factory.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include <buchar/ast/ast_node_factory.hpp>
#include <buchar/lexer/lexer_kernel.hpp>
#include <unordered_map>
#include <stdexcept>
#include <mutex>
#include <algorithm>
#include <cctype>

namespace buchar::ast {

// Two registries:
//  - csRegistry: case-sensitive keys exactly as registered.
//  - ciRegistry: case-insensitive keys (stored in lowercase).
using Map = std::unordered_map<std::string, ASTNodeFactory::Creator>;
Map& csRegistry() { static Map m; return m; }
Map& ciRegistry() { static Map m; return m; }

using IdMap = std::unordered_map<unsigned, std::string>;
IdMap& idToName() { static IdMap m; return m; }

// Global flag; default to case-sensitive behavior.
bool& caseSensitiveFlag() { static bool flag = true; return flag; }

// A single mutex to protect both registries and the flag.
std::mutex& regMutex() { static std::mutex mtx; return mtx; }

std::string toLower(std::string s) {
    std::transform(s.begin(), s.end(), s.begin(),
                   [](unsigned char c){ return static_cast<char>(std::tolower(c)); });
    return s;
}

void ASTNodeFactory::setCaseSensitive(bool enabled) {
    std::lock_guard<std::mutex> lock(regMutex());
    caseSensitiveFlag() = enabled;
}

bool ASTNodeFactory::isCaseSensitive() {
    std::lock_guard<std::mutex> lock(regMutex());
    return caseSensitiveFlag();
}

void ASTNodeFactory::registerNodeType(const std::string& name, Creator fn) {
    std::lock_guard<std::mutex> lock(regMutex());

    // Put into the case-sensitive map (move is fine here).
    csRegistry()[name] = std::move(fn);

    // Also (re)populate the case-insensitive map with a lowercase key.
    // We copy the Creator because we already moved into csRegistry.
    const std::string folded = toLower(name);
    ciRegistry()[folded] = csRegistry()[name];

    // NOTE: If you register two different types whose names differ only by case,
    // the case-insensitive key will collide. Current policy: last registration wins.
    // (Throwing here isn't reliable because std::function doesn't support equality tests.)

    // create a temporary instance to capture its nodeTypeId() and remember the name
    if (csRegistry()[name]) {
        std::unique_ptr<BaseASTNode> tmp = csRegistry()[name]();
        if (tmp) {
            idToName()[tmp->nodeTypeId()] = name;
        }
    }
}

std::unique_ptr<BaseASTNode> ASTNodeFactory::create(const std::string& name) {
    std::lock_guard<std::mutex> lock(regMutex());

    if (caseSensitiveFlag()) {
        auto it = csRegistry().find(name);
        if (it == csRegistry().end()) {
            throw std::runtime_error("ASTNodeFactory::create> Unknown AST node type: " + name);
        }
        return (it->second)();
    } else {
        auto it = ciRegistry().find(toLower(name));
        if (it == ciRegistry().end()) {
            throw std::runtime_error("ASTNodeFactory::create> Unknown AST node type: " + name);
        }
        return (it->second)();
    }
}

std::unique_ptr<BaseASTNode> ASTNodeFactory::createAndSeed(const std::string& name,
                              const buchar::lex::Token& tok,
                              TokenSeedMode mode)
{
    auto node = create(name);
    if (!node) return node;

    switch (mode) {
        case TokenSeedMode::None:
            // leave node unanchored
            break;

        case TokenSeedMode::CopyFull:
            node->setToken(tok); // copy full token incl. lexeme
            break;

        case TokenSeedMode::CopyLocOnly:
            // cheap: no string copy
            node->setTokenId(tok.id);
            node->setTokenKind(tok.kind);
            node->setSourceLoc(tok.loc);
            break;

        case TokenSeedMode::AdoptFull:
            // cannot adopt from const&, fall back to copy
            node->setToken(tok);
            break;
    }
    return node;
}

std::unique_ptr<BaseASTNode> ASTNodeFactory::createAndAdopt(const std::string& name,
                               buchar::lex::Token tok)
{
    auto node = create(name);
    if (!node) return node;

    node->adoptToken(std::move(tok)); // true move of lexeme and fields
    return node;
}

bool ASTNodeFactory::tryGetTypeNameById(unsigned nodeTypeId, std::string& out) {
    std::lock_guard<std::mutex> lock(regMutex());
    auto it = idToName().find(nodeTypeId);
    if (it == idToName().end()) return false;
    out = it->second;
    return true;
}

} // namespace buchar::ast
