// =============================================
// File: include\bucle\sem\interpreter.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_SEM_INTERPRETER_HPP
#define BUCLE_SEM_INTERPRETER_HPP

#include <bucle/compiler/sem/context.hpp>
#include <bucle/compiler/sem/package.hpp>

#include <string>
#include <vector>

namespace bucle { namespace ast { class BaseASTNode; } }

namespace bucle::sem {

void prepareSemanticContextForPackage(const SemanticPackage& package,
                                      Context& sem);

bool executeSemanticPassOrder(const SemanticPackage& package,
                              const ::bucle::ast::BaseASTNode& root,
                              Context& sem,
                              const std::vector<const SemanticPass*>& executionOrder,
                              std::string& err);

bool interpretSemanticPackage(const SemanticPackage& package,
                              const ::bucle::ast::BaseASTNode& root,
                              Context& sem,
                              const std::vector<const SemanticPass*>& executionOrder,
                              std::string& err);

} // namespace bucle::sem

#endif // BUCLE_SEM_INTERPRETER_HPP
