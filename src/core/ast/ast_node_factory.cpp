// =============================================
// File: src\core\ast\ast_node_factory.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include <buchar/ast/ast_node_factory.hpp>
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

bool ASTNodeFactory::tryGetTypeNameById(unsigned nodeTypeId, std::string& out) {
    std::lock_guard<std::mutex> lock(regMutex());
    auto it = idToName().find(nodeTypeId);
    if (it == idToName().end()) return false;
    out = it->second;
    return true;
}

} // namespace buchar::ast
