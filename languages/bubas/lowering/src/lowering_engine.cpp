// =============================================
// File: languages\bubas\lowering\src\lowering_engine.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUBAS's Ultrasimple BUCLE Applied Syntax

#include <bucle/langs/bubas/lowering/lowering_engine.hpp>
#include <bucle/langs/bubas/lowering/bir_lowerer.hpp>

namespace bucle::langs::bubas::lowering {

// Stub — BirLowererVisitor visits implemented during BUBAS-6 (BIR lowering).
void generated_lower_entry(
    const ::bucle::ast::BaseASTNode& root,
    ::bucle::bir::Module& mod,
    const ::bucle::sem::Context* sem)
{
    Context C(mod, sem);
    BirLowererVisitor visitor(C);
    (void)root;
    (void)visitor;
}

} // namespace bucle::langs::bubas::lowering
