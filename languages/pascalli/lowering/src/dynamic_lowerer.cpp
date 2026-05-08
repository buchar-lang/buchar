// =============================================
// File: languages/pascalli/lowering/src/dynamic_lowerer.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
//
// Thin Pascalli adapter: instantiates the shared BUCLE LoweringInterpreter
// and registers it as the dynamic lowerer for "pascalli".

#include <bucle/compiler/dyn-lower/interpreter.hpp>
#include <bucle/compiler/dyn-lower/context.hpp>
#include <bucle/compiler/dyn-lower/execution.hpp>
#include <bucle/compiler/dyn-lower/package.hpp>
#include <bucle/compiler/sem/context.hpp>
#include <bucle/compiler/bir/module.hpp>

using namespace bucle::lower;

namespace bucle::langs::pascalli::lowering {
namespace {

bool pascalli_dynamic_lower(const ::bucle::ast::BaseASTNode& root,
                             const ::bucle::sem::Context& sem,
                             ::bucle::bir::Module& out,
                             const LoweringPackage& package,
                             std::string& err) {
  LoweringContext C(out, &sem);
  LoweringInterpreter interp(C, package);
  return interp.lower(root, err);
}

struct PascalliLoweringRegistrar {
  PascalliLoweringRegistrar() {
    registerDynamicLowerer("pascalli", &pascalli_dynamic_lower);
  }
} g_registrar;

} // namespace
} // namespace bucle::langs::pascalli::lowering
