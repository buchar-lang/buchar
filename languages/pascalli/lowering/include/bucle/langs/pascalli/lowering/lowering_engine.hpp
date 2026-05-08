// =============================================
// File: languages\pascalli\lowering\include\bucle\langs\pascalli\lowering\lowering_engine.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef LANGUAGES_PASCALLI_LOWERING_INCLUDE_BUCLE_LANGS_PASCALLI_LOWERING_LOWERING_ENGINE_HPP
#define LANGUAGES_PASCALLI_LOWERING_INCLUDE_BUCLE_LANGS_PASCALLI_LOWERING_LOWERING_ENGINE_HPP

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/bir/module.hpp>
#include <bucle/compiler/dyn-lower/context.hpp>
#include <bucle/compiler/sem/context.hpp>

namespace bucle::langs::pascalli::lowering {

// Entry point for the compiled-in (--hardcoded) lowering path.
// Drives AST -> BIR via a generated visitor; no interpreter overhead.
void generated_lower_entry(
    const ::bucle::ast::BaseASTNode& root,
    ::bucle::bir::Module& mod,
    const ::bucle::sem::Context* sem);

} // namespace bucle::langs::pascalli::lowering

#endif // LANGUAGES_PASCALLI_LOWERING_INCLUDE_BUCLE_LANGS_PASCALLI_LOWERING_LOWERING_ENGINE_HPP
