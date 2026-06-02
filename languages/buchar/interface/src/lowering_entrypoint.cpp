// =============================================
// File: languages\buchar\interface\src\lowering_entrypoint.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/lowering/lowering_engine.hpp>
#include <bucle/compiler/lowering/ast_to_bir.hpp>

void buchar_lower_ast_to_bir_entrypoint(
    const ::bucle::ast::BaseASTNode& root,
    ::bucle::bir::Module&            mod,
    const ::bucle::lowering::ASTLoweringOptions& opts) {
  std::string err = ::bucle::langs::buchar::lowering::generated_lower_entry_checked(
      root, mod, opts.sem, opts.sourcePath);
  if (!err.empty() && opts.lowerErrorOut)
    *opts.lowerErrorOut = std::move(err);
}
