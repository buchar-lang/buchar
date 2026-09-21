// =============================================
// File: include\bucle\passes\registry.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

// Language-agnostic registry of pass factories.
// Lets you create passes by *concrete* name.

#ifndef BUCLE_PASSES_REGISTRY_HPP
#define BUCLE_PASSES_REGISTRY_HPP

#include <functional>
#include <memory>
#include <string>
#include <string_view>

#include <bucle/compiler/sem/passes/ast_pass.hpp>
#include <bucle/compiler/sem/passes/bir_pass.hpp>

namespace bucle::passes {

// ---------- AST ----------
using AstPassFactory = std::function<std::unique_ptr<ASTPass>()>;
bool registerAstPassFactory(std::string name, AstPassFactory f);
std::unique_ptr<ASTPass> makeAstPassByName(std::string_view name);

// ---------- BIR (future-proof) ----------
using BirPassFactory = std::function<std::unique_ptr<BIRPass>()>;
bool registerBirPassFactory(std::string name, BirPassFactory f);
std::unique_ptr<BIRPass> makeBirPassByName(std::string_view name);

} // namespace bucle::passes

#endif // BUCLE_PASSES_REGISTRY_HPP
