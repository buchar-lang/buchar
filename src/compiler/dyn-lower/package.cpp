// =============================================
// File: src/compiler/dyn-lower/package.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/dyn-lower/package.hpp>

#include <bucle/util/json_wrapper.hpp>

namespace bucle::lower {
namespace {

using Json = nlohmann::json;

bool load_instruction(const Json& src, LoweringInstruction& out) {
  if (!src.is_object()) return false;
  out.op = src.value("op", "");
  out.args = src.contains("args") && src["args"].is_object()
             ? src["args"] : Json::object();
  return true;
}

bool load_node_hook(const Json& src, LoweringNodeHook& out) {
  if (!src.is_object()) return false;
  out.mode = src.value("mode", "");
  out.hook = src.value("hook", "");
  out.steps.clear();
  if (src.contains("steps") && src["steps"].is_array()) {
    for (const auto& stepJson : src["steps"]) {
      LoweringInstruction inst;
      if (!load_instruction(stepJson, inst)) return false;
      out.steps.push_back(std::move(inst));
    }
  }
  return true;
}

} // namespace

bool loadLoweringPackage(const nlohmann::json& source,
                         LoweringPackage& out,
                         std::string* err) {
  if (!source.is_object()) {
    if (err) *err = "Lowering package is not a JSON object.";
    return false;
  }

  out = {};
  out.raw = source;
  out.language         = source.value("language", "");
  out.contractVersion  = source.value("contractVersion", 0);
  out.cppNamespace     = source.value("cppNamespace", "");
  out.generatedOutRoot = source.value("generatedOutRoot", "");
  out.unsignedIntegers = source.value("unsignedIntegers", false);
  out.logicalShiftRight = source.value("logicalShiftRight", false);
  if (source.contains("shortCircuitLogical")
      && source["shortCircuitLogical"].is_object()) {
    const auto& sc = source["shortCircuitLogical"];
    out.shortCircuitNode = sc.value("node", "");
    out.shortCircuitOperField = sc.value("operField", "");
    out.shortCircuitRhsField = sc.value("rhsField", "");
    if (out.shortCircuitNode.empty() || out.shortCircuitOperField.empty()
        || out.shortCircuitRhsField.empty()) {
      if (err)
        *err = "Lowering package: shortCircuitLogical needs node, operField "
               "and rhsField.";
      return false;
    }
  }
  if (source.contains("bigIntegerRuntime") && source["bigIntegerRuntime"].is_object()) {
    const auto& big = source["bigIntegerRuntime"];
    out.bigIntFromI64Fn = big.value("fromI64", "");
    out.bigIntFromU64Fn = big.value("fromU64", "");
    out.bigIntFromDecimalFn = big.value("fromDecimal", "");
  }

  if (source.contains("hooks") && source["hooks"].is_object())
    out.hooksDecl = source["hooks"];

  if (!source.contains("nodeHooks") || !source["nodeHooks"].is_object()) {
    if (err) *err = "Lowering package has no nodeHooks object.";
    return false;
  }

  for (const auto& [name, hookJson] : source["nodeHooks"].items()) {
    LoweringNodeHook hook;
    if (!load_node_hook(hookJson, hook)) {
      if (err) *err = "Failed to load nodeHook for: " + name;
      return false;
    }
    out.nodeHooks[name] = std::move(hook);
  }

  if (err) err->clear();
  return true;
}

bool loadLoweringPackageFromFile(const std::string& path,
                                 LoweringPackage& out,
                                 std::string* err) {
  nlohmann::json source;
  std::string loadErr;
  if (!::bucle::util::json::load_file(path, source, &loadErr)) {
    if (err) *err = loadErr;
    return false;
  }
  return loadLoweringPackage(source, out, err);
}

} // namespace bucle::lower
