// =============================================
// File: include\bucle\ast\ast_node_factory.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_AST_NODE_FACTORY_HPP
#define BUCLE_AST_NODE_FACTORY_HPP

#include <functional>
#include <memory>
#include <string>
#include "ast_kernel.hpp"
#include <bucle/compiler/frontend/lexer/lexer_kernel.hpp>

namespace bucle::ast {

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
                  const bucle::lex::Token& tok,
                  TokenSeedMode mode = TokenSeedMode::CopyFull);

    static std::unique_ptr<BaseASTNode> createAndAdopt(const std::string& name,
                   bucle::lex::Token tok); // shorthand for AdoptFull

    // (4) Try to get the registered type name by nodeTypeId(); returns true if found.
    static bool tryGetTypeNameById(unsigned nodeTypeId, std::string& out);
private:
    // Intentionally no registry fields here; implementation hidden in .cpp
};

} // namespace bucle::ast

#endif // BUCLE_AST_NODE_FACTORY_HPP
