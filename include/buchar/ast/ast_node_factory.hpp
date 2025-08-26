// =============================================
// File: include\buchar\ast\ast_node_factory.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_AST_NODE_FACTORY_HPP
#define BUCHAR_AST_NODE_FACTORY_HPP

#include "ast_kernel.hpp"
#include <functional>
#include <memory>
#include <string>

namespace buchar::ast {

class ASTNodeFactory {
public:
    using Creator = std::function<std::unique_ptr<BaseASTNode>()>;

    // (1) Toggle case sensitivity for lookups (default = true)
    static void setCaseSensitive(bool enabled);
    static bool isCaseSensitive();

    // (2) Registration API (unchanged)
    static void registerNodeType(const std::string& name, Creator fn);

    // (3) Lookup API (unchanged interface as requested)
    static std::unique_ptr<BaseASTNode> create(const std::string& name);

    // (4) Try to get the registered type name by nodeTypeId(); returns true if found.
    static bool tryGetTypeNameById(unsigned nodeTypeId, std::string& out);
private:
    // Intentionally no registry fields here; implementation hidden in .cpp
};

} // namespace buchar::ast

#endif // BUCHAR_AST_NODE_FACTORY_HPP
