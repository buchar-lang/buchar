// =============================================
// File: src/gen/emit_lower_package.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/gen/emit_lower_package.hpp>

#include "embedded_templates.hpp"
#include <bucle/gen/gen_common.hpp>
#include <bucle/gen/tpl_render.hpp>

#include <bucle/util/fs_utils.hpp>

#include <algorithm>
#include <cctype>
#include <cstdlib>
#include <filesystem>
#include <iostream>
#include <sstream>
#include <string>
#include <vector>

namespace fs = std::filesystem;

namespace bucle::cppgen::lowergen {
namespace {

std::string json_expr(const nlohmann::json& value) {
  return "::nlohmann::json::parse(" + ::bucle::gen::cxx_string_literal(value.dump()) + ")";
}

bool write_text_file(const fs::path& path, const std::string& body, std::string* err) {
  // Unchanged bytes keep their timestamp, so a rebuild recompiles only what
  // generation changed (DG-INSTALL-8-B).
  return ::bucle::cli::fsutil::write_file_if_changed(path, body, err);
}

std::string package_header_rel(const ::bucle::lower::LoweringPackage& pkg) {
  return "languages\\" + pkg.language + "\\lowering\\include\\bucle\\langs\\"
         + pkg.language + "\\lowering\\package.hpp";
}

std::string package_source_rel(const ::bucle::lower::LoweringPackage& pkg) {
  return "languages\\" + pkg.language + "\\lowering\\src\\package.cpp";
}

std::string engine_header_rel(const ::bucle::lower::LoweringPackage& pkg) {
  return "languages\\" + pkg.language + "\\lowering\\include\\bucle\\langs\\"
         + pkg.language + "\\lowering\\lowering_engine.hpp";
}

std::string engine_source_rel(const ::bucle::lower::LoweringPackage& pkg) {
  return "languages\\" + pkg.language + "\\lowering\\src\\lowering_engine.cpp";
}

// `nodeHooks` is a std::unordered_map, whose iteration order is standard-
// library-implementation-defined — it differs between an MSVC-STL-built
// `bucle.exe` and a libc++-built one (BUCLE/TOOLCHAIN), so emitting it in
// insertion/bucket order makes generated text depend on which toolchain built
// the compiler. Sorting by node name keeps every emitter below deterministic
// regardless of host toolchain.
std::vector<std::pair<std::string, ::bucle::lower::LoweringNodeHook>>
sortedNodeHooks(const ::bucle::lower::LoweringPackage& pkg) {
  std::vector<std::pair<std::string, ::bucle::lower::LoweringNodeHook>> out(
      pkg.nodeHooks.begin(), pkg.nodeHooks.end());
  std::sort(out.begin(), out.end(),
            [](const auto& a, const auto& b) { return a.first < b.first; });
  return out;
}

// ---- Existing package emitters (unchanged) ----

std::string emit_package_header(const ::bucle::lower::LoweringPackage& pkg,
                                const LowerEmitOptions& opt,
                                const std::string& relPath) {
  std::ostringstream os;
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER,
         {{"FILE_PATH", relPath}, {"ACRONYM", opt.acronym}});
  const std::string guard = ::bucle::gen::make_guard(relPath);
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_OPEN, {{"GUARD", guard}});
  os << "#include <bucle/compiler/dyn-lower/package.hpp>\n\n";
  os << "namespace " << pkg.cppNamespace << " {\n\n";
  os << "const ::bucle::lower::LoweringPackage& get_" << pkg.language << "_lowering_package();\n\n";
  os << "} // namespace " << pkg.cppNamespace << "\n\n";
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_CLOSE, {{"GUARD", guard}});
  return os.str();
}

std::string emit_package_source(const ::bucle::lower::LoweringPackage& pkg,
                                const LowerEmitOptions& opt,
                                const std::string& relPath) {
  std::ostringstream os;
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER,
         {{"FILE_PATH", relPath}, {"ACRONYM", opt.acronym}});
  os << "#include <bucle/langs/" << pkg.language << "/lowering/package.hpp>\n\n";
  os << "#include <bucle/compiler/dyn-lower/execution.hpp>\n";
  os << "#include <nlohmann/json.hpp>\n\n";
  os << "namespace " << pkg.cppNamespace << " {\n";
  os << "namespace {\n\n";
  os << "::bucle::lower::LoweringPackage build_package() {\n";
  os << "  ::bucle::lower::LoweringPackage package;\n";
  os << "  package.language = " << ::bucle::gen::cxx_string_literal(pkg.language) << ";\n";
  os << "  package.contractVersion = " << pkg.contractVersion << ";\n";
  os << "  package.cppNamespace = " << ::bucle::gen::cxx_string_literal(pkg.cppNamespace) << ";\n";
  os << "  package.generatedOutRoot = " << ::bucle::gen::cxx_string_literal(pkg.generatedOutRoot) << ";\n";
  // BUCHAR/1-52: emitted only when the contract sets it, so a language that
  // does not keeps a byte-identical package.
  if (pkg.unsignedIntegers) os << "  package.unsignedIntegers = true;\n";
  if (pkg.logicalShiftRight) os << "  package.logicalShiftRight = true;\n";
  // BUCHAR/1-96: likewise only when the contract names the operand to defer.
  if (!pkg.shortCircuitNode.empty()) {
    os << "  package.shortCircuitNode = "
       << ::bucle::gen::cxx_string_literal(pkg.shortCircuitNode) << ";\n";
    os << "  package.shortCircuitOperField = "
       << ::bucle::gen::cxx_string_literal(pkg.shortCircuitOperField) << ";\n";
    os << "  package.shortCircuitRhsField = "
       << ::bucle::gen::cxx_string_literal(pkg.shortCircuitRhsField) << ";\n";
  }
  // BUCHAR/5-38: likewise only when the contract names them.
  if (!pkg.bigIntFromI64Fn.empty())
    os << "  package.bigIntFromI64Fn = "
       << ::bucle::gen::cxx_string_literal(pkg.bigIntFromI64Fn) << ";\n";
  if (!pkg.bigIntFromU64Fn.empty())
    os << "  package.bigIntFromU64Fn = "
       << ::bucle::gen::cxx_string_literal(pkg.bigIntFromU64Fn) << ";\n";
  if (!pkg.bigIntFromDecimalFn.empty())
    os << "  package.bigIntFromDecimalFn = "
       << ::bucle::gen::cxx_string_literal(pkg.bigIntFromDecimalFn) << ";\n";
  os << "  package.hooksDecl = " << json_expr(pkg.hooksDecl) << ";\n\n";

  for (const auto& [nodeName, hook] : sortedNodeHooks(pkg)) {
    os << "  {\n";
    os << "    ::bucle::lower::LoweringNodeHook hook;\n";
    os << "    hook.mode = " << ::bucle::gen::cxx_string_literal(hook.mode) << ";\n";
    os << "    hook.hook = " << ::bucle::gen::cxx_string_literal(hook.hook) << ";\n";
    for (const auto& step : hook.steps) {
      os << "    {\n";
      os << "      ::bucle::lower::LoweringInstruction step;\n";
      os << "      step.op = " << ::bucle::gen::cxx_string_literal(step.op) << ";\n";
      os << "      step.args = " << json_expr(step.args) << ";\n";
      os << "      hook.steps.push_back(std::move(step));\n";
      os << "    }\n";
    }
    os << "    package.nodeHooks[" << ::bucle::gen::cxx_string_literal(nodeName) << "] = std::move(hook);\n";
    os << "  }\n";
  }

  os << "\n  return package;\n";
  os << "}\n\n";
  os << "} // namespace\n\n";

  os << "const ::bucle::lower::LoweringPackage& get_" << pkg.language << "_lowering_package() {\n";
  os << "  static const ::bucle::lower::LoweringPackage package = build_package();\n";
  os << "  return package;\n";
  os << "}\n\n";

  os << "namespace {\n";
  os << "struct LowerPackageRegistrar {\n";
  os << "  LowerPackageRegistrar() {\n";
  os << "    ::bucle::lower::registerPrebuiltLoweringPackage(\n";
  os << "      " << ::bucle::gen::cxx_string_literal(pkg.language) << ",\n";
  os << "      &get_" << pkg.language << "_lowering_package);\n";
  os << "  }\n";
  os << "} g_lower_package_registrar;\n";
  os << "} // namespace\n\n";

  os << "} // namespace " << pkg.cppNamespace << "\n";
  return os.str();
}

// ================================================================
// Transpiling engine emitter — generates compiled-in lowering visitor
// with no dependency on LoweringInterpreter at runtime.
// ================================================================

using Json = nlohmann::json;

// Emit the trailing `pureFns` argument of a call-lowering op — the runtime
// names the language declares side-effect-free. The parameter is defaulted on
// the C++ side, so an absent or empty list emits nothing at all; that keeps the
// generated text of languages which make no purity claim byte-identical.
static void emit_pure_fns_argument(std::ostringstream& os, const std::string& I,
                                   const Json& pureFns) {
  if (!pureFns.is_array() || pureFns.empty()) return;
  os << ",\n" << I << "    {";
  bool first = true;
  for (const auto& fn : pureFns) {
    if (!fn.is_string()) continue;
    if (!first) os << ", ";
    os << ::bucle::gen::cxx_string_literal(fn.get<std::string>());
    first = false;
  }
  os << "}";
}

// ---- BUBAS-specific lowering step body emitter ----
// Called by emit_lower_step_body when package.language == "bubas".
// Returns true if the opcode was handled, false if it is not a BUBAS Tier C op.
static bool emit_lower_step_body_bubas(std::ostringstream& os,
                                        const ::bucle::lower::LoweringInstruction& step) {
  const std::string& op = step.op;
  const Json& A = step.args;
  const std::string I   = "    ";
  const std::string BNS = "::bucle::langs::bubas::lowering::ops::";

  if (op == "emit_raw_cstr") {
    os << I << BNS << "impl_emit_raw_cstr(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("fieldName", "text")) << ");\n";
    return true;
  }

  if (op == "emit_f64_const") {
    os << I << BNS << "impl_emit_f64_const(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("valueField", "value")) << ");\n";
    return true;
  }

  if (op == "emit_f64_unary") {
    os << I << BNS << "impl_emit_f64_unary(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("operField",    "oper"))    << ", "
       << ::bucle::gen::cxx_string_literal(A.value("operandField", "OPERAND")) << ");\n";
    return true;
  }

  if (op == "emit_f64_binary") {
    os << I << BNS << "impl_emit_f64_binary(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("operField", "oper")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("lhsField",  "LHS"))  << ", "
       << ::bucle::gen::cxx_string_literal(A.value("rhsField",  "RHS"))  << ");\n";
    return true;
  }

  if (op == "load_f64_var") {
    os << I << BNS << "impl_load_f64_var(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("identField", "identifier"))      << ", "
       << ::bucle::gen::cxx_string_literal(A.value("roleField",  "role"))             << ", "
       << ::bucle::gen::cxx_string_literal(A.value("addrRole",   "assignment_target")) << ");\n";
    return true;
  }

  if (op == "lower_sm_for") {
    os << I << BNS << "impl_lower_sm_for(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("varField",  "VARIABLE")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("fromField", "FROM"))     << ", "
       << ::bucle::gen::cxx_string_literal(A.value("toField",   "TO"))       << ", "
       << ::bucle::gen::cxx_string_literal(A.value("stepField", "STEP"))     << ");\n";
    return true;
  }

  if (op == "lower_sm_next") {
    os << I << BNS << "impl_lower_sm_next(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("varField", "VARIABLE")) << ");\n";
    return true;
  }

  if (op == "lower_sm_program") {
    os << I << BNS << "impl_lower_sm_program(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("linesField", "LINES")) << ");\n";
    return true;
  }

  if (op == "lower_sm_goto") {
    os << I << BNS << "impl_lower_sm_goto(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("targetField", "TARGET")) << ");\n";
    return true;
  }

  if (op == "lower_sm_gosub") {
    os << I << BNS << "impl_lower_sm_gosub(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("targetField", "TARGET")) << ");\n";
    return true;
  }

  if (op == "lower_sm_return") {
    os << I << BNS << "impl_lower_sm_return(C_, node);\n";
    return true;
  }

  if (op == "lower_basic_if") {
    os << I << BNS << "impl_lower_basic_if(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("conditionField", "CONDITION"))  << ", "
       << ::bucle::gen::cxx_string_literal(A.value("thenField",      "THEN_BRANCH")) << ");\n";
    return true;
  }

  if (op == "lower_f64_assign") {
    os << I << BNS << "impl_lower_f64_assign(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("lhsField", "TARGET")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("rhsField", "VALUE"))  << ");\n";
    return true;
  }

  if (op == "lower_basic_stop") {
    os << I << BNS << "impl_lower_basic_stop(C_, node);\n";
    return true;
  }

  if (op == "lower_basic_print") {
    os << I << BNS << "impl_lower_basic_print(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("sequenceField", "SEQUENCE"))            << ", "
       << ::bucle::gen::cxx_string_literal(A.value("printNumFn",    "bubas_print_number"))  << ", "
       << ::bucle::gen::cxx_string_literal(A.value("printStrFn",    "bubas_print_string"))  << ", "
       << ::bucle::gen::cxx_string_literal(A.value("printNlFn",     "bubas_print_newline")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("printTabFn",    "bubas_print_tab"))     << ");\n";
    return true;
  }

  if (op == "lower_basic_program") {
    os << I << BNS << "impl_lower_basic_program(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("linesField", "LINES")) << ");\n";
    return true;
  }

  if (op == "lower_bubas_dim") {
    os << I << BNS << "impl_lower_bubas_dim(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("identField", "IDENT"))       << ", "
       << ::bucle::gen::cxx_string_literal(A.value("dimsField",  "DIMENSIONS"))  << ");\n";
    return true;
  }

  if (op == "lower_bubas_array_access") {
    os << I << BNS << "impl_lower_bubas_array_access(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("varField",   "ARRAY_VAR")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("indexField", "INDEX"))      << ", "
       << ::bucle::gen::cxx_string_literal(A.value("roleField",  "role"))       << ");\n";
    return true;
  }

  if (op == "lower_bubas_string_literal") {
    os << I << BNS << "impl_lower_bubas_string_literal(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("valueField", "text")) << ");\n";
    return true;
  }

  if (op == "lower_bubas_identifier") {
    os << I << BNS << "impl_lower_bubas_identifier(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("identField", "identifier")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("roleField",  "role"))        << ");\n";
    return true;
  }

  if (op == "lower_bubas_assign") {
    os << I << BNS << "impl_lower_bubas_assign(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("targetField", "TARGET")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("valueField",  "VALUE"))  << ");\n";
    return true;
  }

  if (op == "lower_bubas_binary_op") {
    os << I << BNS << "impl_lower_bubas_binary_op(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("opField",  "oper")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("lhsField", "LHS"))  << ", "
       << ::bucle::gen::cxx_string_literal(A.value("rhsField", "RHS"))  << ");\n";
    return true;
  }

  if (op == "lower_bubas_string_unary_fn") {
    os << I << BNS << "impl_lower_bubas_string_unary_fn(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("nameField", "name")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("argField",  "ARG"))  << ");\n";
    return true;
  }

  if (op == "lower_bubas_string_arg_numeric_fn") {
    os << I << BNS << "impl_lower_bubas_string_arg_numeric_fn(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("nameField", "name")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("argField",  "ARG"))  << ");\n";
    return true;
  }

  if (op == "lower_bubas_def_fn") {
    os << I << BNS << "impl_lower_bubas_def_fn(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("nameField",   "NAME"))       << ", "
       << ::bucle::gen::cxx_string_literal(A.value("paramsField", "PARAMETERS")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("bodyField",   "BODY"))       << ");\n";
    return true;
  }

  if (op == "lower_bubas_fn_call") {
    os << I << BNS << "impl_lower_bubas_fn_call(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("calleeField",    "CALLEE"))    << ", "
       << ::bucle::gen::cxx_string_literal(A.value("argumentsField", "ARGUMENTS")) << ");\n";
    return true;
  }

  if (op == "lower_bubas_input") {
    os << I << BNS << "impl_lower_bubas_input(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("targetField", "TARGET")) << ");\n";
    return true;
  }

  if (op == "lower_bubas_numeric_unary_fn") {
    os << I << BNS << "impl_lower_bubas_numeric_unary_fn(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("nameField", "name")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("argField",  "ARG"))  << ");\n";
    return true;
  }

  if (op == "lower_bubas_rnd") {
    os << I << BNS << "impl_lower_bubas_rnd(C_, node);\n";
    return true;
  }

  if (op == "lower_bubas_timer") {
    os << I << BNS << "impl_lower_bubas_timer(C_, node);\n";
    return true;
  }

  if (op == "lower_bubas_ticks") {
    os << I << BNS << "impl_lower_bubas_ticks(C_, node);\n";
    return true;
  }

  if (op == "lower_bubas_msec") {
    os << I << BNS << "impl_lower_bubas_msec(C_, node);\n";
    return true;
  }

  if (op == "lower_bubas_command_count") {
    os << I << BNS << "impl_lower_bubas_command_count(C_, node);\n";
    return true;
  }

  // BUCHAR/1-43 - SHELL(path$, arg$, ...).
  if (op == "lower_bubas_shell") {
    os << I << BNS << "impl_lower_bubas_shell(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("argumentsField", "ARGUMENTS"))
       << ");\n";
    return true;
  }

  return false;
}

// ---- BUCHAR-specific lowering step body emitter ----
// Called by emit_lower_step_body when package.language == "buchar".
// Returns true if the opcode was handled, false if it is not a BUCHAR Tier C op.
static bool emit_lower_step_body_buchar(std::ostringstream& os,
                                         const ::bucle::lower::LoweringInstruction& step) {
  const std::string& op = step.op;
  const Json& A = step.args;
  const std::string I   = "    ";
  const std::string BNS = "::bucle::langs::buchar::lowering::ops::";

  if (op == "buchar_lower_program") {
    // Build runtimeInitFns vector literal
    std::string runtimeFns = "{}";
    if (A.contains("runtimeInitFns") && A["runtimeInitFns"].is_array()) {
      std::ostringstream rv;
      rv << "{";
      for (const auto& v : A["runtimeInitFns"])
        if (v.is_string()) rv << ::bucle::gen::cxx_string_literal(v.get<std::string>()) << ",";
      rv << "}";
      runtimeFns = rv.str();
    }
    os << I << BNS << "impl_buchar_lower_program(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("declsField", "DECLS")) << ", "
       << runtimeFns << ");\n";
    return true;
  }

  if (op == "buchar_lower_value_decl") {
    os << I << BNS << "impl_buchar_lower_value_decl(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("nameField",  "NAME"))  << ", "
       << ::bucle::gen::cxx_string_literal(A.value("typeField",  "TYPE"))  << ", "
       << ::bucle::gen::cxx_string_literal(A.value("valueField", "VALUE")) << ");\n";
    return true;
  }

  if (op == "buchar_lower_grouped_value_decl") {
    os << I << BNS << "impl_buchar_lower_grouped_value_decl(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("namesField",  "NAMES"))  << ", "
       << ::bucle::gen::cxx_string_literal(A.value("typeField",   "TYPE"))   << ", "
       << ::bucle::gen::cxx_string_literal(A.value("valuesField", "VALUES")) << ");\n";
    return true;
  }

  if (op == "buchar_lower_def_fn") {
    os << I << BNS << "impl_buchar_lower_def_fn(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("nameField",       "NAME"))        << ", "
       << ::bucle::gen::cxx_string_literal(A.value("paramsField",     "PARAMS"))      << ", "
       << ::bucle::gen::cxx_string_literal(A.value("returnTypeField", "RETURN_TYPE")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("bodyField",       "BODY"))        << ");\n";
    return true;
  }

  if (op == "buchar_lower_return") {
    os << I << BNS << "impl_buchar_lower_return(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("valueField", "VALUE")) << ");\n";
    return true;
  }

  if (op == "buchar_lower_stmt_sequence") {
    os << I << BNS << "impl_buchar_lower_stmt_sequence(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("stmtField", "STMT")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("nextField", "NEXT")) << ");\n";
    return true;
  }

  if (op == "buchar_lower_seq_item_decl") {
    os << I << BNS << "impl_buchar_lower_seq_item_decl(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("itemField", "ITEM")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("nextField", "NEXT")) << ");\n";
    return true;
  }

  if (op == "buchar_lower_noop") {
    os << I << BNS << "impl_buchar_lower_noop(C_, node);\n";
    return true;
  }

  if (op == "buchar_lower_using") {
    os << I << BNS << "impl_buchar_lower_using(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("bodyField", "BODY")) << ");\n";
    return true;
  }

  if (op == "buchar_lower_with") {
    os << I << BNS << "impl_buchar_lower_with(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("bindingsField", "BINDINGS")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("bodyField",     "BODY"))     << ");\n";
    return true;
  }

  if (op == "buchar_lower_while") {
    os << I << BNS << "impl_buchar_lower_while(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("conditionField", "COND")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("bodyField",      "BODY")) << ");\n";
    return true;
  }

  if (op == "buchar_lower_for_in") {
    os << I << BNS << "impl_buchar_lower_for_in(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("varField",   "NAME"))  << ", "
       << ::bucle::gen::cxx_string_literal(A.value("rangeField", "RANGE")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("bodyField",  "BODY"))  << ");\n";
    return true;
  }

  if (op == "buchar_lower_rebase") {
    os << I << BNS << "impl_buchar_lower_rebase(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("bodyField", "BODY")) << ");\n";
    return true;
  }

  if (op == "buchar_lower_show") {
    os << I << BNS << "impl_buchar_lower_show(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("bodyField", "BODY")) << ");\n";
    return true;
  }

  if (op == "buchar_lower_tuple_literal") {
    os << I << BNS << "impl_buchar_lower_tuple_literal(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("elemsField", "ELEMENTS")) << ");\n";
    return true;
  }

  if (op == "buchar_lower_list_construct") {
    os << I << BNS << "impl_buchar_lower_list_construct(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("argumentsField", "ARGS")) << ");\n";
    return true;
  }

  if (op == "buchar_lower_sparsematrix_construct") {
    os << I << BNS << "impl_buchar_lower_sparsematrix_construct(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("argumentsField", "ARGS"))
       << ");\n";
    return true;
  }
  if (op == "buchar_lower_set_construct") {
    os << I << BNS << "impl_buchar_lower_set_construct(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("argumentsField", "ARGS")) << ");\n";
    return true;
  }
  if (op == "buchar_lower_assoc_construct") {
    os << I << BNS << "impl_buchar_lower_assoc_construct(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("argumentsField", "ARGS")) << ");\n";
    return true;
  }

  if (op == "buchar_lower_array_construct") {
    os << I << BNS << "impl_buchar_lower_array_construct(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("argumentsField", "ARGS")) << ");\n";
    return true;
  }

  if (op == "buchar_lower_dynarray_construct") {
    os << I << BNS << "impl_buchar_lower_dynarray_construct(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("argumentsField", "ARGS")) << ");\n";
    return true;
  }

  if (op == "buchar_lower_view_construct") {
    os << I << BNS << "impl_buchar_lower_view_construct(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("argumentsField", "ARGS")) << ");\n";
    return true;
  }

  if (op == "buchar_lower_string_slice") {
    os << I << BNS << "impl_buchar_lower_string_slice(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("specsField",  "SPECS"))  << ", "
       << ::bucle::gen::cxx_string_literal(A.value("sourceField", "SOURCE")) << ");\n";
    return true;
  }

  if (op == "buchar_lower_tuple_unpack") {
    os << I << BNS << "impl_buchar_lower_tuple_unpack(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("targetsField", "TARGETS")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("valueField",   "VALUE"))   << ");\n";
    return true;
  }

  if (op == "buchar_lower_unary_op") {
    os << I << BNS << "impl_buchar_lower_unary_op(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("operField",    "op"))      << ", "
       << ::bucle::gen::cxx_string_literal(A.value("operandField", "OPERAND")) << ");\n";
    return true;
  }

  if (op == "buchar_lower_aug_assign") {
    // BUCHAR/5-34: the augmented form routes a string or linear-algebra target
    // through the assignment engine, so it carries the same clone table the
    // plain assignment does.
    const Json& augCloneFns = A.contains("collectionCloneFns")
                                  ? A["collectionCloneFns"] : Json::object();
    os << I << BNS << "impl_buchar_lower_aug_assign(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("opField",        "op"))     << ", "
       << ::bucle::gen::cxx_string_literal(A.value("targetField",    "TARGET")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("valueField",     "VALUE"))  << ", "
       << ::bucle::gen::cxx_string_literal(A.value("setFillRangeFn", ""));
    os << ",\n" << I << "    {";
    bool firstAug = true;
    for (const auto& [k, fn] : augCloneFns.items()) {
      if (!firstAug) os << ", ";
      os << "{" << ::bucle::gen::cxx_string_literal(k) << ", "
         << ::bucle::gen::cxx_string_literal(fn.get<std::string>()) << "}";
      firstAug = false;
    }
    os << "});\n";
    return true;
  }

  if (op == "buchar_lower_subscript") {
    os << I << BNS << "impl_buchar_lower_subscript(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("objectField", "OBJECT")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("indexField",  "INDICES"))  << ");\n";
    return true;
  }

  if (op == "buchar_lower_member_expr") {
    // BUCHAR/3-28: the builtin tables, emitted as buchar_lower_call's are.
    const Json& builtinFns = A.contains("builtinFns") ? A["builtinFns"] : Json::object();
    const Json& pureFns = A.contains("pureFns") ? A["pureFns"] : Json::array();
    os << I << BNS << "impl_buchar_lower_member_expr(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("objectField", "OBJECT")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("memberField", "member_name")) << ",\n";
    os << I << "    {";
    bool firstBF = true;
    for (const auto& [k, v] : builtinFns.items()) {
      if (!firstBF) os << ", ";
      os << "{" << ::bucle::gen::cxx_string_literal(k) << ", "
         << ::bucle::gen::cxx_string_literal(v.get<std::string>()) << "}";
      firstBF = false;
    }
    os << "}";
    emit_pure_fns_argument(os, I, pureFns);
    os << ");\n";
    return true;
  }

  if (op == "buchar_lower_call") {
    const Json& builtinFns = A.contains("builtinFns") ? A["builtinFns"] : Json::object();
    const Json& pureFns = A.contains("pureFns") ? A["pureFns"] : Json::array();
    os << I << BNS << "impl_buchar_lower_call(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("calleeField",    "CALLEE")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("argumentsField", "ARGS"))   << ",\n";
    os << I << "    {";
    bool firstBF = true;
    for (const auto& [k, v] : builtinFns.items()) {
      if (!firstBF) os << ", ";
      os << "{" << ::bucle::gen::cxx_string_literal(k) << ", "
         << ::bucle::gen::cxx_string_literal(v.get<std::string>()) << "}";
      firstBF = false;
    }
    os << "}";
    emit_pure_fns_argument(os, I, pureFns);
    os << ");\n";
    return true;
  }

  if (op == "buchar_lower_binary_op") {
    os << I << BNS << "impl_buchar_lower_binary_op(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("operField",      "op"))  << ", "
       << ::bucle::gen::cxx_string_literal(A.value("lhsField",       "LHS")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("rhsField",       "RHS")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("stringConcatFn", ""))    << ", "
       << ::bucle::gen::cxx_string_literal(A.value("stringEqFn",     ""))    << ");\n";
    return true;
  }

  if (op == "buchar_lower_match") {
    os << I << BNS << "impl_buchar_lower_match(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("valueField", "VALUE")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("caseItemsField", "ITEMS")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("selectorsField", "SELECTORS")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("statementField", "BODY")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("otherwiseField", "OTHERWISE")) << ");\n";
    return true;
  }

  if (op == "buchar_lower_identifier") {
    const std::string rf = A.value("roleField", "role");
    const std::string ar = A.value("addrRole",  "assignment_target");
    const Json& inputFns2 = A.contains("inputFns") ? A["inputFns"] : Json::object();
    os << I << BNS << "impl_buchar_lower_identifier(C_, node, "
       << ::bucle::gen::cxx_string_literal(rf) << ", " << ::bucle::gen::cxx_string_literal(ar) << ",\n";
    os << I << "    {";
    bool firstIF = true;
    for (const auto& [kind, fn] : inputFns2.items()) {
      if (!firstIF) os << ", ";
      os << "{::bucle::sem::BuiltinKind::" << kind << ", "
         << ::bucle::gen::cxx_string_literal(fn.get<std::string>()) << "}";
      firstIF = false;
    }
    os << "});\n";
    return true;
  }

  if (op == "buchar_lower_ref_expr") {
    os << I << BNS << "impl_buchar_lower_ref_expr(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("operandField", "OPERAND")) << ");\n";
    return true;
  }

  if (op == "buchar_lower_assign") {
    const Json& cloneFns = A.contains("collectionCloneFns")
                               ? A["collectionCloneFns"] : Json::object();
    os << I << BNS << "impl_buchar_lower_assign(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("lhsField",          "TARGET")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("rhsField",          "VALUE"))  << ", "
       << ::bucle::gen::cxx_string_literal(A.value("setFillRangeFn",    ""));
    os << ",\n" << I << "    {";
    bool firstCF = true;
    for (const auto& [k, fn] : cloneFns.items()) {
      if (!firstCF) os << ", ";
      os << "{" << ::bucle::gen::cxx_string_literal(k) << ", "
         << ::bucle::gen::cxx_string_literal(fn.get<std::string>()) << "}";
      firstCF = false;
    }
    os << "});\n";
    return true;
  }

  return false;
}

// ---- Lowering step body emitter ----
// Emits a single call to the corresponding shared impl_* function.
// Field names / literal values from the JSON contract are baked in as
// compile-time string literals; the impl function contains all the logic.
// language: the package language key, used to route language-specific opcodes.
void emit_lower_step_body(std::ostringstream& os,
                           const ::bucle::lower::LoweringInstruction& step,
                           const std::string& language) {
  const std::string& op = step.op;
  const Json& A = step.args;
  const std::string I  = "    ";                    // indent inside exec_ method
  const std::string NS = "::bucle::lower::ops::";   // impl namespace

  if (op == "emit_const_cstr") {
    const auto& val_op = A.contains("value") ? A["value"] : Json::object();
    const std::string kind = val_op.value("kind", "");
    const std::string fromLiteralFn = A.value("stringFromLiteralFn", "");
    const char* arcOwned = A.value("arcOwned", false) ? ", true" : "";
    if (kind == "scalar_field")
      os << I << NS << "impl_emit_const_cstr(C_, node, "
         << ::bucle::gen::cxx_string_literal(val_op.value("name", "text")) << ", \"\", "
         << ::bucle::gen::cxx_string_literal(fromLiteralFn) << arcOwned << ");\n";
    else
      os << I << NS << "impl_emit_const_cstr(C_, node, \"\", "
         << ::bucle::gen::cxx_string_literal(val_op.value("value", "")) << ", "
         << ::bucle::gen::cxx_string_literal(fromLiteralFn) << arcOwned << ");\n";
    return;
  }

  if (op == "emit_const_i1") {
    const auto& val_op = A.contains("value") ? A["value"] : Json::object();
    const std::string kind = val_op.value("kind", "");
    if (kind == "scalar_field")
      os << I << NS << "impl_emit_const_i1(C_, node, "
         << ::bucle::gen::cxx_string_literal(val_op.value("name", "value")) << ", false);\n";
    else {
      const bool lit = val_op.contains("value") && val_op["value"].is_boolean()
                       ? val_op["value"].get<bool>() : false;
      os << I << NS << "impl_emit_const_i1(C_, node, \"\", "
         << (lit ? "true" : "false") << ");\n";
    }
    return;
  }

  if (op == "emit_const_char") {
    const auto& val_op = A.contains("value") ? A["value"] : Json::object();
    os << I << NS << "impl_emit_const_char(C_, node, "
       << ::bucle::gen::cxx_string_literal(val_op.value("name", "text")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("escapes", std::string("none")))
       << ");\n";
    return;
  }

  if (op == "emit_number_const") {
    os << I << NS << "impl_emit_number_const(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("valueField", "value")) << ");\n";
    return;
  }

  if (op == "load_symbol_value") {
    const std::string rf = A.value("roleField", "role");
    const std::string ar = A.value("addrRole",  "variable_assignment_lhs");
    const Json& inputFns2 = A.contains("inputFns") ? A["inputFns"] : Json::object();
    os << I << NS << "impl_load_symbol_value(C_, node, "
       << ::bucle::gen::cxx_string_literal(rf) << ", " << ::bucle::gen::cxx_string_literal(ar) << ",\n";
    os << I << "    {";
    bool firstIF = true;
    for (const auto& [kind, fn] : inputFns2.items()) {
      if (!firstIF) os << ", ";
      os << "{::bucle::sem::BuiltinKind::" << kind << ", "
         << ::bucle::gen::cxx_string_literal(fn.get<std::string>()) << "}";
      firstIF = false;
    }
    os << "},\n";
    os << I << "    " << ::bucle::gen::cxx_string_literal(A.value("stringFromLiteralFn", std::string{}));
    if (A.contains("arcOwnedResults"))
      os << ", " << (A.value("arcOwnedResults", false) ? "true" : "false");
    os << ");\n";
    return;
    (void)inputFns2;
  }

  if (op == "emit_unary_op") {
    os << I << NS << "impl_emit_unary_op(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("operField",    "oper")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("operandField", "OPERAND")) << ");\n";
    return;
  }

  if (op == "emit_binary_op") {
    os << I << NS << "impl_emit_binary_op(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("operField",       "oper")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("lhsField",        "LHS"))  << ", "
       << ::bucle::gen::cxx_string_literal(A.value("rhsField",        "RHS"))  << ", "
       << ::bucle::gen::cxx_string_literal(A.value("stringConcatFn",  ""))     << ", "
       << ::bucle::gen::cxx_string_literal(A.value("stringEqFn",      ""));
    if (A.contains("preferStringViews") || A.contains("arcOwnedStrings")) {
      os << ", " << ::bucle::gen::cxx_string_literal(A.value("intToStrFn", ""))
         << ", " << ::bucle::gen::cxx_string_literal(A.value("floatToStrFn", ""))
         << ", " << (A.value("preferStringViews", true) ? "true" : "false");
    }
    // PASCALLI/STR-PLUS: the dynamic interpreter has always read this argument;
    // the hardcoded engine must receive it too, or a language that sets it
    // leaks every `+` result in one mode only (P3).
    if (A.contains("arcOwnedStrings"))
      os << ", " << (A.value("arcOwnedStrings", false) ? "true" : "false");
    os << ");\n";
    return;
  }

  if (op == "emit_call") {
    const Json& builtinFns = A.contains("builtinFns") ? A["builtinFns"] : Json::object();
    const Json& pureFns = A.contains("pureFns") ? A["pureFns"] : Json::array();
    os << I << NS << "impl_emit_call(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("calleeField",    "CALLEE")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("argumentsField", "ARGUMENTS")) << ",\n";
    os << I << "    {";
    bool firstBF = true;
    for (const auto& [k, v] : builtinFns.items()) {
      if (!firstBF) os << ", ";
      os << "{" << ::bucle::gen::cxx_string_literal(k) << ", "
         << ::bucle::gen::cxx_string_literal(v.get<std::string>()) << "}";
      firstBF = false;
    }
    os << "}";
    emit_pure_fns_argument(os, I, pureFns);
    if (A.contains("preferStringViews") ||
        A.contains("addressInlineAggregateArgs") ||
        A.contains("arcOwnedResults")) {
      if (!pureFns.is_array() || pureFns.empty()) os << ", {}";
      os << ", " << (A.value("preferStringViews", true) ? "true" : "false");
    }
    if (A.contains("addressInlineAggregateArgs") ||
        A.contains("arcOwnedResults"))
      os << ", " << (A.value("addressInlineAggregateArgs", false) ? "true" : "false");
    if (A.contains("arcOwnedResults"))
      os << ", " << (A.value("arcOwnedResults", false) ? "true" : "false");
    os << ");\n";
    return;
  }

  if (op == "lower_assign") {
    const Json& cloneFns = A.contains("collectionCloneFns")
                               ? A["collectionCloneFns"] : Json::object();
    os << I << NS << "impl_lower_assign(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("lhsField",       "LHS")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("rhsField",       "RHS")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("setFillRangeFn", ""));
    // BUCLE/STR-APPEND-1: a `stringAppend` object follows the clone table, so
    // an empty table is spelled out when only the append is present.
    const bool hasAppend = A.contains("stringAppend");
    if (!cloneFns.empty() || hasAppend) {
      os << ",\n" << I << "    {";
      bool firstCF = true;
      for (const auto& [k, fn] : cloneFns.items()) {
        if (!firstCF) os << ", ";
        os << "{" << ::bucle::gen::cxx_string_literal(k) << ", "
           << ::bucle::gen::cxx_string_literal(fn.get<std::string>()) << "}";
        firstCF = false;
      }
      os << "}";
    }
    if (hasAppend) {
      const Json& sa = A["stringAppend"];
      os << ",\n" << I << "    " << NS << "StringAppendSpec{"
         << ::bucle::gen::cxx_string_literal(sa.value("intToStrFn",     "")) << ", "
         << ::bucle::gen::cxx_string_literal(sa.value("floatToStrFn",   "")) << ", "
         << ::bucle::gen::cxx_string_literal(
                sa.value("identifierNode", "IdentifierASTNode")) << ", "
         << ::bucle::gen::cxx_string_literal(sa.value("binaryNode",     "")) << ", "
         << ::bucle::gen::cxx_string_literal(sa.value("operField",      "")) << ", "
         << ::bucle::gen::cxx_string_literal(sa.value("lhsField",       "LHS")) << ", "
         << ::bucle::gen::cxx_string_literal(sa.value("rhsField",       "RHS")) << ", "
         << ::bucle::gen::cxx_string_literal(sa.value("callArgsField",  "")) << "}";
    }
    os << ");\n";
    return;
  }

  if (op == "lower_sequence_stmts") {
    os << I << NS << "impl_lower_sequence_stmts(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("sequenceField", "STATEMENTS")) << ");\n";
    return;
  }

  if (op == "lower_call_stmt") {
    const Json& writeFns   = A.contains("writeFns")   ? A["writeFns"]   : Json::object();
    const Json& readFns    = A.contains("readFns")    ? A["readFns"]    : Json::object();
    const Json& builtinFns = A.contains("builtinFns") ? A["builtinFns"] : Json::object();
    os << I << NS << "impl_lower_call_stmt(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("calleeField",    "CALLEE")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("argumentsField", "ARGUMENTS")) << ",\n";
    os << I << "    {";
    bool firstWF = true;
    for (const auto& [tn, fn] : writeFns.items()) {
      if (!firstWF) os << ", ";
      os << "{" << ::bucle::gen::cxx_string_literal(tn) << ", "
         << ::bucle::gen::cxx_string_literal(fn.get<std::string>()) << "}";
      firstWF = false;
    }
    os << "},\n" << I << "    " << ::bucle::gen::cxx_string_literal(A.value("newlineFn", "")) << ",\n";
    os << I << "    {";
    bool firstRF = true;
    for (const auto& [tn, fn] : readFns.items()) {
      if (!firstRF) os << ", ";
      os << "{" << ::bucle::gen::cxx_string_literal(tn) << ", "
         << ::bucle::gen::cxx_string_literal(fn.get<std::string>()) << "}";
      firstRF = false;
    }
    os << "},\n" << I << "    {";
    bool firstBF = true;
    for (const auto& [k, v] : builtinFns.items()) {
      if (!firstBF) os << ", ";
      os << "{" << ::bucle::gen::cxx_string_literal(k) << ", "
         << ::bucle::gen::cxx_string_literal(v.get<std::string>()) << "}";
      firstBF = false;
    }
    os << "}";
    if (A.contains("preferStringViews"))
      os << ", " << (A.value("preferStringViews", true) ? "true" : "false");
    os << ");\n";
    return;
  }

  if (op == "alloca_decl_idents") {
    os << I << NS << "impl_alloca_decl_idents(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("identifiersField", "IDENTIFIERS")) << ");\n";
    return;
  }

  if (op == "lower_if") {
    os << I << NS << "impl_lower_if(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("conditionField", "CONDITION"))   << ", "
       << ::bucle::gen::cxx_string_literal(A.value("thenField",      "THEN_BRANCH")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("elseField",      "ELSE_BRANCH")) << ");\n";
    return;
  }

  if (op == "lower_while") {
    os << I << NS << "impl_lower_while(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("conditionField", "CONDITION")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("bodyField",      "BODY")) << ");\n";
    return;
  }

  if (op == "lower_repeat") {
    os << I << NS << "impl_lower_repeat(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("bodyField",      "BODY")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("conditionField", "CONDITION")) << ");\n";
    return;
  }

  if (op == "lower_for") {
    os << I << NS << "impl_lower_for(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("varField",       "VARIABLE"))       << ", "
       << ::bucle::gen::cxx_string_literal(A.value("initField",      "INITIALIZATION")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("conditionField", "CONDITION"))       << ", "
       << ::bucle::gen::cxx_string_literal(A.value("bodyField",      "BODY"))            << ", "
       << ::bucle::gen::cxx_string_literal(A.value("stepValueField", "STEP_VALUE"))      << ");\n";
    return;
  }

  if (op == "lower_for_range") {
    os << I << NS << "impl_lower_for_range(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("varField",   "NAME"))  << ", "
       << ::bucle::gen::cxx_string_literal(A.value("rangeField", "RANGE")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("bodyField",  "BODY"))  << ");\n";
    return;
  }

  if (op == "lower_loop_ctrl") {
    os << I << NS << "impl_lower_loop_ctrl(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("typeField", "type")) << ");\n";
    return;
  }

  if (op == "lower_case") {
    os << I << NS << "impl_lower_case(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("valueField",     "VALUE"))       << ", "
       << ::bucle::gen::cxx_string_literal(A.value("caseItemsField", "CASE_ITEMS"))  << ", "
       << ::bucle::gen::cxx_string_literal(A.value("selectorsField", "SELECTORS"))   << ", "
       << ::bucle::gen::cxx_string_literal(A.value("statementField", "STATEMENT"))   << ", "
       << ::bucle::gen::cxx_string_literal(A.value("otherwiseField", "OTHERWISE"))   << ");\n";
    return;
  }

  if (op == "emit_goto") {
    os << I << NS << "impl_emit_goto(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("labelField", "LABEL")) << ");\n";
    return;
  }

  if (op == "lower_label_entry") {
    os << I << NS << "impl_lower_label_entry(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("labelField",    "LABEL"))     << ", "
       << ::bucle::gen::cxx_string_literal(A.value("statementField","STATEMENT")) << ");\n";
    return;
  }

  // A brace-enclosed initializer list of string literals for a vector<string>
  // op parameter; an absent key emits `{}`.
  auto emit_string_list = [&os, &I](const Json& A_, const char* key) {
    const Json& items = A_.contains(key) ? A_[key] : Json::array();
    os << I << "    {";
    bool first = true;
    for (const auto& it : items) {
      if (!first) os << ", ";
      os << ::bucle::gen::cxx_string_literal(it.get<std::string>());
      first = false;
    }
    os << "}";
  };

  if (op == "lower_program") {
    os << I << NS << "impl_lower_program(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("declarationsField", "DECLARATIONS")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("mainField",         "MAIN")) << ",\n";
    emit_string_list(A, "runtimeInitFns");
    os << ",\n";
    // BUCLE/CALLBIND-1: the subprogram-declaration node types this language
    // pre-declares before any body is lowered.
    emit_string_list(A, "routineDeclNodeTypes");
    os << ");\n";
    return;
  }

  if (op == "lower_unit") {
    os << I << NS << "impl_lower_unit(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("nameField",  "NAME"))           << ", "
       << ::bucle::gen::cxx_string_literal(A.value("implField",  "IMPLEMENTATION")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("initField",  "INITIALIZATION")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("finalField", "FINALIZATION"))   << ",\n";
    emit_string_list(A, "runtimeInitFns");
    os << ",\n";
    emit_string_list(A, "routineDeclNodeTypes");
    os << ");\n";
    return;
  }

  if (op == "lower_routine_decl") {
    os << I << NS << "impl_lower_routine_decl(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("routineKind",     "Procedure"))      << ", "
       << ::bucle::gen::cxx_string_literal(A.value("identField",      "IDENT"))          << ", "
       << ::bucle::gen::cxx_string_literal(A.value("parametersField", "PARAMETERS"))     << ", "
       << ::bucle::gen::cxx_string_literal(A.value("implField",       "IMPLEMENTATION")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("returnTypeField", "")) << ");\n";
    return;
  }

  if (op == "lower_array_access") {
    os << I << NS << "impl_lower_array_access(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("arrayVarField", "ARRAY_VAR")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("indexField",    "INDEX"))     << ", "
       << ::bucle::gen::cxx_string_literal(A.value("roleField",     "role"));
    if (A.contains("stringIndexBase"))
      os << ", " << A.value("stringIndexBase", 0LL) << "LL";
    os << ");\n";
    return;
  }

  if (op == "lower_field_access") {
    os << I << NS << "impl_lower_field_access(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("recordVarField", "RECORD_VAR")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("fieldNameField", "FIELD_NAME")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("roleField",      "role"))       << ");\n";
    return;
  }

  if (op == "lower_deref") {
    os << I << NS << "impl_lower_deref(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("ptrField",  "POINTER")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("roleField", "role"))    << ");\n";
    return;
  }

  if (op == "lower_address_of") {
    os << I << NS << "impl_lower_address_of(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("varField", "VARIABLE")) << ");\n";
    return;
  }

  if (op == "lower_nil") {
    os << I << NS << "impl_lower_nil(C_, node);\n";
    return;
  }

  // BUCLE/VARIANT-1: Tier B; the language names the type-error runtime.
  if (op == "lower_tagged_union_is") {
    os << I << NS << "impl_lower_tagged_union_is(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("valueField", "VALUE")) << ");\n";
    return;
  }

  if (op == "lower_tagged_union_as") {
    os << I << NS << "impl_lower_tagged_union_as(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("valueField",  "VALUE")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("typeErrorFn", ""))      << ");\n";
    return;
  }

  if (op == "lower_new_stmt") {
    os << I << NS << "impl_lower_new_stmt(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("ptrVarField", "POINTER_VAR")) << ");\n";
    return;
  }

  if (op == "lower_dispose_stmt") {
    os << I << NS << "impl_lower_dispose_stmt(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("ptrVarField", "POINTER_VAR")) << ");\n";
    return;
  }

  if (op == "lower_set_literal") {
    os << I << NS << "impl_lower_set_literal(C_, node, "
       << ::bucle::gen::cxx_string_literal(A.value("elementsField",  "ELEMENTS")) << ", "
       << ::bucle::gen::cxx_string_literal(A.value("setFillRangeFn", ""))         << ");\n";
    return;
  }

  // Language-specific opcodes — delegate to per-language helper.
  if (language == "bubas" && emit_lower_step_body_bubas(os, step))
    return;
  if (language == "buchar" && emit_lower_step_body_buchar(os, step))
    return;

  std::cerr << "GEN: unhandled lowering opcode '" << op
            << "' (language: " << language << ")"
            << " — add handling to emit_lower_package.cpp\n";
  std::exit(2);
}

// ---- Engine header emitter ----
std::string emit_lower_engine_header(const ::bucle::lower::LoweringPackage& pkg,
                                      const LowerEmitOptions& opt,
                                      const std::string& relPath) {
  std::ostringstream os;
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER,
         {{"FILE_PATH", relPath}, {"ACRONYM", opt.acronym}});
  const std::string guard = ::bucle::gen::make_guard(relPath);
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_OPEN, {{"GUARD", guard}});
  os << "#include <bucle/compiler/frontend/ast/ast_kernel.hpp>\n";
  os << "#include <bucle/compiler/bir/module.hpp>\n";
  os << "#include <bucle/compiler/dyn-lower/context.hpp>\n";
  os << "#include <bucle/compiler/sem/context.hpp>\n";
  os << "#include <string>\n\n";
  os << "namespace " << pkg.cppNamespace << " {\n\n";
  os << "// Entry point for the compiled-in (--hardcoded) lowering path.\n";
  os << "// Drives AST -> BIR via a generated visitor; no interpreter overhead.\n";
  os << "void generated_lower_entry(\n";
  os << "    const ::bucle::ast::BaseASTNode& root,\n";
  os << "    ::bucle::bir::Module& mod,\n";
  os << "    const ::bucle::sem::Context* sem);\n\n";
  os << "// Same as generated_lower_entry but returns any fatal lowering error\n";
  os << "// (empty = success). sourcePath is embedded in the error for diagnostics.\n";
  os << "std::string generated_lower_entry_checked(\n";
  os << "    const ::bucle::ast::BaseASTNode& root,\n";
  os << "    ::bucle::bir::Module& mod,\n";
  os << "    const ::bucle::sem::Context* sem,\n";
  os << "    const std::string& sourcePath = {});\n\n";
  os << "} // namespace " << pkg.cppNamespace << "\n\n";
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_CLOSE, {{"GUARD", guard}});
  return os.str();
}

// ---- Engine source emitter ----
std::string emit_lower_engine_source(const ::bucle::lower::LoweringPackage& pkg,
                                      const LowerEmitOptions& opt,
                                      const std::string& relPath) {
  std::ostringstream os;
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER,
         {{"FILE_PATH", relPath}, {"ACRONYM", opt.acronym}});

  // Determine language-specific context type and extra includes.
  const bool isBubas  = (pkg.language == "bubas");
  const bool isBuchar = (pkg.language == "buchar");
  const std::string contextType =
      isBubas  ? "::bucle::langs::bubas::lowering::Context"
    : isBuchar ? "::bucle::langs::buchar::lowering::Context"
               : "::bucle::lower::LoweringContext";

  os << "#include <bucle/langs/" << pkg.language << "/lowering/lowering_engine.hpp>\n";
  os << "#include <bucle/compiler/lowering/ops/lower_ops.hpp>\n";
  if (isBubas) {
    os << "#include <bucle/langs/bubas/lowering/context.hpp>\n";
    os << "#include <bucle/langs/bubas/lowering/bubas_lower_ops.hpp>\n";
  }
  if (isBuchar) {
    os << "#include <bucle/langs/buchar/lowering/context.hpp>\n";
    os << "#include <bucle/langs/buchar/lowering/lower_ops.hpp>\n";
  }
  os << "\n";
  os << "#include <bucle/compiler/frontend/ast/ast_node_factory.hpp>\n";
  os << "#include <bucle/compiler/frontend/ast/ast_kernel.hpp>\n";
  os << "#include <bucle/compiler/bir/instruction.hpp>\n";
  os << "#include <bucle/compiler/bir/module.hpp>\n";
  os << "#include <bucle/compiler/dyn-lower/context.hpp>\n";
  os << "#include <bucle/compiler/sem/builtin.hpp>\n";
  os << "#include <bucle/compiler/sem/context.hpp>\n";
  os << "#include <bucle/compiler/sem/names.hpp>\n";
  os << "#include <bucle/compiler/sem/symbol.hpp>\n";
  os << "#include <bucle/compiler/sem/type.hpp>\n\n";
  os << "#include <functional>\n";
  os << "#include <string>\n";
  os << "#include <unordered_set>\n";
  os << "#include <vector>\n\n";

  os << "namespace " << pkg.cppNamespace << " {\n";
  os << "namespace {\n\n";

  os << ::bucle::gen::tpl::LOWER_ENGINE_STATIC_HELPERS;

  // ---- GeneratedLowerer class ----
  // BUCHAR/1-52: the contract's language-wide settings, copied onto the context
  // exactly where LoweringInterpreter's constructor copies them. A language that
  // sets none renders nothing, and keeps a byte-identical engine.
  std::string contextSettings;
  if (pkg.unsignedIntegers)
    contextSettings += "    C_.unsignedIntegers=true;\n";
  if (pkg.logicalShiftRight)
    contextSettings += "    C_.logicalShiftRight=true;\n";
  if (!pkg.shortCircuitNode.empty()) {
    contextSettings += "    C_.shortCircuitNode="
        + ::bucle::gen::cxx_string_literal(pkg.shortCircuitNode) + ";\n";
    contextSettings += "    C_.shortCircuitOperField="
        + ::bucle::gen::cxx_string_literal(pkg.shortCircuitOperField) + ";\n";
    contextSettings += "    C_.shortCircuitRhsField="
        + ::bucle::gen::cxx_string_literal(pkg.shortCircuitRhsField) + ";\n";
  }
  if (!pkg.bigIntFromI64Fn.empty())
    contextSettings += "    C_.bigIntFromI64Fn="
        + ::bucle::gen::cxx_string_literal(pkg.bigIntFromI64Fn) + ";\n";
  if (!pkg.bigIntFromU64Fn.empty())
    contextSettings += "    C_.bigIntFromU64Fn="
        + ::bucle::gen::cxx_string_literal(pkg.bigIntFromU64Fn) + ";\n";
  if (!pkg.bigIntFromDecimalFn.empty())
    contextSettings += "    C_.bigIntFromDecimalFn="
        + ::bucle::gen::cxx_string_literal(pkg.bigIntFromDecimalFn) + ";\n";
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::LOWER_ENGINE_CLASS_FRAME_BEGIN,
         {{"CONTEXT_TYPE", contextType}, {"CONTEXT_SETTINGS", contextSettings}});

  // dispatchExpr — routes to exec methods for expr hooks
  os << "  void dispatchExpr(const ::bucle::ast::BaseASTNode& node) {\n";
  for (const auto& [nodeName, hook] : sortedNodeHooks(pkg)) {
    if (hook.mode != "expr") continue;
    os << "    if (node_type_matches(node," << ::bucle::gen::cxx_string_literal(nodeName) << ")) { exec_"
       << nodeName << "(node); return; }\n";
  }
  os << "  }\n\n";

  // dispatchStmt — routes to exec methods for stmt hooks
  os << "  void dispatchStmt(const ::bucle::ast::BaseASTNode& node) {\n";
  for (const auto& [nodeName, hook] : sortedNodeHooks(pkg)) {
    if (hook.mode == "expr") continue;
    os << "    if (node_type_matches(node," << ::bucle::gen::cxx_string_literal(nodeName) << ")) { exec_"
       << nodeName << "(node); return; }\n";
  }
  os << "  }\n\n";

  // Per-hook exec methods
  for (const auto& [nodeName, hook] : sortedNodeHooks(pkg)) {
    os << "  void exec_" << nodeName << "(const ::bucle::ast::BaseASTNode& node) {\n";
    for (const auto& step : hook.steps)
      emit_lower_step_body(os, step, pkg.language);
    os << "  }\n\n";
  }

  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::LOWER_ENGINE_CLASS_FRAME_END,
         {{"CONTEXT_TYPE", contextType}});
  os << "} // namespace " << pkg.cppNamespace << "\n";
  return os.str();
}

// ---- GEN-4: Tier C contract validation (site 2 — opcodeHeader existence) ----
// Verifies that when tierCOpcodes are declared in lower.json, the opcodeHeader
// referenced in extensions actually exists on disk.  Exits non-zero if not.
static void validate_tier_c_contract(const ::bucle::lower::LoweringPackage& pkg) {
  if (!pkg.raw.contains("tierCOpcodes") || !pkg.raw.at("tierCOpcodes").is_array()
      || pkg.raw.at("tierCOpcodes").empty())
    return;  // no Tier C ops declared — nothing to check

  if (!pkg.raw.contains("extensions") || !pkg.raw.at("extensions").is_object())
    return;  // no extensions block — cannot check

  const auto& ext = pkg.raw.at("extensions");
  if (!ext.contains("opcodeHeader") || !ext.at("opcodeHeader").is_string())
    return;  // no opcodeHeader declared — cannot check

  const std::string hdr = ext.at("opcodeHeader").get<std::string>();
  // opcodeHeader is an include-style path, e.g.
  // "bucle/langs/bubas/lowering/bubas_lower_ops.hpp"
  // The file lives under languages/<lang>/lowering/include/<hdr>.
  const fs::path hdrPath = fs::path("languages") / pkg.language
                           / "lowering" / "include" / hdr;
  if (!fs::exists(hdrPath)) {
    std::cerr << "GEN: Tier C contract violation (site 2) for language '"
              << pkg.language << "':\n"
              << "  extensions.opcodeHeader not found on disk: "
              << hdrPath.string() << "\n"
              << "  Declared in " << pkg.language
              << "_lower.json under extensions.opcodeHeader.\n"
              << "  Complete the GEN-6/7 migration to create this header.\n";
    std::exit(2);
  }
}

} // namespace

bool emit_lower_from_package(const ::bucle::lower::LoweringPackage& package,
                              const LowerEmitOptions& opt,
                              LowerEmitResult* result,
                              std::string* err) {
  validate_tier_c_contract(package);  // GEN-4: exits non-zero on violation

  const fs::path outRoot(opt.outRoot);
  const fs::path includeDir =
      outRoot / "include" / "bucle" / "langs" / package.language / "lowering";
  const fs::path srcDir = outRoot / "src";

  std::string fsErr;
  if (!::bucle::cli::fsutil::ensure_dir(includeDir, &fsErr)) {
    if (err) *err = fsErr; return false;
  }
  if (!::bucle::cli::fsutil::ensure_dir(srcDir, &fsErr)) {
    if (err) *err = fsErr; return false;
  }

  const fs::path packageHeaderPath  = includeDir / "package.hpp";
  const fs::path packageSourcePath  = srcDir / "package.cpp";
  const fs::path engineHeaderPath   = includeDir / "lowering_engine.hpp";
  const fs::path engineSourcePath   = srcDir / "lowering_engine.cpp";

  if (!write_text_file(packageHeaderPath,
                       emit_package_header(package, opt, package_header_rel(package)),
                       err)) { return false; }
  if (!write_text_file(packageSourcePath,
                       emit_package_source(package, opt, package_source_rel(package)),
                       err)) { return false; }
  if (!write_text_file(engineHeaderPath,
                       emit_lower_engine_header(package, opt, engine_header_rel(package)),
                       err)) { return false; }
  if (!write_text_file(engineSourcePath,
                       emit_lower_engine_source(package, opt, engine_source_rel(package)),
                       err)) { return false; }

  if (result) {
    result->outputs = {
      packageHeaderPath.string(),
      packageSourcePath.string(),
      engineHeaderPath.string(),
      engineSourcePath.string()
    };
  }
  return true;
}

} // namespace bucle::cppgen::lowergen
