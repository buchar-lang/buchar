// =============================================
// File: languages\buchar\sem\include\bucle\langs\buchar\symbolic\symbolic_validate.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SYMBOLIC_SYMBOLIC_VALIDATE_HPP
#define LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SYMBOLIC_SYMBOLIC_VALIDATE_HPP

#include <string>
#include <vector>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>

namespace bucle::langs::buchar::symbolic {

// A validation failure, anchored at the AST node the caller should point at.
// Kept free of sem types so the symbolic module stays independent of semantics;
// the sem hook converts these into sem::Context errors.
struct Diagnostic {
    const ::bucle::ast::BaseASTNode* node = nullptr;
    std::string message;
};

// Check one SymbolicASTNode against its signature-table entry: operator known,
// parameter keys accepted, binders correct, ranges permitted, required slots
// present, operand count in range. Appends to `out`; leaves it untouched when
// the node is well-formed.
//
// This is shape validation only. Whether an operator can actually be *evaluated*
// at compile time is the Symbolic VM's business (BUCHAR-3-1).
void validateSymbolic(const ::bucle::ast::BaseASTNode* symNode,
                      std::vector<Diagnostic>& out);

} // namespace bucle::langs::buchar::symbolic

#endif // LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SYMBOLIC_SYMBOLIC_VALIDATE_HPP
