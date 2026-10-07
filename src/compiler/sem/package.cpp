// =============================================
// File: src\sem\package.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/sem/package.hpp>

#include <bucle/util/json_wrapper.hpp>

#include <unordered_map>

namespace bucle::sem {
namespace {

using Json = nlohmann::json;

std::unordered_map<std::string, SemanticNamePolicy>& language_name_policy_registry() {
  static std::unordered_map<std::string, SemanticNamePolicy> reg;
  return reg;
}

std::vector<std::string> string_array(const Json& json) {
  std::vector<std::string> values;
  if (!json.is_array()) return values;
  for (const auto& entry : json) {
    if (entry.is_string()) values.push_back(entry.get<std::string>());
  }
  return values;
}

bool load_operand(const Json& source, SemanticOperand& out) {
  if (!source.is_object()) return false;
  out.raw = source;
  out.kind = source.value("kind", "");
  return true;
}

bool load_instruction(const Json& source, SemanticInstruction& out) {
  if (!source.is_object()) return false;
  out.op = source.value("op", "");
  if (source.contains("args") && source["args"].is_object()) {
    out.args = source["args"];
  } else {
    out.args = Json::object();
  }
  return true;
}

bool load_rule(const Json& source, SemanticRule& out) {
  if (!source.is_object()) return false;
  out.name = source.value("name", "");
  if (source.contains("match") && source["match"].is_object()) {
    out.match = source["match"];
  } else {
    out.match = Json::object();
  }
  out.control = source.value("control", "continue");
  out.steps.clear();
  if (!source.contains("steps") || !source["steps"].is_array()) return false;
  for (const auto& stepJson : source["steps"]) {
    SemanticInstruction step;
    if (!load_instruction(stepJson, step)) return false;
    out.steps.push_back(std::move(step));
  }
  return true;
}

bool load_deferred_child_fields(const Json& source,
                                const char* key,
                                std::vector<SemanticDeferredChildFields>& out) {
  out.clear();
  const auto deferIt = source.find(key);
  if (deferIt == source.end()) return true;
  if (!deferIt->is_array()) return false;
  for (const auto& entryJson : *deferIt) {
    if (!entryJson.is_object()) return false;
    SemanticDeferredChildFields entry;
    entry.nodeType = entryJson.value("nodeType", "");
    entry.fields = string_array(entryJson.value("fields", Json::array()));
    if (entry.nodeType.empty() || entry.fields.empty()) return false;
    out.push_back(std::move(entry));
  }
  return true;
}

bool load_traversal(const Json& source, SemanticTraversal& out) {
  if (!source.is_object()) return false;
  out.strategy = source.value("strategy", "");
  out.order = source.value("order", "");
  out.visitChildren = source.value("visitChildren", true);
  out.roots.clear();
  if (!source.contains("roots") || !source["roots"].is_array()) return false;
  for (const auto& rootJson : source["roots"]) {
    SemanticOperand root;
    if (!load_operand(rootJson, root)) return false;
    out.roots.push_back(std::move(root));
  }
  if (!load_deferred_child_fields(source, "deferChildFieldsUntilAfterProcess",
                                  out.deferChildFieldsUntilAfterProcess))
    return false;
  return load_deferred_child_fields(source, "deferChildFieldsUntilAfterWalk",
                                    out.deferChildFieldsUntilAfterWalk);
}

bool load_pass(const Json& source, SemanticPass& out) {
  if (!source.is_object()) return false;
  out.name = source.value("name", "");
  out.kind = source.value("kind", "");
  out.requires = string_array(source.value("requires", Json::array()));
  out.reads = string_array(source.value("reads", Json::array()));
  out.writes = string_array(source.value("writes", Json::array()));
  if (!load_traversal(source.value("traversal", Json::object()), out.traversal)) return false;
  out.rules.clear();
  if (!source.contains("rules") || !source["rules"].is_array()) return false;
  for (const auto& ruleJson : source["rules"]) {
    SemanticRule rule;
    if (!load_rule(ruleJson, rule)) return false;
    out.rules.push_back(std::move(rule));
  }
  if (source.contains("postconditions") && source["postconditions"].is_array()) {
    out.postconditions = source["postconditions"];
  } else {
    out.postconditions = Json::array();
  }
  return true;
}

bool load_bridge_pass(const Json& source, SemanticBridgePass& out) {
  if (!source.is_object()) return false;
  out.name = source.value("name", "");
  out.phase = source.value("phase", "pre-package");
  out.preserveContextFields =
      string_array(source.value("preserveContextFields", Json::array()));
  return !out.name.empty();
}

} // namespace

bool loadSemanticPackage(const nlohmann::json& source,
                         SemanticPackage& out,
                         std::string* err) {
  if (!source.is_object()) {
    if (err) *err = "Semantic package is not a JSON object.";
    return false;
  }

  out = {};
  out.raw = source;
  out.language = source.value("language", "");
  out.contractVersion = source.value("contractVersion", 0);
  out.cppNamespace = source.value("cppNamespace", "");
  out.generatedOutRoot = source.value("generatedOutRoot", "");

  if (source.contains("namePolicy") && source["namePolicy"].is_object()) {
    const auto& namePolicy = source["namePolicy"];
    out.namePolicy.caseSensitive = namePolicy.value("caseSensitive", true);
    out.namePolicy.canonicalization = namePolicy.value("canonicalization", "ascii");
    out.namePolicy.literalIntTypeName  = namePolicy.value("literalIntTypeName",  "integer");
    out.namePolicy.literalRealTypeName = namePolicy.value("literalRealTypeName", "real");
  }

  out.builtinTypes = string_array(source.value("builtinTypes", Json::array()));
  if (source.contains("tables") && source["tables"].is_object()) {
    out.tables = source["tables"];
  }
  if (source.contains("hooks") && source["hooks"].is_object()) {
    out.hooks = source["hooks"];
  }
  if (source.contains("extensions") && source["extensions"].is_object()) {
    const auto& extensions = source["extensions"];
    if (extensions.contains("bridgePasses")) {
      if (!extensions["bridgePasses"].is_array()) {
        if (err) *err = "Semantic package extensions.bridgePasses is not an array.";
        return false;
      }
      for (const auto& bridgeJson : extensions["bridgePasses"]) {
        SemanticBridgePass bridge;
        if (!load_bridge_pass(bridgeJson, bridge)) {
          if (err) *err = "Failed to load semantic bridge pass from JSON.";
          return false;
        }
        out.bridgePasses.push_back(std::move(bridge));
      }
    }
  }

  if (!source.contains("passes") || !source["passes"].is_array()) {
    if (err) *err = "Semantic package has no passes array.";
    return false;
  }

  out.passes.clear();
  for (const auto& passJson : source["passes"]) {
    SemanticPass pass;
    if (!load_pass(passJson, pass)) {
      if (err) *err = "Failed to load semantic pass from JSON.";
      return false;
    }
    out.passes.push_back(std::move(pass));
  }

  if (err) err->clear();
  return true;
}

bool loadSemanticPackageFromFile(const std::string& path,
                                 SemanticPackage& out,
                                 std::string* err) {
  Json source;
  std::string loadErr;
  if (!::bucle::util::json::load_file(path, source, &loadErr)) {
    if (err) *err = loadErr;
    return false;
  }
  return loadSemanticPackage(source, out, err);
}

void registerLanguageNamePolicy(const std::string& language, const SemanticNamePolicy& policy) {
  language_name_policy_registry()[language] = policy;
}

const SemanticNamePolicy* findLanguageNamePolicy(const std::string& language) {
  auto it = language_name_policy_registry().find(language);
  if (it == language_name_policy_registry().end()) return nullptr;
  return &it->second;
}

} // namespace bucle::sem
