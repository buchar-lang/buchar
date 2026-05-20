// =============================================
// File: languages\bubas\lowering\include\bucle\langs\bubas\lowering\lowering_engine.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUBAS's Ultrasimple BUCLE Applied Syntax

#ifndef BUCLE_LANGS_BUBAS_LOWERING_LOWERING_ENGINE_HPP
#define BUCLE_LANGS_BUBAS_LOWERING_LOWERING_ENGINE_HPP

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/bir/module.hpp>
#include <bucle/compiler/dyn-lower/context.hpp>
#include <bucle/compiler/sem/context.hpp>

namespace bucle::langs::bubas::lowering {

// Entry point for the compiled-in (hardcoded) lowering path.
// Stub during BUBAS-4; implemented in BUBAS-6 (BIR lowering).
void generated_lower_entry(
    const ::bucle::ast::BaseASTNode& root,
    ::bucle::bir::Module& mod,
    const ::bucle::sem::Context* sem);

} // namespace bucle::langs::bubas::lowering

#endif // BUCLE_LANGS_BUBAS_LOWERING_LOWERING_ENGINE_HPP
