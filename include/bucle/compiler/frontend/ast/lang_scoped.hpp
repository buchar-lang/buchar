// =============================================
// File: include\bucle\ast\lang_scoped.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_AST_LANG_SCOPED_HPP
#define BUCLE_AST_LANG_SCOPED_HPP

#include <string>
#include <string_view>
#include <memory>
#include <utility>
#include <type_traits>
#include <bucle/compiler/frontend/ast/ast_node_factory.hpp>

namespace bucle::ast {

class LangRegistrar {
public:
  explicit LangRegistrar(std::string_view lang_key)
  : prefix_(lang_key.empty() ? std::string{} : std::string(lang_key)) {}

  template <typename T>
  void add(std::string_view local_name) const {
    static_assert(std::is_base_of_v<BaseASTNode, T>, "T must derive from BaseASTNode");
    ASTNodeFactory::registerNodeType(qualify(local_name), [](){ return std::make_unique<T>(); });
  }

  void addFactory(std::string_view local_name, ASTNodeFactory::Creator fn) const {
    ASTNodeFactory::registerNodeType(qualify(local_name), std::move(fn));
  }

  std::string qualify(std::string_view local_name) const {
    if (prefix_.empty()) return std::string(local_name);
    std::string out;
    out.reserve(prefix_.size() + 2 + local_name.size());
    out.append(prefix_).append("::").append(local_name);
    return out;
  }

  const std::string& prefix() const { return prefix_; }

private:
  std::string prefix_;
};

} // namespace bucle::ast

#endif // BUCLE_AST_LANG_SCOPED_HPP