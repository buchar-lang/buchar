// =============================================
// File: src\core\cppgen\emit_sem_passes.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/gen/emit_sem_passes.hpp>

#include "embedded_templates.hpp"
#include <bucle/gen/gen_common.hpp>
#include <bucle/gen/tpl_render.hpp>

#include <bucle/util/fs_utils.hpp>

#include <algorithm>
#include <cctype>
#include <cstdlib>
#include <filesystem>
#include <fstream>
#include <iostream>
#include <sstream>
#include <string>
#include <vector>

namespace fs = std::filesystem;

namespace bucle::cppgen::semgen {
namespace {

std::string windows_rel(const fs::path& p) {
  std::string s = p.generic_string();
  std::replace(s.begin(), s.end(), '/', '\\');
  return s;
}

std::string pascal_case(const std::string& text) {
  std::string out;
  bool up = true;
  for (const unsigned char ch : text) {
    if (!std::isalnum(ch)) { up = true; continue; }
    out.push_back(up ? static_cast<char>(std::toupper(ch))
                     : static_cast<char>(std::tolower(ch)));
    up = false;
  }
  return out;
}

std::string language_prefix(const std::string& language) {
  return pascal_case(language);
}

std::string pass_class_name(const std::string& language, const std::string& passName) {
  return language_prefix(language) + pascal_case(passName) + "AST";
}

// Identifier-safe name for a pass (used as C++ function name prefix).
std::string pass_fn_id(const std::string& language, const std::string& passName) {
  std::string result = language + "_" + passName;
  for (char& c : result) {
    if (!std::isalnum(static_cast<unsigned char>(c))) c = '_';
  }
  return result;
}

std::string package_header_rel_path(const ::bucle::sem::SemanticPackage& package) {
  return "languages\\" + package.language + "\\sem\\include\\bucle\\langs\\" +
         package.language + "\\sem\\package.hpp";
}

std::string passes_header_rel_path(const ::bucle::sem::SemanticPackage& package) {
  return "languages\\" + package.language + "\\sem\\include\\bucle\\langs\\" +
         package.language + "\\sem\\passes.hpp";
}

std::string package_source_rel_path(const ::bucle::sem::SemanticPackage& package) {
  return "languages\\" + package.language + "\\sem\\src\\package.cpp";
}

std::string passes_source_rel_path(const ::bucle::sem::SemanticPackage& package) {
  return "languages\\" + package.language + "\\sem\\src\\passes.cpp";
}

bool write_text_file(const fs::path& path, const std::string& body, std::string* err) {
  std::string fsErr;
  if (!::bucle::cli::fsutil::ensure_parent_dir(path, &fsErr)) {
    if (err) *err = fsErr;
    return false;
  }
  std::ofstream out(path, std::ios::binary | std::ios::trunc);
  if (!out) {
    if (err) *err = "Cannot open output file: " + path.string();
    return false;
  }
  out << body;
  if (!out) {
    if (err) *err = "Failed to write output file: " + path.string();
    return false;
  }
  return true;
}

std::string json_expr(const nlohmann::json& value) {
  return "::nlohmann::json::parse(" + ::bucle::gen::cxx_string_literal(value.dump()) + ")";
}

// ---- Package header / source emitters (unchanged) ----

std::string emit_package_header(const ::bucle::sem::SemanticPackage& package,
                                const SemEmitOptions& opt,
                                const std::string& relPath) {
  std::ostringstream os;
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER,
         {{"FILE_PATH", relPath}, {"ACRONYM", opt.acronym}});
  const std::string guard = ::bucle::gen::make_guard(relPath);
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_OPEN, {{"GUARD", guard}});
  os << "#include <bucle/compiler/sem/package.hpp>\n\n";
  os << "namespace " << package.cppNamespace << " {\n\n";
  os << "const ::bucle::sem::SemanticPackage& get_" << package.language << "_semantic_package();\n\n";
  os << "} // namespace " << package.cppNamespace << "\n\n";
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_CLOSE, {{"GUARD", guard}});
  return os.str();
}

std::string emit_vector_string(const std::vector<std::string>& values) {
  std::ostringstream os;
  os << "{";
  for (std::size_t i = 0; i < values.size(); ++i) {
    if (i != 0) os << ", ";
    os << ::bucle::gen::cxx_string_literal(values[i]);
  }
  os << "}";
  return os.str();
}

std::string emit_package_source(const ::bucle::sem::SemanticPackage& package,
                                const SemEmitOptions& opt,
                                const std::string& relPath) {
  std::ostringstream os;
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER,
         {{"FILE_PATH", relPath}, {"ACRONYM", opt.acronym}});
  os << "#include <bucle/langs/" << package.language << "/sem/package.hpp>\n\n";
  os << "#include <utility>\n\n";
  os << "#include <nlohmann/json.hpp>\n\n";
  os << "namespace " << package.cppNamespace << " {\n";
  os << "namespace {\n\n";
  os << "::bucle::sem::SemanticPackage build_package() {\n";
  os << "  ::bucle::sem::SemanticPackage package;\n";
  os << "  package.language = " << ::bucle::gen::cxx_string_literal(package.language) << ";\n";
  os << "  package.contractVersion = " << package.contractVersion << ";\n";
  os << "  package.cppNamespace = " << ::bucle::gen::cxx_string_literal(package.cppNamespace) << ";\n";
  os << "  package.generatedOutRoot = " << ::bucle::gen::cxx_string_literal(package.generatedOutRoot) << ";\n";
  os << "  package.namePolicy.caseSensitive = " << (package.namePolicy.caseSensitive ? "true" : "false") << ";\n";
  os << "  package.namePolicy.canonicalization = "
     << ::bucle::gen::cxx_string_literal(package.namePolicy.canonicalization) << ";\n";
  os << "  package.builtinTypes = " << emit_vector_string(package.builtinTypes) << ";\n";
  os << "  package.tables = " << json_expr(package.tables) << ";\n";
  os << "  package.hooks = " << json_expr(package.hooks) << ";\n";
  os << "  package.raw = " << json_expr(package.raw) << ";\n\n";

  for (const auto& pass : package.passes) {
    os << "  {\n";
    os << "    ::bucle::sem::SemanticPass pass;\n";
    os << "    pass.name = " << ::bucle::gen::cxx_string_literal(pass.name) << ";\n";
    os << "    pass.kind = " << ::bucle::gen::cxx_string_literal(pass.kind) << ";\n";
    os << "    pass.requires = " << emit_vector_string(pass.requires) << ";\n";
    os << "    pass.reads = " << emit_vector_string(pass.reads) << ";\n";
    os << "    pass.writes = " << emit_vector_string(pass.writes) << ";\n";
    os << "    pass.traversal.strategy = " << ::bucle::gen::cxx_string_literal(pass.traversal.strategy) << ";\n";
    os << "    pass.traversal.order = " << ::bucle::gen::cxx_string_literal(pass.traversal.order) << ";\n";
    os << "    pass.traversal.visitChildren = "
       << (pass.traversal.visitChildren ? "true" : "false") << ";\n";
    for (const auto& entry : pass.traversal.deferChildFieldsUntilAfterProcess) {
      os << "    {\n";
      os << "      ::bucle::sem::SemanticDeferredChildFields entry;\n";
      os << "      entry.nodeType = " << ::bucle::gen::cxx_string_literal(entry.nodeType) << ";\n";
      os << "      entry.fields = " << emit_vector_string(entry.fields) << ";\n";
      os << "      pass.traversal.deferChildFieldsUntilAfterProcess.push_back(std::move(entry));\n";
      os << "    }\n";
    }
    for (const auto& entry : pass.traversal.deferChildFieldsUntilAfterWalk) {
      os << "    {\n";
      os << "      ::bucle::sem::SemanticDeferredChildFields entry;\n";
      os << "      entry.nodeType = " << ::bucle::gen::cxx_string_literal(entry.nodeType) << ";\n";
      os << "      entry.fields = " << emit_vector_string(entry.fields) << ";\n";
      os << "      pass.traversal.deferChildFieldsUntilAfterWalk.push_back(std::move(entry));\n";
      os << "    }\n";
    }
    for (const auto& root : pass.traversal.roots) {
      os << "    {\n";
      os << "      ::bucle::sem::SemanticOperand operand;\n";
      os << "      operand.kind = " << ::bucle::gen::cxx_string_literal(root.kind) << ";\n";
      os << "      operand.raw = " << json_expr(root.raw) << ";\n";
      os << "      pass.traversal.roots.push_back(std::move(operand));\n";
      os << "    }\n";
    }
    for (const auto& rule : pass.rules) {
      os << "    {\n";
      os << "      ::bucle::sem::SemanticRule rule;\n";
      os << "      rule.name = " << ::bucle::gen::cxx_string_literal(rule.name) << ";\n";
      os << "      rule.match = " << json_expr(rule.match) << ";\n";
      os << "      rule.control = " << ::bucle::gen::cxx_string_literal(rule.control) << ";\n";
      for (const auto& step : rule.steps) {
        os << "      {\n";
        os << "        ::bucle::sem::SemanticInstruction step;\n";
        os << "        step.op = " << ::bucle::gen::cxx_string_literal(step.op) << ";\n";
        os << "        step.args = " << json_expr(step.args) << ";\n";
        os << "        rule.steps.push_back(std::move(step));\n";
        os << "      }\n";
      }
      os << "      pass.rules.push_back(std::move(rule));\n";
      os << "    }\n";
    }
    os << "    pass.postconditions = " << json_expr(pass.postconditions) << ";\n";
    os << "    package.passes.push_back(std::move(pass));\n";
    os << "  }\n\n";
  }

  os << "  return package;\n";
  os << "}\n\n";
  os << "} // namespace\n\n";
  os << "const ::bucle::sem::SemanticPackage& get_" << package.language << "_semantic_package() {\n";
  os << "  static const ::bucle::sem::SemanticPackage package = build_package();\n";
  os << "  return package;\n";
  os << "}\n\n";
  os << "} // namespace " << package.cppNamespace << "\n";
  return os.str();
}

std::string emit_passes_header(const ::bucle::sem::SemanticPackage& package,
                               const SemEmitOptions& opt,
                               const std::string& relPath) {
  std::ostringstream os;
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER,
         {{"FILE_PATH", relPath}, {"ACRONYM", opt.acronym}});
  const std::string guard = ::bucle::gen::make_guard(relPath);
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_OPEN, {{"GUARD", guard}});
  os << "namespace " << package.cppNamespace << " {\n\n";
  os << "void register_" << package.language << "_semantic_passes();\n\n";
  os << "} // namespace " << package.cppNamespace << "\n\n";
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_CLOSE, {{"GUARD", guard}});
  return os.str();
}

// ================================================================
// Transpiling emit_passes_source — generates compiled-in pass bodies
// with no call to executeSemanticPassOrder (the interpreter).
// ================================================================

using Json = nlohmann::json;

// --- Operand/expression generators ---

// Resolve a JSON scope operand to a C++ expression.
std::string emit_scope_expr(const Json& operand) {
  if (!operand.is_object()) return "nullptr";
  const std::string kind = operand.value("kind", "");
  if (kind == "literal") {
    if (operand.contains("value") && operand["value"].is_null()) return "nullptr";
    return "nullptr";
  }
  if (kind == "enclosingScope") return "encl";
  if (kind == "fact") {
    const std::string table = operand.value("table", "");
    if (table == "owningScope") return "own_scope(sem, &node)";
  }
  return "nullptr";
}

// Resolve a JSON node operand to a C++ expression (pointer to node).
std::string emit_node_expr(const Json& operand) {
  if (!operand.is_object()) return "nullptr";
  const std::string kind = operand.value("kind", "");
  if (kind == "currentNode") return "&node";
  if (kind == "field")
    return "cfield(node, " + ::bucle::gen::cxx_string_literal(operand.value("name", "")) + ")";
  return "nullptr";
}

// Emit a C++ boolean expression testing whether a sem fact is bound.
std::string emit_fact_check(const Json& fact) {
  if (!fact.is_object() || fact.value("kind", "") != "fact") return "false";
  const std::string table = fact.value("table", "");
  // All current uses have "node": currentNode
  if (table == "resolvedSymbol") return "sem.resolvedSymbol.count(&node) > 0";
  if (table == "owningScope")    return "sem.owningScope.count(&node) > 0";
  if (table == "resolvedType")   return "sem.resolvedType.count(&node) > 0";
  if (table == "constValue")     return "sem.constValue.count(&node) > 0";
  if (table == "resolvedCall")   return "sem.resolvedCall.count(&node) > 0";
  if (table == "valueCategory")  return "sem.valueCategory.count(&node) > 0";
  return "false";
}

// Emit a single match predicate as a C++ boolean expression.
std::string emit_predicate_expr(const Json& pred) {
  if (!pred.is_object()) return "false";
  const std::string op = pred.value("op", "");
  const Json& args = pred.contains("args") ? pred["args"] : Json::object();
  if (op == "match_node_type")
    return "nmatch(node, " + ::bucle::gen::cxx_string_literal(args.value("nodeType", "")) + ")";
  if (op == "match_identifier_role")
    return "ident_role_eq(node, " + ::bucle::gen::cxx_string_literal(args.value("role", "")) + ")";
  if (op == "if_bound")
    return emit_fact_check(args.contains("fact") ? args["fact"] : Json{});
  if (op == "if_unbound")
    return "!(" + emit_fact_check(args.contains("fact") ? args["fact"] : Json{}) + ")";
  return "false /* unknown predicate: " + op + " */";
}

// Emit the combined match condition as a C++ boolean expression.
std::string emit_match_cond(const Json& match) {
  std::vector<std::string> parts;
  if (match.contains("all"))
    for (const auto& p : match["all"]) parts.push_back(emit_predicate_expr(p));
  if (match.contains("none"))
    for (const auto& p : match["none"]) parts.push_back("!(" + emit_predicate_expr(p) + ")");
  if (match.contains("any")) {
    std::string anyExpr = "(";
    bool first = true;
    for (const auto& p : match["any"]) {
      if (!first) anyExpr += " || ";
      anyExpr += emit_predicate_expr(p);
      first = false;
    }
    anyExpr += ")";
    if (!first) parts.push_back(anyExpr);
  }
  if (parts.empty()) return "true";
  std::string result;
  for (std::size_t i = 0; i < parts.size(); ++i) {
    if (i) result += " && ";
    result += parts[i];
  }
  return result;
}

// Map symbolKind string to the SymbolKind enum expression.
std::string emit_symbol_kind(const std::string& kind) {
  if (kind == "Procedure") return "::bucle::sem::SymbolKind::Procedure";
  if (kind == "Function")  return "::bucle::sem::SymbolKind::Function";
  if (kind == "Parameter") return "::bucle::sem::SymbolKind::Parameter";
  if (kind == "Variable")  return "::bucle::sem::SymbolKind::Variable";
  if (kind == "Constant")  return "::bucle::sem::SymbolKind::Constant";
  if (kind == "Label")     return "::bucle::sem::SymbolKind::Label";
  if (kind == "TypeName")  return "::bucle::sem::SymbolKind::TypeName";
  return "::bucle::sem::SymbolKind::Variable";
}

// Map scopeKind string to the ScopeKind enum expression.
std::string emit_scope_kind(const std::string& kind) {
  if (kind == "Global")      return "::bucle::sem::ScopeKind::Global";
  if (kind == "Unit")        return "::bucle::sem::ScopeKind::Unit";
  if (kind == "Routine")     return "::bucle::sem::ScopeKind::Routine";
  if (kind == "Block")       return "::bucle::sem::ScopeKind::Block";
  if (kind == "Loop")        return "::bucle::sem::ScopeKind::Loop";
  if (kind == "Conditional") return "::bucle::sem::ScopeKind::Conditional";
  if (kind == "Type")        return "::bucle::sem::ScopeKind::Type";
  if (kind == "Using")       return "::bucle::sem::ScopeKind::Using";
  if (kind == "Rebase")      return "::bucle::sem::ScopeKind::Rebase";
  if (kind == "Show")        return "::bucle::sem::ScopeKind::Show";
  return "::bucle::sem::ScopeKind::Block";
}

// Extract a literal-bool value from a JSON operand { "kind": "literal", "value": bool }.
bool literal_bool(const Json& operand) {
  if (operand.is_boolean()) return operand.get<bool>();
  if (operand.is_object() && operand.contains("value") && operand["value"].is_boolean())
    return operand["value"].get<bool>();
  return false;
}

// --- Step body emitter ---
// Emits a single call to the corresponding shared impl_sem_* function.
// Opcode-specific field names and enum values are resolved from JSON at
// gen-time and baked into the generated call as compile-time literals.
void emit_step_body(std::ostringstream& os, const ::bucle::sem::SemanticInstruction& step) {
  const std::string& op = step.op;
  const Json& args = step.args;
  const std::string I  = "      ";           // indent inside rule if-block
  const std::string NS = "::bucle::sem::ops::"; // impl namespace

  if (op == "create_scope") {
    const std::string scopeKind = (args.contains("scopeKind") && args["scopeKind"].is_object())
                                    ? args["scopeKind"].value("value", "Block") : "Block";
    const std::string parentExpr = emit_scope_expr(
        args.contains("parentScope") ? args["parentScope"] : Json{});
    os << I << NS << "impl_sem_create_scope(_s, "
       << emit_scope_kind(scopeKind) << ", " << parentExpr << ");\n";
    return;
  }

  if (op == "set_owning_scope") {
    os << I << NS << "impl_sem_set_owning_scope(_s);\n";
    return;
  }

  if (op == "create_child_block_scope") {
    const std::string childField = (args.contains("childField") && args["childField"].is_object())
                                     ? args["childField"].value("value", "") : "";
    os << I << NS << "impl_sem_create_child_block_scope(_s, \"" << childField << "\");\n";
    return;
  }

  if (op == "declare_symbol") {
    const std::string kindStr = (args.contains("symbolKind") && args["symbolKind"].is_object())
                                  ? args["symbolKind"].value("value", "Variable") : "Variable";
    const std::string nameField = (args.contains("name") && args["name"].is_object())
                                    ? args["name"].value("name", "") : "";
    const bool record = args.contains("recordDeclIdentifier")
                        && literal_bool(args["recordDeclIdentifier"]);
    const std::string scopeExpr = emit_scope_expr(
        args.contains("scope") ? args["scope"] : Json{});
    // Optional mutable override: emit a local bool + pointer arg when "mutable" is present.
    const bool hasMutableOverride = args.contains("mutable") && args["mutable"].is_object()
                                    && args["mutable"].value("kind", "") == "literal";
    if (hasMutableOverride) {
      const bool mutVal = args["mutable"].value("value", true);
      os << I << "{ static constexpr bool kMut_" << nameField << " = " << (mutVal ? "true" : "false") << ";\n";
      os << I << NS << "impl_sem_declare_symbol(_s, "
         << ::bucle::gen::cxx_string_literal(nameField) << ", " << emit_symbol_kind(kindStr)
         << ", " << scopeExpr << ", " << (record ? "true" : "false")
         << ", &kMut_" << nameField << "); }\n";
    } else {
      os << I << NS << "impl_sem_declare_symbol(_s, "
         << ::bucle::gen::cxx_string_literal(nameField) << ", " << emit_symbol_kind(kindStr)
         << ", " << scopeExpr << ", " << (record ? "true" : "false") << ");\n";
    }
    return;
  }

  if (op == "declare_symbols_from_sequence") {
    const std::string kindStr = (args.contains("symbolKind") && args["symbolKind"].is_object())
                                  ? args["symbolKind"].value("value", "Variable") : "Variable";
    const std::string namesField = (args.contains("names") && args["names"].is_object())
                                     ? args["names"].value("name", "") : "";
    const bool record = args.contains("recordDeclIdentifiers")
                        && literal_bool(args["recordDeclIdentifiers"]);
    const std::string scopeExpr = emit_scope_expr(
        args.contains("scope") ? args["scope"] : Json{});
    os << I << NS << "impl_sem_declare_symbols_from_sequence(_s, "
       << ::bucle::gen::cxx_string_literal(namesField) << ", " << emit_symbol_kind(kindStr)
       << ", " << scopeExpr << ", " << (record ? "true" : "false") << ");\n";
    return;
  }

  if (op == "bind_identifier") {
    const std::string scopeExpr = emit_scope_expr(
        args.contains("scope") ? args["scope"] : Json{});
    os << I << NS << "impl_sem_bind_identifier(_s, " << scopeExpr << ");\n";
    return;
  }

  if (op == "bind_builtin") {
    const std::string calleeField = (args.contains("callee") && args["callee"].is_object())
                                      ? args["callee"].value("name", "") : "";
    const bool onlyIfNo = args.contains("onlyIfNoResolvedSymbol")
                          && literal_bool(args["onlyIfNoResolvedSymbol"]);
    os << I << NS << "impl_sem_bind_builtin(_s, "
       << ::bucle::gen::cxx_string_literal(calleeField) << ", " << (onlyIfNo ? "true" : "false") << ");\n";
    return;
  }

  if (op == "set_type") {
    const std::string typeName = (args.contains("value") && args["value"].is_object())
                                   ? args["value"].value("name", "error") : "error";
    os << I << NS << "impl_sem_set_type(_s, " << ::bucle::gen::cxx_string_literal(typeName) << ");\n";
    return;
  }

  if (op == "set_type_from_symbol") {
    const std::string symField = (args.contains("symbol") && args["symbol"].is_object())
                                   ? args["symbol"].value("name", "") : "";
    os << I << NS << "impl_sem_set_type_from_symbol(_s, " << ::bucle::gen::cxx_string_literal(symField) << ");\n";
    return;
  }

  if (op == "set_type_from_scalar_field") {
    os << I << NS << "impl_sem_set_type_from_scalar_field(_s, "
       << ::bucle::gen::cxx_string_literal(args.value("field", "")) << ");\n";
    return;
  }

  if (op == "set_value_category") {
    std::string catStr = "RValue";
    if (args.contains("value") && args["value"].is_object())
      catStr = args["value"].value("value", "RValue");
    std::string catEnum;
    if (catStr == "LValue")       catEnum = "::bucle::sem::ValueCategory::LValue";
    else if (catStr == "Invalid") catEnum = "::bucle::sem::ValueCategory::Invalid";
    else                          catEnum = "::bucle::sem::ValueCategory::RValue";
    os << I << NS << "impl_sem_set_value_category(_s, " << catEnum << ");\n";
    return;
  }

  if (op == "set_const_literal") {
    const std::string constKind = (args.contains("constKind") && args["constKind"].is_object())
                                    ? args["constKind"].value("value", "") : "";
    const std::string valField  = (args.contains("value") && args["value"].is_object())
                                    ? args["value"].value("name", "") : "";
    std::string kindEnum;
    if (constKind == "String")      kindEnum = "::bucle::sem::ConstValue::Kind::String";
    else if (constKind == "Bool")   kindEnum = "::bucle::sem::ConstValue::Kind::Bool";
    else if (constKind == "Real")   kindEnum = "::bucle::sem::ConstValue::Kind::Real";
    else                            kindEnum = "::bucle::sem::ConstValue::Kind::Int";
    os << I << NS << "impl_sem_set_const_literal(_s, " << kindEnum << ", "
       << ::bucle::gen::cxx_string_literal(valField) << ");\n";
    return;
  }

  if (op == "infer_number_type_and_const") {
    os << I << NS << "impl_sem_infer_number_type_and_const(_s, "
       << ::bucle::gen::cxx_string_literal(args.value("valueField", "value")) << ");\n";
    return;
  }

  if (op == "set_type_and_category_from_symbol") {
    const std::string callRole = args.value("callRole", "");
    os << I << NS << "impl_sem_set_type_and_category_from_symbol(_s";
    if (!callRole.empty())
      os << ", " << ::bucle::gen::cxx_string_literal(args.value("roleField", "")) << ", "
         << ::bucle::gen::cxx_string_literal(callRole);
    os << ");\n";
    return;
  }

  if (op == "propagate_child_type_to_declaration") {
    os << I << NS << "impl_sem_propagate_child_type_to_declaration(_s, "
       << ::bucle::gen::cxx_string_literal(args.value("typeChildField", "")) << ", "
       << ::bucle::gen::cxx_string_literal(args.value("identifiersField", "")) << ");\n";
    return;
  }

  if (op == "propagate_const_value") {
    os << I << NS << "impl_sem_propagate_const_value(_s, "
       << ::bucle::gen::cxx_string_literal(args.value("identField", "")) << ", "
       << ::bucle::gen::cxx_string_literal(args.value("valueChildField", "")) << ");\n";
    return;
  }

  if (op == "build_routine_type") {
    os << I << NS << "impl_sem_build_routine_type(_s, "
       << ::bucle::gen::cxx_string_literal(args.value("routineKind", "Procedure")) << ", "
       << ::bucle::gen::cxx_string_literal(args.value("parametersField", "")) << ", "
       << ::bucle::gen::cxx_string_literal(args.value("paramBlockItemsField", "")) << ", "
       << ::bucle::gen::cxx_string_literal(args.value("paramItemIdentifiersField", "")) << ", "
       << ::bucle::gen::cxx_string_literal(args.value("identField", "")) << ", "
       << ::bucle::gen::cxx_string_literal(args.value("returnTypeField", "")) << ");\n";
    return;
  }

  if (op == "set_type_from_callee_return_type") {
    os << I << NS << "impl_sem_set_type_from_callee_return_type(_s, "
       << ::bucle::gen::cxx_string_literal(args.value("calleeField", "")) << ");\n";
    return;
  }

  if (op == "apply_unary_operator_typing") {
    const std::string opFld   = (args.contains("operatorField") && args["operatorField"].is_object())
                                  ? args["operatorField"].value("name", "") : "";
    const std::string opndFld = (args.contains("operand") && args["operand"].is_object())
                                  ? args["operand"].value("name", "") : "";
    const std::string tblName = (args.contains("table") && args["table"].is_object())
                                  ? args["table"].value("name", "") : "";
    os << I << NS << "impl_sem_apply_unary_operator_typing(_s, "
       << ::bucle::gen::cxx_string_literal(opFld) << ", " << ::bucle::gen::cxx_string_literal(opndFld)
       << ", " << ::bucle::gen::cxx_string_literal(tblName) << ");\n";
    return;
  }

  if (op == "apply_binary_operator_typing") {
    const std::string opFld   = (args.contains("operatorField") && args["operatorField"].is_object())
                                  ? args["operatorField"].value("name", "") : "";
    const std::string lhsFld  = (args.contains("lhs") && args["lhs"].is_object())
                                  ? args["lhs"].value("name", "") : "";
    const std::string rhsFld  = (args.contains("rhs") && args["rhs"].is_object())
                                  ? args["rhs"].value("name", "") : "";
    const std::string tblName = (args.contains("table") && args["table"].is_object())
                                  ? args["table"].value("name", "") : "";
    os << I << NS << "impl_sem_apply_binary_operator_typing(_s, "
       << ::bucle::gen::cxx_string_literal(opFld) << ", " << ::bucle::gen::cxx_string_literal(lhsFld)
       << ", " << ::bucle::gen::cxx_string_literal(rhsFld) << ", " << ::bucle::gen::cxx_string_literal(tblName) << ");\n";
    return;
  }

  if (op == "bind_builtin_identifier") {
    os << I << NS << "impl_sem_bind_builtin_identifier(_s, "
       << ::bucle::gen::cxx_string_literal(args.value("table", "")) << ");\n";
    return;
  }

  if (op == "set_type_from_builtin_call_table") {
    os << I << NS << "impl_sem_set_type_from_builtin_call_table(_s, "
       << ::bucle::gen::cxx_string_literal(args.value("table", "")) << ", "
       << ::bucle::gen::cxx_string_literal(args.value("argumentsField", "")) << ");\n";
    return;
  }

  if (op == "resolve_array_type_spec") {
    os << I << NS << "impl_sem_resolve_array_type_spec(_s, "
       << ::bucle::gen::cxx_string_literal(args.value("lowField",  "")) << ", "
       << ::bucle::gen::cxx_string_literal(args.value("highField", "")) << ", "
       << ::bucle::gen::cxx_string_literal(args.value("elementTypeField", "")) << ");\n";
    return;
  }

  if (op == "resolve_array_access_type") {
    os << I << NS << "impl_sem_resolve_array_access_type(_s, "
       << ::bucle::gen::cxx_string_literal(args.value("arrayVarField", "")) << ", "
       << ::bucle::gen::cxx_string_literal(args.value("roleField", "role")) << ", "
       << ::bucle::gen::cxx_string_literal(args.value("indexField", ""));
    const std::string recordVarField = args.value("recordVarField", "");
    if (args.value("callFunctionBase", false) || !recordVarField.empty())
      os << ", " << (args.value("callFunctionBase", false) ? "true" : "false");
    if (!recordVarField.empty())
      os << ", " << ::bucle::gen::cxx_string_literal(recordVarField);
    os << ");\n";
    return;
  }

  if (op == "declare_enum_values") {
    os << I << NS << "impl_sem_declare_enum_values(_s, "
       << ::bucle::gen::cxx_string_literal(args.value("valuesField", "VALUES")) << ");\n";
    return;
  }

  if (op == "resolve_enum_type_spec") {
    os << I << NS << "impl_sem_resolve_enum_type_spec(_s, "
       << ::bucle::gen::cxx_string_literal(args.value("valuesField", "VALUES")) << ");\n";
    return;
  }

  if (op == "resolve_subrange_type_spec") {
    os << I << NS << "impl_sem_resolve_subrange_type_spec(_s, "
       << ::bucle::gen::cxx_string_literal(args.value("lowField",  "LOW")) << ", "
       << ::bucle::gen::cxx_string_literal(args.value("highField", "HIGH")) << ");\n";
    return;
  }

  if (op == "resolve_record_type_spec") {
    os << I << NS << "impl_sem_resolve_record_type_spec(_s, "
       << ::bucle::gen::cxx_string_literal(args.value("fieldsField", "FIELDS")) << ");\n";
    return;
  }

  if (op == "resolve_field_access_type") {
    os << I << NS << "impl_sem_resolve_field_access_type(_s, "
       << ::bucle::gen::cxx_string_literal(args.value("recordVarField", "RECORD_VAR")) << ", "
       << ::bucle::gen::cxx_string_literal(args.value("fieldNameField", "FIELD_NAME")) << ", "
       << ::bucle::gen::cxx_string_literal(args.value("roleField", "role"));
    const std::string arrayVarField = args.value("arrayVarField", "");
    if (args.value("callFunctionBase", false) || !arrayVarField.empty())
      os << ", " << (args.value("callFunctionBase", false) ? "true" : "false");
    if (!arrayVarField.empty())
      os << ", " << ::bucle::gen::cxx_string_literal(arrayVarField);
    os << ");\n";
    return;
  }

  if (op == "resolve_pointer_type_spec") {
    os << I << NS << "impl_sem_resolve_pointer_type_spec(_s, "
       << ::bucle::gen::cxx_string_literal(args.value("elementField", "ELEMENT_TYPE")) << ");\n";
    return;
  }

  if (op == "resolve_deref_type") {
    os << I << NS << "impl_sem_resolve_deref_type(_s, "
       << ::bucle::gen::cxx_string_literal(args.value("ptrField",  "POINTER")) << ", "
       << ::bucle::gen::cxx_string_literal(args.value("roleField", "role"));
    if (args.value("callFunctionBase", false))
      os << ", true";
    os << ");\n";
    return;
  }

  if (op == "resolve_address_of_type") {
    os << I << NS << "impl_sem_resolve_address_of_type(_s, "
       << ::bucle::gen::cxx_string_literal(args.value("varField", "VARIABLE")) << ");\n";
    return;
  }

  if (op == "resolve_nil_literal_type") {
    os << I << NS << "impl_sem_resolve_nil_literal_type(_s);\n";
    return;
  }

  if (op == "resolve_new_stmt") {
    os << I << NS << "impl_sem_resolve_new_stmt(_s, "
       << ::bucle::gen::cxx_string_literal(args.value("ptrVarField", "POINTER_VAR")) << ");\n";
    return;
  }

  if (op == "resolve_dispose_stmt") {
    os << I << NS << "impl_sem_resolve_dispose_stmt(_s, "
       << ::bucle::gen::cxx_string_literal(args.value("ptrVarField", "POINTER_VAR")) << ");\n";
    return;
  }

  if (op == "validate_call_arguments") {
    os << I << NS << "impl_sem_validate_call_arguments(_s, "
       << ::bucle::gen::cxx_string_literal(args.value("calleeField",       "")) << ", "
       << ::bucle::gen::cxx_string_literal(args.value("argumentsField",    "")) << ", "
       << ::bucle::gen::cxx_string_literal(args.value("argumentItemField", "ITEM")) << ", "
       << (args.value("allowNumericWidening", false) ? "true" : "false") << ", "
       << (args.value("diagnoseArity", false) ? "true" : "false") << ", "
       << ::bucle::gen::cxx_string_literal(args.value("elementBaseField", "")) << ", "
       << ::bucle::gen::cxx_string_literal(args.value("fieldBaseField",   "")) << ", "
       << ::bucle::gen::cxx_string_literal(args.value("dereferenceField", "")) << ");\n";
    return;
  }

  if (op == "validate_assignment_lhs") {
    const std::string elementBaseField = args.value("elementBaseField", "");
    const std::string fieldBaseField   = args.value("fieldBaseField", "");
    const std::string dereferenceField = args.value("dereferenceField", "");
    os << I << NS << "impl_sem_validate_assignment_lhs(_s, "
       << ::bucle::gen::cxx_string_literal(args.value("lhsField", ""));
    if (!elementBaseField.empty() || !fieldBaseField.empty() || !dereferenceField.empty())
      os << ", " << ::bucle::gen::cxx_string_literal(elementBaseField)
         << ", " << ::bucle::gen::cxx_string_literal(fieldBaseField)
         << ", " << ::bucle::gen::cxx_string_literal(dereferenceField);
    os << ");\n";
    return;
  }

  if (op == "validate_assignment_types") {
    os << I << NS << "impl_sem_validate_assignment_types(_s, "
       << ::bucle::gen::cxx_string_literal(args.value("lhsField", "")) << ", "
       << ::bucle::gen::cxx_string_literal(args.value("rhsField", "")) << ");\n";
    return;
  }

  if (op == "validate_callee_is_procedure") {
    os << I << NS << "impl_sem_validate_callee_is_procedure(_s, "
       << ::bucle::gen::cxx_string_literal(args.value("calleeField", "")) << ");\n";
    return;
  }

  if (op == "declare_type_alias") {
    os << I << NS << "impl_sem_declare_type_alias(_s, "
       << ::bucle::gen::cxx_string_literal(args.value("identField", "IDENT")) << ", "
       << ::bucle::gen::cxx_string_literal(args.value("typeField",  "TYPE"))  << ");\n";
    return;
  }

  if (op == "resolve_type_alias") {
    os << I << NS << "impl_sem_resolve_type_alias(_s, "
       << ::bucle::gen::cxx_string_literal(args.value("identField", "IDENT")) << ", "
       << ::bucle::gen::cxx_string_literal(args.value("typeField",  "TYPE"))  << ");\n";
    return;
  }

  if (op == "hook_call") {
    const std::string fn = args.value("fn", "");
    if (!fn.empty())
      os << I << fn << "(_s);\n";
    return;
  }

  if (op == "resolve_set_type_spec") {
    os << I << NS << "impl_sem_resolve_set_type_spec(_s, "
       << ::bucle::gen::cxx_string_literal(args.value("elementTypeField", "ELEMENT_TYPE")) << ");\n";
    return;
  }

  if (op == "resolve_set_element_range_type") {
    os << I << NS << "impl_sem_resolve_set_element_range_type(_s, "
       << ::bucle::gen::cxx_string_literal(args.value("lowField", "LOW")) << ");\n";
    return;
  }

  if (op == "resolve_set_literal_type") {
    os << I << NS << "impl_sem_resolve_set_literal_type(_s, "
       << ::bucle::gen::cxx_string_literal(args.value("elementsField", "ELEMENTS")) << ");\n";
    return;
  }

  std::cerr << "GEN: unhandled sem opcode '" << op << "'"
            << " — add handling to emit_sem_passes.cpp\n";
  std::exit(2);
}

// --- Shared helper block emitter ---
// Emits dispatch-level helpers used by match conditions and walk functions.
// Per-step helpers have moved to sem_ops.cpp; only 4 helpers remain here.
void emit_helper_block(std::ostringstream& os, const ::bucle::sem::SemanticPackage&) {
  os << ::bucle::gen::tpl::SEM_PASS_HELPERS;
}

// --- Pass process function emitter ---
// Generates the static process function that applies rules to a single node.
void emit_pass_process_fn(std::ostringstream& os,
                           const ::bucle::sem::SemanticPass& pass,
                           const ::bucle::sem::SemanticPackage& package) {
  const std::string fnId = pass_fn_id(package.language, pass.name);
  os << "static bool " << fnId << "_process(\n";
  os << "    const ::bucle::ast::BaseASTNode& node,\n";
  os << "    ::bucle::sem::Context& sem,\n";
  os << "    const ::bucle::sem::Scope* encl) {\n";
  os << "  const auto& pkg = get_" << package.language << "_semantic_package();\n";
  os << "  ::bucle::sem::SemOpState _s{pkg, sem, &node, encl};\n";
  os << "  (void)_s; (void)encl;\n";

  for (const auto& rule : pass.rules) {
    const std::string cond = emit_match_cond(rule.match);
    os << "  // rule: " << rule.name << "\n";
    os << "  if (" << cond << ") {\n";
    for (const auto& step : rule.steps)
      emit_step_body(os, step);
    if (rule.control == "break_node_rules")
      os << "      return true;\n"; // break — stop checking further rules
    os << "  }\n";
  }
  os << "  return true;\n";
  os << "}\n\n";
}

// --- Pass walk function emitter ---
// Generates the recursive walk (preorder or postorder) for a pass.
void emit_pass_walk_fn(std::ostringstream& os,
                        const ::bucle::sem::SemanticPass& pass,
                        const ::bucle::sem::SemanticPackage& package) {
  const std::string fnId = pass_fn_id(package.language, pass.name);
  const std::string order = pass.traversal.order.empty() ? "preorder" : pass.traversal.order;
  const bool preorder = (order != "postorder");
  // A pass that queues child fields for after the walk threads the queue
  // through every recursive call; every other pass keeps the plain signature.
  const bool queues = !preorder && !pass.traversal.deferChildFieldsUntilAfterWalk.empty();
  const std::string queueArg = queues ? ", _after" : "";

  os << "static bool " << fnId << "_walk(\n";
  os << "    const ::bucle::ast::BaseASTNode& node,\n";
  os << "    ::bucle::sem::Context& sem,\n";
  if (queues) {
    os << "    const ::bucle::sem::Scope* encl,\n";
    os << "    std::vector<std::pair<const ::bucle::ast::BaseASTNode*,\n";
    os << "                          const ::bucle::sem::Scope*>>& _after) {\n";
  } else {
    os << "    const ::bucle::sem::Scope* encl) {\n";
  }
  os << "  if (encl && sem.owningScope.find(&node) == sem.owningScope.end())\n";
  os << "    sem.owningScope[&node] = encl;\n";

  if (preorder) {
    os << "  if (!" << fnId << "_process(node, sem, encl)) return false;\n";
  }

  os << "  const ::bucle::sem::Scope* childScope = encl;\n";
  os << "  auto _scit = sem.owningScope.find(&node);\n";
  os << "  if (_scit != sem.owningScope.end()) childScope = _scit->second;\n";

  if (!preorder && !pass.traversal.deferChildFieldsUntilAfterProcess.empty()) {
    for (std::size_t i = 0; i < pass.traversal.deferChildFieldsUntilAfterProcess.size(); ++i) {
      const auto& entry = pass.traversal.deferChildFieldsUntilAfterProcess[i];
      os << "  if (nmatch(node, " << ::bucle::gen::cxx_string_literal(entry.nodeType) << ")) {\n";
      os << "    static const std::vector<std::string> _deferred_fields_" << i
         << " = " << emit_vector_string(entry.fields) << ";\n";
      os << "    std::vector<SemChildEdge> _edges;\n";
      os << "    collect_child_edges(node, _edges);\n";
      os << "    for (const auto& c : _edges)\n";
      os << "      if (c.node && !field_in_list(_deferred_fields_" << i << ", c.fieldName) && !"
         << fnId << "_walk(*c.node, sem, childScope" << queueArg << ")) return false;\n";
      os << "    if (!" << fnId << "_process(node, sem, encl)) return false;\n";
      os << "    for (const auto& c : _edges)\n";
      os << "      if (c.node && field_in_list(_deferred_fields_" << i << ", c.fieldName) && !"
         << fnId << "_walk(*c.node, sem, childScope" << queueArg << ")) return false;\n";
      os << "    return true;\n";
      os << "  }\n";
    }
  }

  if (queues) {
    for (std::size_t i = 0; i < pass.traversal.deferChildFieldsUntilAfterWalk.size(); ++i) {
      const auto& entry = pass.traversal.deferChildFieldsUntilAfterWalk[i];
      os << "  if (nmatch(node, " << ::bucle::gen::cxx_string_literal(entry.nodeType) << ")) {\n";
      os << "    static const std::vector<std::string> _after_walk_fields_" << i
         << " = " << emit_vector_string(entry.fields) << ";\n";
      os << "    std::vector<SemChildEdge> _edges;\n";
      os << "    collect_child_edges(node, _edges);\n";
      os << "    for (const auto& c : _edges) {\n";
      os << "      if (!c.node) continue;\n";
      os << "      if (field_in_list(_after_walk_fields_" << i << ", c.fieldName)) {\n";
      os << "        _after.emplace_back(c.node, childScope);\n";
      os << "        continue;\n";
      os << "      }\n";
      os << "      if (!" << fnId << "_walk(*c.node, sem, childScope, _after)) return false;\n";
      os << "    }\n";
      os << "    return " << fnId << "_process(node, sem, encl);\n";
      os << "  }\n";
    }
  }

  os << "  std::vector<const ::bucle::ast::BaseASTNode*> _ch;\n";
  os << "  collect_children(node, _ch);\n";
  os << "  for (const auto* c : _ch)\n";
  os << "    if (c && !" << fnId << "_walk(*c, sem, childScope" << queueArg << ")) return false;\n";

  if (!preorder) {
    os << "  if (!" << fnId << "_process(node, sem, encl)) return false;\n";
  }

  os << "  return true;\n";
  os << "}\n\n";
}

// --- Pass class emitter ---
void emit_pass_class(std::ostringstream& os,
                      const ::bucle::sem::SemanticPass& pass,
                      const ::bucle::sem::SemanticPackage& package) {
  const std::string className = pass_class_name(package.language, pass.name);
  const std::string fnId      = pass_fn_id(package.language, pass.name);

  os << "class " << className << " final : public ::bucle::passes::ASTPass {\n";
  os << "public:\n";
  os << "  const char* name() const override { return " << ::bucle::gen::cxx_string_literal(className) << "; }\n";
  os << "  bool run(::bucle::ast::BaseASTNode& root,\n";
  os << "           ::bucle::passes::ASTPassContext& ctx) override {\n";
  os << "    if (!ctx.sem) return true;\n";
  os << "    auto& sem = *ctx.sem;\n";
  os << "    sem.languageKey = " << ::bucle::gen::cxx_string_literal(package.language) << ";\n";
  os << "    const auto& pkg = get_" << package.language << "_semantic_package();\n";
  os << "    for (const auto& bt : pkg.builtinTypes)\n";
  os << "      ::bucle::sem::helpers::ensureBuiltinType(sem, bt);\n";
  if (pass.traversal.order == "postorder"
      && !pass.traversal.deferChildFieldsUntilAfterWalk.empty()) {
    // First queued, first walked; an entry may queue more, so index rather
    // than iterate, and copy the entry before the walk can reallocate.
    os << "    std::vector<std::pair<const ::bucle::ast::BaseASTNode*,\n";
    os << "                          const ::bucle::sem::Scope*>> _after;\n";
    os << "    if (!" << fnId << "_walk(root, sem, nullptr, _after)) return false;\n";
    os << "    for (std::size_t i = 0; i < _after.size(); ++i) {\n";
    os << "      const auto entry = _after[i];\n";
    os << "      if (!" << fnId << "_walk(*entry.first, sem, entry.second, _after)) return false;\n";
    os << "    }\n";
    os << "    return true;\n";
  } else {
    os << "    return " << fnId << "_walk(root, sem, nullptr);\n";
  }
  os << "  }\n";
  os << "};\n\n";
}

// --- Top-level passes source emitter (replaces interpreter-based approach) ---
std::string emit_passes_source(const ::bucle::sem::SemanticPackage& package,
                               const SemEmitOptions& opt,
                               const std::string& relPath) {
  std::ostringstream os;
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER,
         {{"FILE_PATH", relPath}, {"ACRONYM", opt.acronym}});

  os << "#include <bucle/langs/" << package.language << "/sem/package.hpp>\n";
  os << "#include <bucle/langs/" << package.language << "/sem/passes.hpp>\n";
  os << "#include <bucle/langs/" << package.language << "/sem/json_hooks.hpp>\n\n";
  os << "#include <bucle/compiler/sem/ops/sem_ops.hpp>\n";
  os << "#include <bucle/compiler/sem/passes/ast_pass.hpp>\n";
  os << "#include <bucle/compiler/sem/passes/registry.hpp>\n";
  os << "#include <bucle/compiler/sem/helpers.hpp>\n";
  os << "#include <bucle/compiler/sem/names.hpp>\n";
  os << "#include <bucle/compiler/frontend/ast/ast_kernel.hpp>\n";
  os << "#include <bucle/compiler/frontend/ast/ast_node_factory.hpp>\n\n";
  os << "#include <cmath>\n";
  os << "#include <memory>\n";
  os << "#include <string>\n";
  os << "#include <unordered_set>\n";
  for (const auto& pass : package.passes) {
    if (pass.traversal.order != "postorder"
        || pass.traversal.deferChildFieldsUntilAfterWalk.empty())
      continue;
    os << "#include <utility>\n";
    break;
  }
  os << "#include <vector>\n\n";

  os << "namespace " << package.cppNamespace << " {\n";
  os << "namespace {\n\n";

  emit_helper_block(os, package);

  for (const auto& pass : package.passes) {
    emit_pass_process_fn(os, pass, package);
    emit_pass_walk_fn(os, pass, package);
  }

  for (const auto& pass : package.passes)
    emit_pass_class(os, pass, package);

  os << "} // namespace\n\n";

  os << "void register_" << package.language << "_semantic_passes() {\n";
  for (const auto& pass : package.passes) {
    const std::string className = pass_class_name(package.language, pass.name);
    os << "  ::bucle::passes::registerAstPassFactory(\n";
    os << "    " << ::bucle::gen::cxx_string_literal(className) << ",\n";
    os << "    []() { return std::make_unique<" << className << ">(); });\n";
  }
  os << "}\n\n";
  os << "} // namespace " << package.cppNamespace << "\n";
  return os.str();
}

} // namespace

bool emit_sem_from_package(const ::bucle::sem::SemanticPackage& package,
                           const SemEmitOptions& opt,
                           SemEmitResult* result,
                           std::string* err) {
  const fs::path outRoot(opt.outRoot);
  const fs::path includeDir = outRoot / "include" / "bucle" / "langs" / package.language / "sem";
  const fs::path srcDir = outRoot / "src";

  std::string fsErr;
  if (!::bucle::cli::fsutil::ensure_dir(includeDir, &fsErr)) {
    if (err) *err = fsErr;
    return false;
  }
  if (!::bucle::cli::fsutil::ensure_dir(srcDir, &fsErr)) {
    if (err) *err = fsErr;
    return false;
  }

  const fs::path packageHeaderPath = includeDir / "package.hpp";
  const fs::path passesHeaderPath  = includeDir / "passes.hpp";
  const fs::path packageSourcePath = srcDir / "package.cpp";
  const fs::path passesSourcePath  = srcDir / "passes.cpp";

  if (!write_text_file(packageHeaderPath,
                       emit_package_header(package, opt, package_header_rel_path(package)),
                       err)) { return false; }
  if (!write_text_file(passesHeaderPath,
                       emit_passes_header(package, opt, passes_header_rel_path(package)),
                       err)) { return false; }
  if (!write_text_file(packageSourcePath,
                       emit_package_source(package, opt, package_source_rel_path(package)),
                       err)) { return false; }
  if (!write_text_file(passesSourcePath,
                       emit_passes_source(package, opt, passes_source_rel_path(package)),
                       err)) { return false; }

  if (result) {
    result->outputs = {
      packageHeaderPath.string(),
      passesHeaderPath.string(),
      packageSourcePath.string(),
      passesSourcePath.string()
    };
  }
  return true;
}

} // namespace bucle::cppgen::semgen
