// =============================================
// File: include\bucle\lowering\ast_to_bir.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_LOWERING_AST_TO_BIR_HPP
#define BUCLE_LOWERING_AST_TO_BIR_HPP

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <string>
#include <string_view>

namespace bucle { namespace ast { struct BaseASTNode; } }
namespace bucle::sem { struct Context; }

namespace bucle::bir { struct Module; }

namespace bucle::lowering {

struct ASTLoweringOptions {
  std::string languageKey;
  const bucle::sem::Context* sem = nullptr;
  std::string sourcePath;                // source file path for error messages
  // Output: receives a fatal lowering error from the language lowerer.
  std::string* lowerErrorOut = nullptr;
  // future: policy knobs (boolCoercion, divMode, fpFlags, etc.)
};

// Signature of a language-provided lowerer
using AstToBirFn = void(*)(const bucle::ast::BaseASTNode&,
                           bucle::bir::Module&,
                           const ASTLoweringOptions&);

// Register / query a language lowerer (idempotent; the last registration wins).
void registerAstToBirLowerer(std::string_view languageKey, AstToBirFn fn);
bool hasAstToBirLowerer(std::string_view languageKey);

// Front-door dispatcher: calls the registered function for opts.languageKey.
// If no lowerer is registered, throws std::runtime_error.
void lowerASTtoBIR(const bucle::ast::BaseASTNode& root,
                   bucle::bir::Module&            out,
                   const ASTLoweringOptions&      opts);
                   
} // namespace bucle::lowering

#endif // BUCLE_LOWERING_AST_TO_BIR_HPP
