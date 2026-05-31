// =============================================
// File: languages\buchar\lowering\include\bucle\langs\buchar\lowering\lowering_engine.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef LANGUAGES_BUCHAR_LOWERING_INCLUDE_BUCLE_LANGS_BUCHAR_LOWERING_LOWERING_ENGINE_HPP
#define LANGUAGES_BUCHAR_LOWERING_INCLUDE_BUCLE_LANGS_BUCHAR_LOWERING_LOWERING_ENGINE_HPP

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/bir/module.hpp>
#include <bucle/compiler/dyn-lower/context.hpp>
#include <bucle/compiler/sem/context.hpp>

namespace bucle::langs::buchar::lowering {

// Entry point for the compiled-in (--hardcoded) lowering path.
// Drives AST -> BIR via a generated visitor; no interpreter overhead.
void generated_lower_entry(
    const ::bucle::ast::BaseASTNode& root,
    ::bucle::bir::Module& mod,
    const ::bucle::sem::Context* sem);

} // namespace bucle::langs::buchar::lowering

#endif // LANGUAGES_BUCHAR_LOWERING_INCLUDE_BUCLE_LANGS_BUCHAR_LOWERING_LOWERING_ENGINE_HPP
