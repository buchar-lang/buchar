// =============================================
// File: languages\pascalli\interface\src\lowering_entrypoint.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/interface/lowering_entrypoint.hpp>
#include <bucle/langs/pascalli/lowering/lowering_engine.hpp>

namespace bucle::langs::pascalli::lowering {

void lower_ast_to_bir_entrypoint(
    const ::bucle::ast::BaseASTNode& root,
    ::bucle::bir::Module& mod,
    const ::bucle::lowering::ASTLoweringOptions& opts) {
  std::string err = generated_lower_entry_checked(root, mod, opts.sem, opts.sourcePath);
  if (!err.empty() && opts.lowerErrorOut)
    *opts.lowerErrorOut = std::move(err);
}

} // namespace bucle::langs::pascalli::lowering
