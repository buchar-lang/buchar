// =============================================
// File: include\bucle\sem\package.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_SEM_PACKAGE_HPP
#define BUCLE_SEM_PACKAGE_HPP

#include <string>
#include <vector>

#include <nlohmann/json.hpp>

namespace bucle::sem {

struct SemanticNamePolicy {
  bool caseSensitive = true;
  std::string canonicalization = "ascii";
  // Language-specific names for the abstract literal type categories produced
  // by impl_sem_infer_number_type_and_const. Defaults to the neutral category
  // names ("integer", "real") which happen to be PASCALLI's actual type names.
  // Each language that uses different concrete names (e.g. BUCHAR: "int"/"float")
  // registers its own values here so literals are stamped with the right name
  // from the start — no name-mismatch patching needed downstream.
  std::string literalIntTypeName  = "integer";
  std::string literalRealTypeName = "real";
};

struct SemanticOperand {
  std::string kind;
  nlohmann::json raw = nlohmann::json::object();
};

struct SemanticDeferredChildFields {
  std::string nodeType;
  std::vector<std::string> fields;
};

struct SemanticInstruction {
  std::string op;
  nlohmann::json args = nlohmann::json::object();
};

struct SemanticRule {
  std::string name;
  nlohmann::json match = nlohmann::json::object();
  std::vector<SemanticInstruction> steps;
  std::string control = "continue";
};

struct SemanticTraversal {
  std::string strategy;
  std::string order;
  std::vector<SemanticOperand> roots;
  bool visitChildren = true;
  std::vector<SemanticDeferredChildFields> deferChildFieldsUntilAfterProcess;
  // Child fields queued when their parent is reached and walked only after the
  // whole tree has been walked, first queued first; a queued walk may queue
  // more. Postorder only. A node type may appear in one deferral list only.
  std::vector<SemanticDeferredChildFields> deferChildFieldsUntilAfterWalk;
};

struct SemanticPass {
  std::string name;
  std::string kind;
  std::vector<std::string> requires;
  std::vector<std::string> reads;
  std::vector<std::string> writes;
  SemanticTraversal traversal;
  std::vector<SemanticRule> rules;
  nlohmann::json postconditions = nlohmann::json::array();
};

struct SemanticBridgePass {
  std::string name;
  std::string phase = "pre-package";
  std::vector<std::string> preserveContextFields;
};

struct SemanticPackage {
  std::string language;
  int contractVersion = 0;
  std::string cppNamespace;
  std::string generatedOutRoot;
  SemanticNamePolicy namePolicy;
  std::vector<std::string> builtinTypes;
  nlohmann::json tables = nlohmann::json::object();
  nlohmann::json hooks = nlohmann::json::object();
  std::vector<SemanticBridgePass> bridgePasses;
  std::vector<SemanticPass> passes;
  nlohmann::json raw = nlohmann::json::object();
};

bool loadSemanticPackage(const nlohmann::json& source,
                         SemanticPackage& out,
                         std::string* err);

bool loadSemanticPackageFromFile(const std::string& path,
                                 SemanticPackage& out,
                                 std::string* err);

// Registry of each language's compiled-in name policy, keyed by language key.
// Hardcoded-mode pipelines read this instead of loading the JSON contract at
// runtime, so that hardcoded compilation has no semantic-contract I/O dependency.
// Languages register their policy (sourced from their generated SemanticPackage,
// the single source of truth) during language initialization.
void registerLanguageNamePolicy(const std::string& language, const SemanticNamePolicy& policy);
const SemanticNamePolicy* findLanguageNamePolicy(const std::string& language);

} // namespace bucle::sem

#endif // BUCLE_SEM_PACKAGE_HPP
