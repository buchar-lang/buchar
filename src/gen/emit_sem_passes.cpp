// =============================================
// File: src\core\cppgen\emit_sem_passes.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/gen/emit_sem_passes.hpp>

#include <bucle/util/fs_utils.hpp>

#include <algorithm>
#include <cctype>
#include <filesystem>
#include <fstream>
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

std::string make_guard(std::string s) {
  for (char& ch : s) {
    const unsigned char uch = static_cast<unsigned char>(ch);
    if (std::isalnum(uch)) ch = static_cast<char>(std::toupper(uch));
    else ch = '_';
  }
  return s;
}

std::string cxx_string_literal(const std::string& text) {
  std::ostringstream os;
  os << '"';
  for (const char ch : text) {
    switch (ch) {
      case '\\': os << "\\\\"; break;
      case '"':  os << "\\\""; break;
      case '\n': os << "\\n"; break;
      case '\r': os << "\\r"; break;
      case '\t': os << "\\t"; break;
      default:   os << ch; break;
    }
  }
  os << '"';
  return os.str();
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

void emit_banner(std::ostringstream& os,
                 const std::string& relPath,
                 const std::string& acronym) {
  os << "// =============================================\n";
  os << "// File: " << relPath << "\n";
  os << "// =============================================\n";
  os << "// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory\n";
  if (!acronym.empty()) os << "// " << acronym << "\n";
  os << "\n";
}

std::string json_expr(const nlohmann::json& value) {
  return "::nlohmann::json::parse(" + cxx_string_literal(value.dump()) + ")";
}

// ---- Package header / source emitters (unchanged) ----

std::string emit_package_header(const ::bucle::sem::SemanticPackage& package,
                                const SemEmitOptions& opt,
                                const std::string& relPath) {
  std::ostringstream os;
  emit_banner(os, relPath, opt.acronym);
  const std::string guard = make_guard(relPath);
  os << "#ifndef " << guard << "\n";
  os << "#define " << guard << "\n\n";
  os << "#include <bucle/compiler/sem/package.hpp>\n\n";
  os << "namespace " << package.cppNamespace << " {\n\n";
  os << "const ::bucle::sem::SemanticPackage& get_" << package.language << "_semantic_package();\n\n";
  os << "} // namespace " << package.cppNamespace << "\n\n";
  os << "#endif // " << guard << "\n";
  return os.str();
}

std::string emit_vector_string(const std::vector<std::string>& values) {
  std::ostringstream os;
  os << "{";
  for (std::size_t i = 0; i < values.size(); ++i) {
    if (i != 0) os << ", ";
    os << cxx_string_literal(values[i]);
  }
  os << "}";
  return os.str();
}

std::string emit_package_source(const ::bucle::sem::SemanticPackage& package,
                                const SemEmitOptions& opt,
                                const std::string& relPath) {
  std::ostringstream os;
  emit_banner(os, relPath, opt.acronym);
  os << "#include <bucle/langs/" << package.language << "/sem/package.hpp>\n\n";
  os << "#include <utility>\n\n";
  os << "#include <nlohmann/json.hpp>\n\n";
  os << "namespace " << package.cppNamespace << " {\n";
  os << "namespace {\n\n";
  os << "::bucle::sem::SemanticPackage build_package() {\n";
  os << "  ::bucle::sem::SemanticPackage package;\n";
  os << "  package.language = " << cxx_string_literal(package.language) << ";\n";
  os << "  package.contractVersion = " << package.contractVersion << ";\n";
  os << "  package.cppNamespace = " << cxx_string_literal(package.cppNamespace) << ";\n";
  os << "  package.generatedOutRoot = " << cxx_string_literal(package.generatedOutRoot) << ";\n";
  os << "  package.namePolicy.caseSensitive = " << (package.namePolicy.caseSensitive ? "true" : "false") << ";\n";
  os << "  package.namePolicy.canonicalization = "
     << cxx_string_literal(package.namePolicy.canonicalization) << ";\n";
  os << "  package.builtinTypes = " << emit_vector_string(package.builtinTypes) << ";\n";
  os << "  package.tables = " << json_expr(package.tables) << ";\n";
  os << "  package.hooks = " << json_expr(package.hooks) << ";\n";
  os << "  package.raw = " << json_expr(package.raw) << ";\n\n";

  for (const auto& pass : package.passes) {
    os << "  {\n";
    os << "    ::bucle::sem::SemanticPass pass;\n";
    os << "    pass.name = " << cxx_string_literal(pass.name) << ";\n";
    os << "    pass.kind = " << cxx_string_literal(pass.kind) << ";\n";
    os << "    pass.requires = " << emit_vector_string(pass.requires) << ";\n";
    os << "    pass.reads = " << emit_vector_string(pass.reads) << ";\n";
    os << "    pass.writes = " << emit_vector_string(pass.writes) << ";\n";
    os << "    pass.traversal.strategy = " << cxx_string_literal(pass.traversal.strategy) << ";\n";
    os << "    pass.traversal.order = " << cxx_string_literal(pass.traversal.order) << ";\n";
    os << "    pass.traversal.visitChildren = "
       << (pass.traversal.visitChildren ? "true" : "false") << ";\n";
    for (const auto& root : pass.traversal.roots) {
      os << "    {\n";
      os << "      ::bucle::sem::SemanticOperand operand;\n";
      os << "      operand.kind = " << cxx_string_literal(root.kind) << ";\n";
      os << "      operand.raw = " << json_expr(root.raw) << ";\n";
      os << "      pass.traversal.roots.push_back(std::move(operand));\n";
      os << "    }\n";
    }
    for (const auto& rule : pass.rules) {
      os << "    {\n";
      os << "      ::bucle::sem::SemanticRule rule;\n";
      os << "      rule.name = " << cxx_string_literal(rule.name) << ";\n";
      os << "      rule.match = " << json_expr(rule.match) << ";\n";
      os << "      rule.control = " << cxx_string_literal(rule.control) << ";\n";
      for (const auto& step : rule.steps) {
        os << "      {\n";
        os << "        ::bucle::sem::SemanticInstruction step;\n";
        os << "        step.op = " << cxx_string_literal(step.op) << ";\n";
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
  emit_banner(os, relPath, opt.acronym);
  const std::string guard = make_guard(relPath);
  os << "#ifndef " << guard << "\n";
  os << "#define " << guard << "\n\n";
  os << "namespace " << package.cppNamespace << " {\n\n";
  os << "void register_" << package.language << "_semantic_passes();\n\n";
  os << "} // namespace " << package.cppNamespace << "\n\n";
  os << "#endif // " << guard << "\n";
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
    return "cfield(node, " + cxx_string_literal(operand.value("name", "")) + ")";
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
    return "nmatch(node, " + cxx_string_literal(args.value("nodeType", "")) + ")";
  if (op == "match_identifier_role")
    return "ident_role_eq(node, " + cxx_string_literal(args.value("role", "")) + ")";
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
  return "::bucle::sem::SymbolKind::Variable";
}

// Map scopeKind string to the ScopeKind enum expression.
std::string emit_scope_kind(const std::string& kind) {
  if (kind == "Global")      return "::bucle::sem::ScopeKind::Global";
  if (kind == "Routine")     return "::bucle::sem::ScopeKind::Routine";
  if (kind == "Block")       return "::bucle::sem::ScopeKind::Block";
  if (kind == "Loop")        return "::bucle::sem::ScopeKind::Loop";
  if (kind == "Conditional") return "::bucle::sem::ScopeKind::Conditional";
  if (kind == "Type")        return "::bucle::sem::ScopeKind::Type";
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
// Emits the C++ body for one SemanticInstruction (without the surrounding braces).
void emit_step_body(std::ostringstream& os, const ::bucle::sem::SemanticInstruction& step) {
  const std::string& op = step.op;
  const Json& args = step.args;
  const std::string I = "      "; // inner indent (inside rule if-block)

  if (op == "create_scope") {
    const std::string scopeKind = (args.contains("scopeKind") && args["scopeKind"].is_object())
                                    ? args["scopeKind"].value("value", "Block") : "Block";
    const std::string parentExpr = emit_scope_expr(
        args.contains("parentScope") ? args["parentScope"] : Json{});
    os << I << "sem.createScope(" << emit_scope_kind(scopeKind)
       << ", " << parentExpr << ", &node);\n";
    return;
  }

  if (op == "set_owning_scope") {
    // target and scopeFromOwner are both currentNode in all current uses.
    os << I << "{\n";
    os << I << "  const ::bucle::sem::Scope* _sc =\n";
    os << I << "    ::bucle::sem::helpers::scopeByOwner(sem, &node);\n";
    os << I << "  if (_sc) ::bucle::sem::helpers::setOwningScope(sem, &node, &node);\n";
    os << I << "}\n";
    return;
  }

  if (op == "declare_symbol") {
    const std::string kindStr = (args.contains("symbolKind") && args["symbolKind"].is_object())
                                  ? args["symbolKind"].value("value", "Variable") : "Variable";
    const bool isMut = (kindStr == "Variable" || kindStr == "Parameter");
    const std::string nameField = (args.contains("name") && args["name"].is_object())
                                    ? args["name"].value("name", "") : "";
    const bool record = args.contains("recordDeclIdentifier")
                        && literal_bool(args["recordDeclIdentifier"]);
    const std::string scopeExpr = emit_scope_expr(
        args.contains("scope") ? args["scope"] : Json{});
    os << I << "{\n";
    os << I << "  const auto* _decl = cfield(node, " << cxx_string_literal(nameField) << ");\n";
    os << I << "  std::string _name;\n";
    os << I << "  if (_decl) extract_ident(*_decl, _name);\n";
    os << I << "  const auto* _scope = " << scopeExpr << ";\n";
    os << I << "  if (!_name.empty() && _scope) {\n";
    os << I << "    const auto* _sym = ::bucle::sem::helpers::declareSymbol(\n";
    os << I << "      sem, _scope, " << emit_symbol_kind(kindStr)
       << ", _name, _decl, " << (isMut ? "true" : "false") << ", pkg);\n";
    if (record)
      os << I << "    if (_decl && _sym) sem.resolvedSymbol[_decl] = _sym;\n";
    os << I << "  }\n";
    os << I << "}\n";
    return;
  }

  if (op == "declare_symbols_from_sequence") {
    const std::string kindStr = (args.contains("symbolKind") && args["symbolKind"].is_object())
                                  ? args["symbolKind"].value("value", "Variable") : "Variable";
    const bool isMut = (kindStr == "Variable" || kindStr == "Parameter");
    const std::string namesField = (args.contains("names") && args["names"].is_object())
                                     ? args["names"].value("name", "") : "";
    const bool record = args.contains("recordDeclIdentifiers")
                        && literal_bool(args["recordDeclIdentifiers"]);
    const std::string scopeExpr = emit_scope_expr(
        args.contains("scope") ? args["scope"] : Json{});
    os << I << "{\n";
    os << I << "  const auto* _idents = cfield(node, " << cxx_string_literal(namesField) << ");\n";
    os << I << "  const auto* _scope = " << scopeExpr << ";\n";
    os << I << "  if (_idents && _scope) {\n";
    os << I << "    for (const auto* _item : seq_items(_idents)) {\n";
    os << I << "      std::string _name;\n";
    os << I << "      if (!extract_ident(*_item, _name)) continue;\n";
    os << I << "      const auto* _sym = ::bucle::sem::helpers::declareSymbol(\n";
    os << I << "        sem, _scope, " << emit_symbol_kind(kindStr)
       << ", _name, _item, " << (isMut ? "true" : "false") << ", pkg);\n";
    if (record)
      os << I << "      if (_sym) sem.resolvedSymbol[_item] = _sym;\n";
    os << I << "    }\n";
    os << I << "  }\n";
    os << I << "}\n";
    return;
  }

  if (op == "bind_identifier") {
    os << I << "{\n";
    os << I << "  std::string _name;\n";
    os << I << "  if (extract_ident(node, _name)) {\n";
    os << I << "    const auto* _scope = own_scope(sem, &node);\n";
    os << I << "    ::bucle::sem::helpers::bindIdentifier(sem, &node, _name, _scope, pkg);\n";
    os << I << "  }\n";
    os << I << "}\n";
    return;
  }

  if (op == "bind_builtin") {
    const std::string calleeField = (args.contains("callee") && args["callee"].is_object())
                                      ? args["callee"].value("name", "") : "";
    const bool onlyIfNo = args.contains("onlyIfNoResolvedSymbol")
                          && literal_bool(args["onlyIfNoResolvedSymbol"]);
    os << I << "{\n";
    os << I << "  const auto* _callee = cfield(node, " << cxx_string_literal(calleeField) << ");\n";
    os << I << "  if (_callee) {\n";
    os << I << "    std::string _cn;\n";
    os << I << "    extract_ident(*_callee, _cn);\n";
    os << I << "    ::bucle::sem::helpers::bindBuiltinCall(sem, &node, _callee, _cn, "
       << (onlyIfNo ? "true" : "false") << ", pkg);\n";
    os << I << "  }\n";
    os << I << "}\n";
    return;
  }

  if (op == "set_type") {
    const std::string typeName = (args.contains("value") && args["value"].is_object())
                                   ? args["value"].value("name", "error") : "error";
    os << I << "::bucle::sem::helpers::setBuiltinType(sem, &node, "
       << cxx_string_literal(typeName) << ");\n";
    return;
  }

  if (op == "set_type_from_symbol") {
    const std::string symField = (args.contains("symbol") && args["symbol"].is_object())
                                   ? args["symbol"].value("name", "") : "";
    os << I << "::bucle::sem::helpers::setTypeFromSymbol(sem, &node, cfield(node, "
       << cxx_string_literal(symField) << "));\n";
    return;
  }

  if (op == "set_type_from_scalar_field") {
    const std::string fieldName = args.value("field", "");
    os << I << "{\n";
    os << I << "  std::string _tn;\n";
    os << I << "  if (!extract_str(node, " << cxx_string_literal(fieldName) << ", _tn)) {\n";
    os << I << "    ::bucle::sem::helpers::setBuiltinType(sem, &node, \"error\");\n";
    os << I << "  } else {\n";
    os << I << "    const std::string _key =\n";
    os << I << "      ::bucle::sem::canonicalize_name(_tn, pkg.namePolicy.caseSensitive);\n";
    os << I << "    ::bucle::sem::helpers::setBuiltinType(sem, &node, _key);\n";
    os << I << "  }\n";
    os << I << "}\n";
    return;
  }

  if (op == "set_value_category") {
    std::string catStr = "RValue";
    if (args.contains("value") && args["value"].is_object())
      catStr = args["value"].value("value", "RValue");
    std::string catEnum;
    if (catStr == "LValue")   catEnum = "::bucle::sem::ValueCategory::LValue";
    else if (catStr == "Invalid") catEnum = "::bucle::sem::ValueCategory::Invalid";
    else                          catEnum = "::bucle::sem::ValueCategory::RValue";
    os << I << "::bucle::sem::helpers::setValueCategory(sem, &node, " << catEnum << ");\n";
    return;
  }

  if (op == "set_const_literal") {
    const std::string constKind = (args.contains("constKind") && args["constKind"].is_object())
                                    ? args["constKind"].value("value", "") : "";
    const std::string valField = (args.contains("value") && args["value"].is_object())
                                   ? args["value"].value("name", "") : "";
    os << I << "{\n";
    os << I << "  ::bucle::sem::ConstValue _cv;\n";
    if (constKind == "String") {
      os << I << "  std::string _txt;\n";
      os << I << "  if (node.getField(" << cxx_string_literal(valField) << ", _txt)) {\n";
      os << I << "    _cv.kind = ::bucle::sem::ConstValue::Kind::String;\n";
      os << I << "    _cv.stringValue = _txt;\n";
      os << I << "    ::bucle::sem::helpers::setConstValue(sem, &node, std::move(_cv));\n";
      os << I << "  }\n";
    } else if (constKind == "Bool") {
      os << I << "  std::string _bt;\n";
      os << I << "  if (node.getFieldStr(" << cxx_string_literal(valField) << ", _bt)) {\n";
      os << I << "    const std::string _bk = ::bucle::sem::canonicalize_name(_bt, false);\n";
      os << I << "    _cv.kind = ::bucle::sem::ConstValue::Kind::Bool;\n";
      os << I << "    _cv.boolValue = (_bk == \"true\" || _bk == \"1\");\n";
      os << I << "    ::bucle::sem::helpers::setConstValue(sem, &node, std::move(_cv));\n";
      os << I << "  }\n";
    } else if (constKind == "Int") {
      os << I << "  double _d = 0.0;\n";
      os << I << "  if (node.getField(" << cxx_string_literal(valField) << ", _d)) {\n";
      os << I << "    _cv.kind = ::bucle::sem::ConstValue::Kind::Int;\n";
      os << I << "    _cv.intValue = static_cast<long long>(_d);\n";
      os << I << "    ::bucle::sem::helpers::setConstValue(sem, &node, std::move(_cv));\n";
      os << I << "  }\n";
    } else if (constKind == "Real") {
      os << I << "  double _d = 0.0;\n";
      os << I << "  if (node.getField(" << cxx_string_literal(valField) << ", _d)) {\n";
      os << I << "    _cv.kind = ::bucle::sem::ConstValue::Kind::Real;\n";
      os << I << "    _cv.realValue = _d;\n";
      os << I << "    ::bucle::sem::helpers::setConstValue(sem, &node, std::move(_cv));\n";
      os << I << "  }\n";
    }
    os << I << "}\n";
    return;
  }

  if (op == "infer_number_type_and_const") {
    const std::string valField = args.value("valueField", "value");
    os << I << "{\n";
    os << I << "  double _d = 0.0;\n";
    os << I << "  if (!node.getField(" << cxx_string_literal(valField) << ", _d)) {\n";
    os << I << "    ::bucle::sem::helpers::setBuiltinType(sem, &node, \"error\");\n";
    os << I << "  } else {\n";
    os << I << "    const bool _ii = (std::floor(_d) == _d);\n";
    os << I << "    ::bucle::sem::ConstValue _cv;\n";
    os << I << "    if (_ii) {\n";
    os << I << "      ::bucle::sem::helpers::setBuiltinType(sem, &node, \"integer\");\n";
    os << I << "      _cv.kind = ::bucle::sem::ConstValue::Kind::Int;\n";
    os << I << "      _cv.intValue = static_cast<long long>(_d);\n";
    os << I << "    } else {\n";
    os << I << "      ::bucle::sem::helpers::setBuiltinType(sem, &node, \"real\");\n";
    os << I << "      _cv.kind = ::bucle::sem::ConstValue::Kind::Real;\n";
    os << I << "      _cv.realValue = _d;\n";
    os << I << "    }\n";
    os << I << "    ::bucle::sem::helpers::setConstValue(sem, &node, std::move(_cv));\n";
    os << I << "  }\n";
    os << I << "}\n";
    return;
  }

  if (op == "set_type_and_category_from_symbol") {
    os << I << "{\n";
    os << I << "  const auto* _err = ::bucle::sem::helpers::ensureBuiltinType(sem, \"error\");\n";
    os << I << "  auto _it = sem.resolvedSymbol.find(&node);\n";
    os << I << "  if (_it != sem.resolvedSymbol.end() && _it->second) {\n";
    os << I << "    const auto* _sym = _it->second;\n";
    os << I << "    const ::bucle::sem::Type* _ty = _sym->declaredType;\n";
    os << I << "    if (_sym->kind == ::bucle::sem::SymbolKind::Function\n";
    os << I << "        && _ty && _ty->kind == ::bucle::sem::TypeKind::Function\n";
    os << I << "        && !_ty->params.empty())\n";
    os << I << "      _ty = _ty->params.front();\n";
    os << I << "    sem.resolvedType[&node] = _ty ? _ty : _err;\n";
    os << I << "    const bool _mlv = _sym->isMutable\n";
    os << I << "      && _sym->kind != ::bucle::sem::SymbolKind::Builtin\n";
    os << I << "      && _sym->kind != ::bucle::sem::SymbolKind::Procedure\n";
    os << I << "      && _sym->kind != ::bucle::sem::SymbolKind::Function;\n";
    os << I << "    ::bucle::sem::helpers::setValueCategory(sem, &node,\n";
    os << I << "      _mlv ? ::bucle::sem::ValueCategory::LValue\n";
    os << I << "           : ::bucle::sem::ValueCategory::RValue);\n";
    os << I << "  } else {\n";
    os << I << "    sem.resolvedType[&node] = _err;\n";
    os << I << "    ::bucle::sem::helpers::setValueCategory(\n";
    os << I << "      sem, &node, ::bucle::sem::ValueCategory::Invalid);\n";
    os << I << "  }\n";
    os << I << "}\n";
    return;
  }

  if (op == "propagate_child_type_to_declaration") {
    const std::string typeField   = args.value("typeChildField", "");
    const std::string identsField = args.value("identifiersField", "");
    os << I << "{\n";
    os << I << "  const auto* _tc = cfield(node, " << cxx_string_literal(typeField) << ");\n";
    os << I << "  const ::bucle::sem::Type* _ty = resolved_type(sem, _tc);\n";
    os << I << "  if (!_ty) _ty = ::bucle::sem::helpers::ensureBuiltinType(sem, \"error\");\n";
    os << I << "  sem.resolvedType[&node] = _ty;\n";
    os << I << "  const auto* _ids = cfield(node, " << cxx_string_literal(identsField) << ");\n";
    os << I << "  for (const auto* _it : seq_items(_ids)) {\n";
    os << I << "    auto _si = sem.resolvedSymbol.find(_it);\n";
    os << I << "    if (_si == sem.resolvedSymbol.end() || !_si->second) continue;\n";
    os << I << "    auto* _sym = const_cast<::bucle::sem::Symbol*>(_si->second);\n";
    os << I << "    _sym->declaredType = _ty;\n";
    os << I << "    sem.resolvedType[_it] = _ty;\n";
    os << I << "  }\n";
    os << I << "}\n";
    return;
  }

  if (op == "propagate_const_value") {
    const std::string identField = args.value("identField", "");
    const std::string valField   = args.value("valueChildField", "");
    os << I << "{\n";
    os << I << "  const auto* _vc = cfield(node, " << cxx_string_literal(valField) << ");\n";
    os << I << "  const auto* _ic = cfield(node, " << cxx_string_literal(identField) << ");\n";
    os << I << "  const ::bucle::sem::Type* _ty = resolved_type(sem, _vc);\n";
    os << I << "  if (!_ty) _ty = ::bucle::sem::helpers::ensureBuiltinType(sem, \"error\");\n";
    os << I << "  sem.resolvedType[&node] = _ty;\n";
    os << I << "  if (_ic) {\n";
    os << I << "    auto _si = sem.resolvedSymbol.find(_ic);\n";
    os << I << "    if (_si != sem.resolvedSymbol.end() && _si->second)\n";
    os << I << "      const_cast<::bucle::sem::Symbol*>(_si->second)->declaredType = _ty;\n";
    os << I << "    if (_vc) {\n";
    os << I << "      auto _ci = sem.constValue.find(_vc);\n";
    os << I << "      if (_ci != sem.constValue.end()) sem.constValue[_ic] = _ci->second;\n";
    os << I << "    }\n";
    os << I << "  }\n";
    os << I << "}\n";
    return;
  }

  if (op == "build_routine_type") {
    const std::string routineKind    = args.value("routineKind", "Procedure");
    const std::string paramsField    = args.value("parametersField", "");
    const std::string itemsField     = args.value("paramBlockItemsField", "");
    const std::string itemIdField    = args.value("paramItemIdentifiersField", "");
    const std::string identField     = args.value("identField", "");
    const std::string retTypeField   = args.value("returnTypeField", "");
    const bool isFunc = (routineKind == "Function");
    os << I << "{\n";
    os << I << "  using _TK = ::bucle::sem::TypeKind;\n";
    os << I << "  const _TK _kind = _TK::" << routineKind << ";\n";
    os << I << "  std::vector<const ::bucle::sem::Type*> _ps;\n";
    if (isFunc && !retTypeField.empty()) {
      os << I << "  const auto* _rc = cfield(node, " << cxx_string_literal(retTypeField) << ");\n";
      os << I << "  const auto* _rt = resolved_type(sem, _rc);\n";
      os << I << "  if (!_rt) _rt = ::bucle::sem::helpers::ensureBuiltinType(sem, \"error\");\n";
      os << I << "  _ps.push_back(_rt);\n";
    }
    os << I << "  const auto* _pb = cfield(node, " << cxx_string_literal(paramsField) << ");\n";
    os << I << "  if (_pb) {\n";
    os << I << "    const auto* _pi = cfield(*_pb, " << cxx_string_literal(itemsField) << ");\n";
    os << I << "    for (const auto* _item : seq_items(_pi)) {\n";
    os << I << "      const auto* _it = resolved_type(sem, _item);\n";
    os << I << "      if (!_it) _it = ::bucle::sem::helpers::ensureBuiltinType(sem, \"error\");\n";
    if (!itemIdField.empty()) {
      os << I << "      const auto* _ids = cfield(*_item, " << cxx_string_literal(itemIdField) << ");\n";
      os << I << "      for (const auto* _id : seq_items(_ids)) { (void)_id; _ps.push_back(_it); }\n";
    } else {
      os << I << "      _ps.push_back(_it);\n";
    }
    os << I << "    }\n";
    os << I << "  }\n";
    os << I << "  auto* _rty = ::bucle::sem::helpers::ensureRoutineType(sem, _kind, _ps);\n";
    os << I << "  sem.resolvedType[&node] = _rty;\n";
    if (!identField.empty()) {
      os << I << "  const auto* _id = cfield(node, " << cxx_string_literal(identField) << ");\n";
      os << I << "  if (_id) {\n";
      os << I << "    auto _si = sem.resolvedSymbol.find(_id);\n";
      os << I << "    if (_si != sem.resolvedSymbol.end() && _si->second) {\n";
      os << I << "      auto* _sym = const_cast<::bucle::sem::Symbol*>(_si->second);\n";
      os << I << "      _sym->declaredType = _rty;\n";
      os << I << "      sem.resolvedType[_id] = _rty;\n";
      os << I << "    }\n";
      os << I << "  }\n";
    }
    os << I << "}\n";
    return;
  }

  if (op == "set_type_from_callee_return_type") {
    const std::string calleeField = args.value("calleeField", "");
    os << I << "{\n";
    os << I << "  const auto* _ty = ::bucle::sem::helpers::ensureBuiltinType(sem, \"error\");\n";
    os << I << "  const auto* _ce = cfield(node, " << cxx_string_literal(calleeField) << ");\n";
    os << I << "  if (_ce) {\n";
    os << I << "    auto _it = sem.resolvedSymbol.find(_ce);\n";
    os << I << "    if (_it != sem.resolvedSymbol.end() && _it->second) {\n";
    os << I << "      const auto* _dt = _it->second->declaredType;\n";
    os << I << "      if (_dt && _dt->kind == ::bucle::sem::TypeKind::Function\n";
    os << I << "          && !_dt->params.empty())\n";
    os << I << "        _ty = _dt->params.front();\n";
    os << I << "    }\n";
    os << I << "  }\n";
    os << I << "  sem.resolvedType[&node] = _ty;\n";
    os << I << "}\n";
    return;
  }

  if (op == "apply_unary_operator_typing") {
    const std::string operField   = (args.contains("operatorField") && args["operatorField"].is_object())
                                      ? args["operatorField"].value("name", "") : "";
    const std::string operandField = (args.contains("operand") && args["operand"].is_object())
                                       ? args["operand"].value("name", "") : "";
    const std::string tableName   = (args.contains("table") && args["table"].is_object())
                                      ? args["table"].value("name", "") : "";
    os << I << "{\n";
    os << I << "  std::string _op;\n";
    os << I << "  extract_str(node, " << cxx_string_literal(operField) << ", _op);\n";
    os << I << "  const auto* _ot = resolved_type(sem, cfield(node, "
       << cxx_string_literal(operandField) << "));\n";
    os << I << "  std::string _err;\n";
    os << I << "  ::bucle::sem::helpers::applyUnaryOperatorTyping(\n";
    os << I << "    sem, &node, _op, _ot, pkg, " << cxx_string_literal(tableName) << ", &_err);\n";
    os << I << "}\n";
    return;
  }

  if (op == "apply_binary_operator_typing") {
    const std::string operField = (args.contains("operatorField") && args["operatorField"].is_object())
                                    ? args["operatorField"].value("name", "") : "";
    const std::string lhsField  = (args.contains("lhs") && args["lhs"].is_object())
                                    ? args["lhs"].value("name", "") : "";
    const std::string rhsField  = (args.contains("rhs") && args["rhs"].is_object())
                                    ? args["rhs"].value("name", "") : "";
    const std::string tableName = (args.contains("table") && args["table"].is_object())
                                    ? args["table"].value("name", "") : "";
    os << I << "{\n";
    os << I << "  std::string _op;\n";
    os << I << "  extract_str(node, " << cxx_string_literal(operField) << ", _op);\n";
    os << I << "  const auto* _lt = resolved_type(sem, cfield(node, "
       << cxx_string_literal(lhsField) << "));\n";
    os << I << "  const auto* _rt = resolved_type(sem, cfield(node, "
       << cxx_string_literal(rhsField) << "));\n";
    os << I << "  std::string _err;\n";
    os << I << "  ::bucle::sem::helpers::applyBinaryOperatorTyping(\n";
    os << I << "    sem, &node, _op, _lt, _rt, pkg, " << cxx_string_literal(tableName) << ", &_err);\n";
    os << I << "}\n";
    return;
  }

  if (op == "bind_builtin_identifier") {
    const std::string tableName = args.value("table", "");
    os << I << "{\n";
    os << I << "  std::string _ident;\n";
    os << I << "  extract_ident(node, _ident);\n";
    os << I << "  if (!_ident.empty()) {\n";
    // Only InputLn is currently supported.
    os << I << "    if (_ident == \"inputln\") {\n";
    os << I << "      ::bucle::sem::CallBinding _cb;\n";
    os << I << "      _cb.builtin = ::bucle::sem::BuiltinKind::InputLn;\n";
    os << I << "      sem.resolvedCall[&node] = _cb;\n";
    os << I << "    }\n";
    os << I << "  }\n";
    os << I << "}\n";
    return;
  }

  if (op == "set_type_from_builtin_call_table") {
    os << I << "{\n";
    os << I << "  auto _cit = sem.resolvedCall.find(&node);\n";
    os << I << "  if (_cit != sem.resolvedCall.end()) {\n";
    os << I << "    if (_cit->second.builtin == ::bucle::sem::BuiltinKind::InputLn)\n";
    os << I << "      ::bucle::sem::helpers::setBuiltinType(sem, &node, \"string\");\n";
    os << I << "  }\n";
    os << I << "}\n";
    return;
  }

  if (op == "resolve_array_type_spec") {
    const std::string lowField  = args.value("lowField",  "LOW");
    const std::string highField = args.value("highField", "HIGH");
    const std::string elemField = args.value("elementTypeField", "ELEMENT_TYPE");
    os << I << "{\n";
    os << I << "  const auto* _err = ::bucle::sem::helpers::ensureBuiltinType(sem, \"error\");\n";
    os << I << "  double _lowD = 0.0, _highD = 0.0;\n";
    os << I << "  const ::bucle::ast::BaseASTNode* _lowN = nullptr;\n";
    os << I << "  node.getField(\"" << lowField << "\", _lowN);\n";
    os << I << "  if (_lowN) _lowN->getField(\"value\", _lowD);\n";
    os << I << "  const ::bucle::ast::BaseASTNode* _highN = nullptr;\n";
    os << I << "  node.getField(\"" << highField << "\", _highN);\n";
    os << I << "  if (_highN) _highN->getField(\"value\", _highD);\n";
    os << I << "  const ::bucle::ast::BaseASTNode* _elemN = nullptr;\n";
    os << I << "  node.getField(\"" << elemField << "\", _elemN);\n";
    os << I << "  const ::bucle::sem::Type* _elemTy = _err;\n";
    os << I << "  if (_elemN) {\n";
    os << I << "    auto _eit = sem.resolvedType.find(_elemN);\n";
    os << I << "    if (_eit != sem.resolvedType.end() && _eit->second) _elemTy = _eit->second;\n";
    os << I << "  }\n";
    os << I << "  sem.resolvedType[&node] = ::bucle::sem::helpers::createArrayType(\n";
    os << I << "    sem, _elemTy, static_cast<long long>(_lowD), static_cast<long long>(_highD));\n";
    os << I << "}\n";
    return;
  }

  if (op == "resolve_array_access_type") {
    const std::string varField  = args.value("arrayVarField", "ARRAY_VAR");
    const std::string roleField = args.value("roleField", "role");
    os << I << "{\n";
    os << I << "  const auto* _err = ::bucle::sem::helpers::ensureBuiltinType(sem, \"error\");\n";
    os << I << "  const ::bucle::ast::BaseASTNode* _varN = nullptr;\n";
    os << I << "  node.getField(\"" << varField << "\", _varN);\n";
    os << I << "  const ::bucle::sem::Type* _elemTy = _err;\n";
    os << I << "  if (_varN) {\n";
    os << I << "    auto _sit = sem.resolvedSymbol.find(_varN);\n";
    os << I << "    if (_sit != sem.resolvedSymbol.end() && _sit->second) {\n";
    os << I << "      const auto* _elem = ::bucle::sem::helpers::getArrayElementType(\n";
    os << I << "        _sit->second->declaredType);\n";
    os << I << "      if (_elem) _elemTy = _elem;\n";
    os << I << "    }\n";
    os << I << "  }\n";
    os << I << "  sem.resolvedType[&node] = _elemTy;\n";
    os << I << "  std::string _role;\n";
    os << I << "  node.getFieldStr(\"" << roleField << "\", _role);\n";
    os << I << "  ::bucle::sem::helpers::setValueCategory(sem, &node,\n";
    os << I << "    (_role == \"array_assignment_lhs\")\n";
    os << I << "      ? ::bucle::sem::ValueCategory::LValue\n";
    os << I << "      : ::bucle::sem::ValueCategory::RValue);\n";
    os << I << "}\n";
    return;
  }

  // Fallback for any opcode not yet handled.
  os << I << "// Unhandled opcode: " << op << "\n";
}

// --- Shared helper block emitter ---
// Generates the static utility functions at the top of passes.cpp.
void emit_helper_block(std::ostringstream& os, const ::bucle::sem::SemanticPackage& package) {
  const std::string pkg_fn = "get_" + package.language + "_semantic_package()";

  os << "// ---- Shared walking utilities ----\n\n";

  os << "static bool nmatch(const ::bucle::ast::BaseASTNode& n, const char* expected) {\n";
  os << "  std::string typeName;\n";
  os << "  ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(n.nodeTypeId(), typeName);\n";
  os << "  if (typeName == expected) return true;\n";
  os << "  const std::string needle = std::string(\"::\") + expected;\n";
  os << "  return typeName.size() >= needle.size() &&\n";
  os << "         typeName.compare(typeName.size() - needle.size(),\n";
  os << "                          needle.size(), needle) == 0;\n";
  os << "}\n\n";

  os << "static const ::bucle::ast::BaseASTNode* cfield(\n";
  os << "    const ::bucle::ast::BaseASTNode& n, const char* f) {\n";
  os << "  const ::bucle::ast::BaseASTNode* child = nullptr;\n";
  os << "  n.getField(f, child);\n";
  os << "  return child;\n";
  os << "}\n\n";

  os << "static const ::bucle::sem::Scope* own_scope(\n";
  os << "    const ::bucle::sem::Context& sem,\n";
  os << "    const ::bucle::ast::BaseASTNode* n) {\n";
  os << "  if (!n) return nullptr;\n";
  os << "  auto it = sem.owningScope.find(n);\n";
  os << "  return it != sem.owningScope.end() ? it->second : nullptr;\n";
  os << "}\n\n";

  os << "static std::vector<const ::bucle::ast::BaseASTNode*>\n";
  os << "seq_items(const ::bucle::ast::BaseASTNode* head) {\n";
  os << "  std::vector<const ::bucle::ast::BaseASTNode*> items;\n";
  os << "  std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;\n";
  os << "  const ::bucle::ast::BaseASTNode* cur = head;\n";
  os << "  while (cur && seen.insert(cur).second) {\n";
  os << "    const ::bucle::ast::BaseASTNode* item = nullptr;\n";
  os << "    const ::bucle::ast::BaseASTNode* next = nullptr;\n";
  os << "    (void)cur->getField(\"ITEM\", item);\n";
  os << "    (void)cur->getField(\"NEXT\", next);\n";
  os << "    if (item) items.push_back(item);\n";
  os << "    cur = next;\n";
  os << "  }\n";
  os << "  return items;\n";
  os << "}\n\n";

  os << "static bool extract_ident(const ::bucle::ast::BaseASTNode& n, std::string& out) {\n";
  os << "  if (n.getField(\"identifier\", out)) return true;\n";
  os << "  if (n.getField(\"tname\", out)) return true;\n";
  os << "  if (n.getField(\"text\", out)) return true;\n";
  os << "  return false;\n";
  os << "}\n\n";

  os << "static bool extract_str(\n";
  os << "    const ::bucle::ast::BaseASTNode& n, const char* f, std::string& out) {\n";
  os << "  if (n.getFieldStr(f, out)) return true;\n";
  os << "  const auto* child = cfield(n, f);\n";
  os << "  if (!child) return false;\n";
  os << "  return extract_ident(*child, out);\n";
  os << "}\n\n";

  os << "static bool ident_role_eq(\n";
  os << "    const ::bucle::ast::BaseASTNode& n, const char* role) {\n";
  os << "  std::string r;\n";
  os << "  n.getField(\"role\", r);\n";
  os << "  return r == role;\n";
  os << "}\n\n";

  os << "static void collect_children(\n";
  os << "    const ::bucle::ast::BaseASTNode& n,\n";
  os << "    std::vector<const ::bucle::ast::BaseASTNode*>& out) {\n";
  os << "  for (const auto& fd : n.getFieldDescriptors()) {\n";
  os << "    ::bucle::ast::FieldRole role = fd.role;\n";
  os << "    if (role == ::bucle::ast::FieldRole::Auto && fd.getterAny)\n";
  os << "      role = ::bucle::ast::FieldRole::Child;\n";
  os << "    if (role != ::bucle::ast::FieldRole::Child || !fd.getterAny) continue;\n";
  os << "    void* raw = nullptr;\n";
  os << "    if (!fd.getterAny(const_cast<::bucle::ast::BaseASTNode*>(&n), raw) || !raw)\n";
  os << "      continue;\n";
  os << "    out.push_back(static_cast<const ::bucle::ast::BaseASTNode*>(raw));\n";
  os << "  }\n";
  os << "}\n\n";

  os << "static const ::bucle::sem::Type* resolved_type(\n";
  os << "    const ::bucle::sem::Context& sem,\n";
  os << "    const ::bucle::ast::BaseASTNode* n) {\n";
  os << "  if (!n) return nullptr;\n";
  os << "  auto it = sem.resolvedType.find(n);\n";
  os << "  return it != sem.resolvedType.end() ? it->second : nullptr;\n";
  os << "}\n\n";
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
  os << "  (void)pkg; (void)encl;\n";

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

  os << "static bool " << fnId << "_walk(\n";
  os << "    const ::bucle::ast::BaseASTNode& node,\n";
  os << "    ::bucle::sem::Context& sem,\n";
  os << "    const ::bucle::sem::Scope* encl) {\n";
  os << "  if (encl && sem.owningScope.find(&node) == sem.owningScope.end())\n";
  os << "    sem.owningScope[&node] = encl;\n";

  if (preorder) {
    os << "  if (!" << fnId << "_process(node, sem, encl)) return false;\n";
  }

  os << "  const ::bucle::sem::Scope* childScope = encl;\n";
  os << "  auto _scit = sem.owningScope.find(&node);\n";
  os << "  if (_scit != sem.owningScope.end()) childScope = _scit->second;\n";
  os << "  std::vector<const ::bucle::ast::BaseASTNode*> _ch;\n";
  os << "  collect_children(node, _ch);\n";
  os << "  for (const auto* c : _ch)\n";
  os << "    if (c && !" << fnId << "_walk(*c, sem, childScope)) return false;\n";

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
  os << "  const char* name() const override { return " << cxx_string_literal(className) << "; }\n";
  os << "  bool run(::bucle::ast::BaseASTNode& root,\n";
  os << "           ::bucle::passes::ASTPassContext& ctx) override {\n";
  os << "    if (!ctx.sem) return true;\n";
  os << "    auto& sem = *ctx.sem;\n";
  os << "    sem.languageKey = " << cxx_string_literal(package.language) << ";\n";
  os << "    const auto& pkg = get_" << package.language << "_semantic_package();\n";
  os << "    for (const auto& bt : pkg.builtinTypes)\n";
  os << "      ::bucle::sem::helpers::ensureBuiltinType(sem, bt);\n";
  os << "    return " << fnId << "_walk(root, sem, nullptr);\n";
  os << "  }\n";
  os << "};\n\n";
}

// --- Top-level passes source emitter (replaces interpreter-based approach) ---
std::string emit_passes_source(const ::bucle::sem::SemanticPackage& package,
                               const SemEmitOptions& opt,
                               const std::string& relPath) {
  std::ostringstream os;
  emit_banner(os, relPath, opt.acronym);

  os << "#include <bucle/langs/" << package.language << "/sem/package.hpp>\n";
  os << "#include <bucle/langs/" << package.language << "/sem/passes.hpp>\n\n";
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
    os << "    " << cxx_string_literal(className) << ",\n";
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
