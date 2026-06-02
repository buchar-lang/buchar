// =============================================
// File: languages\bubas\interface\src\lowering_entrypoint.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUBAS’s Ultrasimple BUCLE Applied Syntax

#include <bucle/langs/bubas/interface/lowering_entrypoint.hpp>
#include <bucle/langs/bubas/lowering/lowering_engine.hpp>

namespace bucle::langs::bubas::lowering {

void lower_ast_to_bir_entrypoint(
    const ::bucle::ast::BaseASTNode& root,
    ::bucle::bir::Module& mod,
    const ::bucle::lowering::ASTLoweringOptions& opts) {
  std::string err = generated_lower_entry_checked(root, mod, opts.sem, opts.sourcePath);
  if (!err.empty() && opts.lowerErrorOut)
    *opts.lowerErrorOut = std::move(err);
}

} // namespace bucle::langs::bubas::lowering
