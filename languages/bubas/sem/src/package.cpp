// =============================================
// File: languages\bubas\sem\src\package.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUBAS’s Ultrasimple BUCLE Applied Syntax

#include <bucle/langs/bubas/sem/package.hpp>

#include <utility>

#include <nlohmann/json.hpp>

namespace bucle::langs::bubas::sem {
namespace {

::bucle::sem::SemanticPackage build_package() {
  ::bucle::sem::SemanticPackage package;
  package.language = "bubas";
  package.contractVersion = 1;
  package.cppNamespace = "bucle::langs::bubas::sem";
  package.generatedOutRoot = "out/generated/languages/bubas/sem";
  package.namePolicy.caseSensitive = false;
  package.namePolicy.canonicalization = "ascii";
  package.builtinTypes = {"error", "void", "string"};
  package.tables = ::nlohmann::json::parse("{}");
  package.hooks = ::nlohmann::json::parse("{}");
  package.raw = ::nlohmann::json::parse("{\"builtinTypes\":[\"error\",\"void\",\"string\"],\"contractVersion\":1,\"cppNamespace\":\"bucle::langs::bubas::sem\",\"extensions\":{\"bridgePasses\":[{\"name\":\"bubas_semantic_filter\",\"phase\":\"pre-package\",\"preserveContextFields\":[\"types\",\"resolvedType\"]}],\"hookHeader\":\"bucle/langs/bubas/sem/json_hooks.hpp\",\"hookRegistrar\":\"registerBubasSemExtensions\"},\"generatedOutRoot\":\"out/generated/languages/bubas/sem\",\"language\":\"bubas\",\"namePolicy\":{\"canonicalization\":\"ascii\",\"caseSensitive\":false,\"literalIntTypeName\":\"number\",\"literalRealTypeName\":\"number\"},\"passes\":[]}");

  return package;
}

} // namespace

const ::bucle::sem::SemanticPackage& get_bubas_semantic_package() {
  static const ::bucle::sem::SemanticPackage package = build_package();
  return package;
}

} // namespace bucle::langs::bubas::sem
