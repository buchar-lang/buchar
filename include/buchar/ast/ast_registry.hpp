// =============================================
// File: include\buchar\ast\ast_registry.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_AST_REGISTRY_HPP
#define BUCHAR_AST_REGISTRY_HPP

#include <memory>
#include <string>
#include <type_traits>
#include "ast_node_factory.hpp" // BaseASTNode, ASTNodeFactory

namespace buchar::ast {

// Template helper to register AST node types with ASTNodeFactory.
template <typename ASTNodeT>
struct ASTNodeTypeRegistry {
  static void registerType(const std::string& name) {
    static_assert(std::is_base_of_v<BaseASTNode, ASTNodeT>,
                  "ASTNodeTypeRegistry<T>: T must derive from BaseASTNode");
    static_assert(std::is_default_constructible_v<ASTNodeT>,
                  "ASTNodeTypeRegistry<T>: T must be default-constructible");

    ASTNodeFactory::registerNodeType(
      name,
      []() -> std::unique_ptr<BaseASTNode> {
        return std::make_unique<ASTNodeT>();
      });
  }

  // Optional convenience: use the compiler's type name. This is best-effort
  // (mangled/implementation-defined), so prefer the macros below in production.
  static void registerType() {
    registerType(typeName());
  }

private:
  static std::string typeName() {
#if defined(__clang__) || defined(__GNUC__)
    return typeid(ASTNodeT).name(); // you can demangle later if desired
#else
    return typeid(ASTNodeT).name();
#endif
  }
};

// Convenience macros (no global ctor; you must call them at runtime)
#define BUCHAR_AST_REGISTER_NODE(T) \
  ::buchar::ast::ASTNodeTypeRegistry<T>::registerType(#T)

#define BUCHAR_AST_REGISTER_NODE_AS(T, NameLiteral) \
  ::buchar::ast::ASTNodeTypeRegistry<T>::registerType(NameLiteral)

// Back-compat alias if you used the old name
#define AST_REGISTER_NODE(T) BUCHAR_AST_REGISTER_NODE(T)

} // namespace buchar::ast

#endif // BUCHAR_AST_REGISTRY_HPP
