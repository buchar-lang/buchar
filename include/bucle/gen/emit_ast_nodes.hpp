// =============================================
// File: include\bucle\cppgen\emit_ast_nodes.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_CPPGEN_EMIT_AST_NODES_HPP
#define BUCLE_CPPGEN_EMIT_AST_NODES_HPP

#include <string>
#include <vector>

#include <bucle/util/json_wrapper.hpp>

namespace bucle::cppgen::astgen {

struct ASTEmitOptions {
  std::string outRoot;
  std::string acronym;
};

struct ASTEmitResult {
  std::vector<std::string> outputs;
};

bool emit_ast_from_json(const nlohmann::json& spec,
                        const ASTEmitOptions& opt,
                        ASTEmitResult* result,
                        std::string* err);

} // namespace bucle::cppgen::astgen

#endif // BUCLE_CPPGEN_EMIT_AST_NODES_HPP
