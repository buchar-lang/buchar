// =============================================
// File: include\bucle\sem\validator.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_SEM_VALIDATOR_HPP
#define BUCLE_SEM_VALIDATOR_HPP

#include <bucle/compiler/sem/package.hpp>

#include <string>
#include <vector>

namespace bucle::sem {

bool validateSemanticPackage(const SemanticPackage& package,
                             std::string* err);

bool validateSemanticSelection(const SemanticPackage& package,
                               const std::vector<std::string>& selectedPasses,
                               std::string* err);

bool resolveSemanticExecutionOrder(const SemanticPackage& package,
                                   const std::vector<std::string>& selectedPasses,
                                   std::vector<const SemanticPass*>& executionOrder,
                                   std::string* err);

} // namespace bucle::sem

#endif // BUCLE_SEM_VALIDATOR_HPP
