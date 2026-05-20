// =============================================
// File: languages\bubas\lowering\src\dynamic_lowerer.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUBAS’s Ultrasimple BUCLE Applied Syntax

#include <bucle/compiler/dyn-lower/interpreter.hpp>
#include <bucle/compiler/dyn-lower/context.hpp>
#include <bucle/compiler/dyn-lower/execution.hpp>
#include <bucle/compiler/dyn-lower/package.hpp>
#include <bucle/compiler/sem/context.hpp>
#include <bucle/compiler/bir/module.hpp>

using namespace bucle::lower;

namespace bucle::langs::bubas::lowering {
namespace {

bool bubas_dynamic_lower(const ::bucle::ast::BaseASTNode& root,
                             const ::bucle::sem::Context& sem,
                             ::bucle::bir::Module& out,
                             const LoweringPackage& package,
                             std::string& err) {
  LoweringContext C(out, &sem);
  LoweringInterpreter interp(C, package);
  return interp.lower(root, err);
}

struct BubasLoweringRegistrar {
  BubasLoweringRegistrar() {
    registerDynamicLowerer("bubas", &bubas_dynamic_lower);
  }
} g_registrar;

} // namespace
} // namespace bucle::langs::bubas::lowering
