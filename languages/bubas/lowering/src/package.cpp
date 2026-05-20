// =============================================
// File: languages\bubas\lowering\src\package.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUBAS's Ultrasimple BUCLE Applied Syntax

#include <bucle/langs/bubas/lowering/package.hpp>

#include <bucle/compiler/dyn-lower/execution.hpp>
#include <nlohmann/json.hpp>

namespace bucle::langs::bubas::lowering {
namespace {

::bucle::lower::LoweringPackage build_package() {
  ::bucle::lower::LoweringPackage package;
  package.language        = "bubas";
  package.contractVersion = 1;
  package.cppNamespace    = "bucle::langs::bubas::lowering";
  package.generatedOutRoot = "out/generated/languages/bubas/lowering";
  package.hooksDecl       = ::nlohmann::json::parse("{}");

  // Node → op mappings are added per BIR phase.
  // BIR-1 entries are populated during the BIR-1 implementation phase.

  return package;
}

} // namespace

const ::bucle::lower::LoweringPackage& get_bubas_lowering_package() {
  static const ::bucle::lower::LoweringPackage package = build_package();
  return package;
}

namespace {
struct LowerPackageRegistrar {
  LowerPackageRegistrar() {
    ::bucle::lower::registerPrebuiltLoweringPackage(
      "bubas",
      &get_bubas_lowering_package);
  }
} g_lower_package_registrar;
} // namespace

} // namespace bucle::langs::bubas::lowering
