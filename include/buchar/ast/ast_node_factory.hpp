// =============================================
// File: include\buchar\ast\ast_node_factory.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_AST_NODE_FACTORY_HPP
#define BUCHAR_AST_NODE_FACTORY_HPP

#include <functional>
#include <memory>
#include <string>
#include "ast_kernel.hpp"
#include "buchar/lexer/lexer_kernel.hpp"

namespace buchar::ast {

enum class TokenSeedMode { None, CopyFull, CopyLocOnly, AdoptFull };

class ASTNodeFactory {
public:
    using Creator = std::function<std::unique_ptr<BaseASTNode>()>;

    // (1) Toggle case sensitivity for lookups (default = true)
    static void setCaseSensitive(bool enabled);
    static bool isCaseSensitive();

    // (2) Registration API 
    static void registerNodeType(const std::string& name, Creator fn);

    // (3) Lookup API 
    static std::unique_ptr<BaseASTNode> create(const std::string& name);

    static std::unique_ptr<BaseASTNode> createAndSeed(const std::string& name,
                  const buchar::lex::Token& tok,
                  TokenSeedMode mode = TokenSeedMode::CopyFull);

    static std::unique_ptr<BaseASTNode> createAndAdopt(const std::string& name,
                   buchar::lex::Token tok); // shorthand for AdoptFull

    // (4) Try to get the registered type name by nodeTypeId(); returns true if found.
    static bool tryGetTypeNameById(unsigned nodeTypeId, std::string& out);
private:
    // Intentionally no registry fields here; implementation hidden in .cpp
};

} // namespace buchar::ast

#endif // BUCHAR_AST_NODE_FACTORY_HPP
