// =============================================
// File: src/gen/emit_lower_package.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/gen/emit_lower_package.hpp>

#include <bucle/util/fs_utils.hpp>

#include <algorithm>
#include <cctype>
#include <filesystem>
#include <fstream>
#include <sstream>
#include <string>
#include <vector>

namespace fs = std::filesystem;

namespace bucle::cppgen::lowergen {
namespace {

std::string make_guard(std::string s) {
  for (char& ch : s) {
    const unsigned char u = static_cast<unsigned char>(ch);
    ch = std::isalnum(u) ? static_cast<char>(std::toupper(u)) : '_';
  }
  return s;
}

std::string cxx_string_literal(const std::string& text) {
  std::ostringstream os;
  os << '"';
  for (char ch : text) {
    switch (ch) {
      case '\\': os << "\\\\"; break;
      case '"':  os << "\\\""; break;
      case '\n': os << "\\n";  break;
      case '\r': os << "\\r";  break;
      case '\t': os << "\\t";  break;
      default:   os << ch;     break;
    }
  }
  os << '"';
  return os.str();
}

std::string json_expr(const nlohmann::json& value) {
  return "::nlohmann::json::parse(" + cxx_string_literal(value.dump()) + ")";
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

bool write_text_file(const fs::path& path, const std::string& body, std::string* err) {
  std::string fsErr;
  if (!::bucle::cli::fsutil::ensure_parent_dir(path, &fsErr)) {
    if (err) *err = fsErr; return false;
  }
  std::ofstream out(path, std::ios::binary | std::ios::trunc);
  if (!out) {
    if (err) *err = "Cannot open output file: " + path.string(); return false;
  }
  out << body;
  if (!out) {
    if (err) *err = "Failed to write output file: " + path.string(); return false;
  }
  return true;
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

// ---- Existing package emitters (unchanged) ----

std::string emit_package_header(const ::bucle::lower::LoweringPackage& pkg,
                                const LowerEmitOptions& opt,
                                const std::string& relPath) {
  std::ostringstream os;
  emit_banner(os, relPath, opt.acronym);
  const std::string guard = make_guard(relPath);
  os << "#ifndef " << guard << "\n";
  os << "#define " << guard << "\n\n";
  os << "#include <bucle/compiler/dyn-lower/package.hpp>\n\n";
  os << "namespace " << pkg.cppNamespace << " {\n\n";
  os << "const ::bucle::lower::LoweringPackage& get_" << pkg.language << "_lowering_package();\n\n";
  os << "} // namespace " << pkg.cppNamespace << "\n\n";
  os << "#endif // " << guard << "\n";
  return os.str();
}

std::string emit_package_source(const ::bucle::lower::LoweringPackage& pkg,
                                const LowerEmitOptions& opt,
                                const std::string& relPath) {
  std::ostringstream os;
  emit_banner(os, relPath, opt.acronym);
  os << "#include <bucle/langs/" << pkg.language << "/lowering/package.hpp>\n\n";
  os << "#include <bucle/compiler/dyn-lower/execution.hpp>\n";
  os << "#include <nlohmann/json.hpp>\n\n";
  os << "namespace " << pkg.cppNamespace << " {\n";
  os << "namespace {\n\n";
  os << "::bucle::lower::LoweringPackage build_package() {\n";
  os << "  ::bucle::lower::LoweringPackage package;\n";
  os << "  package.language = " << cxx_string_literal(pkg.language) << ";\n";
  os << "  package.contractVersion = " << pkg.contractVersion << ";\n";
  os << "  package.cppNamespace = " << cxx_string_literal(pkg.cppNamespace) << ";\n";
  os << "  package.generatedOutRoot = " << cxx_string_literal(pkg.generatedOutRoot) << ";\n";
  os << "  package.hooksDecl = " << json_expr(pkg.hooksDecl) << ";\n\n";

  for (const auto& [nodeName, hook] : pkg.nodeHooks) {
    os << "  {\n";
    os << "    ::bucle::lower::LoweringNodeHook hook;\n";
    os << "    hook.mode = " << cxx_string_literal(hook.mode) << ";\n";
    os << "    hook.hook = " << cxx_string_literal(hook.hook) << ";\n";
    for (const auto& step : hook.steps) {
      os << "    {\n";
      os << "      ::bucle::lower::LoweringInstruction step;\n";
      os << "      step.op = " << cxx_string_literal(step.op) << ";\n";
      os << "      step.args = " << json_expr(step.args) << ";\n";
      os << "      hook.steps.push_back(std::move(step));\n";
      os << "    }\n";
    }
    os << "    package.nodeHooks[" << cxx_string_literal(nodeName) << "] = std::move(hook);\n";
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
  os << "      " << cxx_string_literal(pkg.language) << ",\n";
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

// ---- Lowering step body emitter ----
// Emits a single call to the corresponding shared impl_* function.
// Field names / literal values from the JSON contract are baked in as
// compile-time string literals; the impl function contains all the logic.
void emit_lower_step_body(std::ostringstream& os,
                           const ::bucle::lower::LoweringInstruction& step) {
  const std::string& op = step.op;
  const Json& A = step.args;
  const std::string I  = "    ";                    // indent inside exec_ method
  const std::string NS = "::bucle::lower::ops::";   // impl namespace

  if (op == "emit_const_cstr") {
    const auto& val_op = A.contains("value") ? A["value"] : Json::object();
    const std::string kind = val_op.value("kind", "");
    if (kind == "scalar_field")
      os << I << NS << "impl_emit_const_cstr(C_, node, "
         << cxx_string_literal(val_op.value("name", "text")) << ", \"\");\n";
    else
      os << I << NS << "impl_emit_const_cstr(C_, node, \"\", "
         << cxx_string_literal(val_op.value("value", "")) << ");\n";
    return;
  }

  if (op == "emit_const_i1") {
    const auto& val_op = A.contains("value") ? A["value"] : Json::object();
    const std::string kind = val_op.value("kind", "");
    if (kind == "scalar_field")
      os << I << NS << "impl_emit_const_i1(C_, node, "
         << cxx_string_literal(val_op.value("name", "value")) << ", false);\n";
    else {
      const bool lit = val_op.contains("value") && val_op["value"].is_boolean()
                       ? val_op["value"].get<bool>() : false;
      os << I << NS << "impl_emit_const_i1(C_, node, \"\", "
         << (lit ? "true" : "false") << ");\n";
    }
    return;
  }

  if (op == "emit_number_const") {
    os << I << NS << "impl_emit_number_const(C_, node, "
       << cxx_string_literal(A.value("valueField", "value")) << ");\n";
    return;
  }

  if (op == "load_symbol_value") {
    const std::string rf = A.value("roleField", "role");
    const std::string ar = A.value("addrRole",  "variable_assignment_lhs");
    const Json& inputFns2 = A.contains("inputFns") ? A["inputFns"] : Json::object();
    os << I << NS << "impl_load_symbol_value(C_, node, "
       << cxx_string_literal(rf) << ", " << cxx_string_literal(ar) << ",\n";
    os << I << "    {";
    bool firstIF = true;
    for (const auto& [kind, fn] : inputFns2.items()) {
      if (!firstIF) os << ", ";
      os << "{::bucle::sem::BuiltinKind::" << kind << ", "
         << cxx_string_literal(fn.get<std::string>()) << "}";
      firstIF = false;
    }
    os << "});\n";
    return;
    (void)inputFns2;
  }

  if (op == "emit_unary_op") {
    os << I << NS << "impl_emit_unary_op(C_, node, "
       << cxx_string_literal(A.value("operField",    "oper")) << ", "
       << cxx_string_literal(A.value("operandField", "OPERAND")) << ");\n";
    return;
  }

  if (op == "emit_binary_op") {
    os << I << NS << "impl_emit_binary_op(C_, node, "
       << cxx_string_literal(A.value("operField", "oper")) << ", "
       << cxx_string_literal(A.value("lhsField",  "LHS"))  << ", "
       << cxx_string_literal(A.value("rhsField",  "RHS"))  << ");\n";
    return;
  }

  if (op == "emit_call") {
    os << I << NS << "impl_emit_call(C_, node, "
       << cxx_string_literal(A.value("calleeField",    "CALLEE")) << ", "
       << cxx_string_literal(A.value("argumentsField", "ARGUMENTS")) << ");\n";
    return;
  }

  if (op == "lower_assign") {
    os << I << NS << "impl_lower_assign(C_, node, "
       << cxx_string_literal(A.value("lhsField", "LHS")) << ", "
       << cxx_string_literal(A.value("rhsField", "RHS")) << ");\n";
    return;
  }

  if (op == "lower_sequence_stmts") {
    os << I << NS << "impl_lower_sequence_stmts(C_, node, "
       << cxx_string_literal(A.value("sequenceField", "STATEMENTS")) << ");\n";
    return;
  }

  if (op == "lower_call_stmt") {
    const Json& writeFns = A.contains("writeFns") ? A["writeFns"] : Json::object();
    os << I << NS << "impl_lower_call_stmt(C_, node, "
       << cxx_string_literal(A.value("calleeField",    "CALLEE")) << ", "
       << cxx_string_literal(A.value("argumentsField", "ARGUMENTS")) << ",\n";
    os << I << "    {";
    bool firstWF = true;
    for (const auto& [tn, fn] : writeFns.items()) {
      if (!firstWF) os << ", ";
      os << "{" << cxx_string_literal(tn) << ", "
         << cxx_string_literal(fn.get<std::string>()) << "}";
      firstWF = false;
    }
    os << "},\n" << I << "    " << cxx_string_literal(A.value("newlineFn", "")) << ");\n";
    return;
  }

  if (op == "alloca_decl_idents") {
    os << I << NS << "impl_alloca_decl_idents(C_, node, "
       << cxx_string_literal(A.value("identifiersField", "IDENTIFIERS")) << ");\n";
    return;
  }

  if (op == "lower_if") {
    os << I << NS << "impl_lower_if(C_, node, "
       << cxx_string_literal(A.value("conditionField", "CONDITION"))   << ", "
       << cxx_string_literal(A.value("thenField",      "THEN_BRANCH")) << ", "
       << cxx_string_literal(A.value("elseField",      "ELSE_BRANCH")) << ");\n";
    return;
  }

  if (op == "lower_while") {
    os << I << NS << "impl_lower_while(C_, node, "
       << cxx_string_literal(A.value("conditionField", "CONDITION")) << ", "
       << cxx_string_literal(A.value("bodyField",      "BODY")) << ");\n";
    return;
  }

  if (op == "lower_repeat") {
    os << I << NS << "impl_lower_repeat(C_, node, "
       << cxx_string_literal(A.value("bodyField",      "BODY")) << ", "
       << cxx_string_literal(A.value("conditionField", "CONDITION")) << ");\n";
    return;
  }

  if (op == "lower_for") {
    os << I << NS << "impl_lower_for(C_, node, "
       << cxx_string_literal(A.value("varField",       "VARIABLE"))       << ", "
       << cxx_string_literal(A.value("initField",      "INITIALIZATION")) << ", "
       << cxx_string_literal(A.value("conditionField", "CONDITION"))       << ", "
       << cxx_string_literal(A.value("bodyField",      "BODY"))            << ", "
       << cxx_string_literal(A.value("stepValueField", "STEP_VALUE"))      << ");\n";
    return;
  }

  if (op == "lower_loop_ctrl") {
    os << I << NS << "impl_lower_loop_ctrl(C_, node, "
       << cxx_string_literal(A.value("typeField", "type")) << ");\n";
    return;
  }

  if (op == "lower_case") {
    os << I << NS << "impl_lower_case(C_, node, "
       << cxx_string_literal(A.value("valueField",     "VALUE"))       << ", "
       << cxx_string_literal(A.value("caseItemsField", "CASE_ITEMS"))  << ", "
       << cxx_string_literal(A.value("selectorsField", "SELECTORS"))   << ", "
       << cxx_string_literal(A.value("statementField", "STATEMENT"))   << ", "
       << cxx_string_literal(A.value("otherwiseField", "OTHERWISE"))   << ");\n";
    return;
  }

  if (op == "emit_goto") {
    os << I << NS << "impl_emit_goto(C_, node, "
       << cxx_string_literal(A.value("labelField", "LABEL")) << ");\n";
    return;
  }

  if (op == "lower_label_entry") {
    os << I << NS << "impl_lower_label_entry(C_, node, "
       << cxx_string_literal(A.value("labelField",    "LABEL"))     << ", "
       << cxx_string_literal(A.value("statementField","STATEMENT")) << ");\n";
    return;
  }

  if (op == "lower_program") {
    os << I << NS << "impl_lower_program(C_, node, "
       << cxx_string_literal(A.value("declarationsField", "DECLARATIONS")) << ", "
       << cxx_string_literal(A.value("mainField",         "MAIN")) << ");\n";
    return;
  }

  if (op == "lower_routine_decl") {
    os << I << NS << "impl_lower_routine_decl(C_, node, "
       << cxx_string_literal(A.value("routineKind",     "Procedure"))      << ", "
       << cxx_string_literal(A.value("identField",      "IDENT"))          << ", "
       << cxx_string_literal(A.value("parametersField", "PARAMETERS"))     << ", "
       << cxx_string_literal(A.value("implField",       "IMPLEMENTATION")) << ", "
       << cxx_string_literal(A.value("returnTypeField", "")) << ");\n";
    return;
  }

  if (op == "lower_array_access") {
    os << I << NS << "impl_lower_array_access(C_, node, "
       << cxx_string_literal(A.value("arrayVarField", "ARRAY_VAR")) << ", "
       << cxx_string_literal(A.value("indexField",    "INDEX"))     << ", "
       << cxx_string_literal(A.value("roleField",     "role"))      << ");\n";
    return;
  }

  os << I << "// Unhandled lowering opcode: " << op << "\n";
}

// ---- Engine header emitter ----
std::string emit_lower_engine_header(const ::bucle::lower::LoweringPackage& pkg,
                                      const LowerEmitOptions& opt,
                                      const std::string& relPath) {
  std::ostringstream os;
  emit_banner(os, relPath, opt.acronym);
  const std::string guard = make_guard(relPath);
  os << "#ifndef " << guard << "\n";
  os << "#define " << guard << "\n\n";
  os << "#include <bucle/compiler/frontend/ast/ast_kernel.hpp>\n";
  os << "#include <bucle/compiler/bir/module.hpp>\n";
  os << "#include <bucle/compiler/dyn-lower/context.hpp>\n";
  os << "#include <bucle/compiler/sem/context.hpp>\n\n";
  os << "namespace " << pkg.cppNamespace << " {\n\n";
  os << "// Entry point for the compiled-in (--hardcoded) lowering path.\n";
  os << "// Drives AST -> BIR via a generated visitor; no interpreter overhead.\n";
  os << "void generated_lower_entry(\n";
  os << "    const ::bucle::ast::BaseASTNode& root,\n";
  os << "    ::bucle::bir::Module& mod,\n";
  os << "    const ::bucle::sem::Context* sem);\n\n";
  os << "} // namespace " << pkg.cppNamespace << "\n\n";
  os << "#endif // " << guard << "\n";
  return os.str();
}

// ---- Engine source emitter ----
std::string emit_lower_engine_source(const ::bucle::lower::LoweringPackage& pkg,
                                      const LowerEmitOptions& opt,
                                      const std::string& relPath) {
  std::ostringstream os;
  emit_banner(os, relPath, opt.acronym);

  os << "#include <bucle/langs/" << pkg.language << "/lowering/lowering_engine.hpp>\n";
  os << "#include <bucle/compiler/lowering/ops/lower_ops.hpp>\n\n";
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

  // Dispatch-level helpers — exec methods call impl_* functions from lower_ops.hpp;
  // only helpers used by the dispatch mechanism (lowerExprTree, lowerStatement, dispatch*)
  // are emitted here. Per-opcode helpers live in lower_ops.cpp.
  os << "static void collect_post_order_impl(\n";
  os << "    const ::bucle::ast::BaseASTNode* node,\n";
  os << "    std::vector<const ::bucle::ast::BaseASTNode*>& result,\n";
  os << "    std::unordered_set<const ::bucle::ast::BaseASTNode*>& seen) {\n";
  os << "  if (!node || !seen.insert(node).second) return;\n";
  os << "  for (const auto& fd : node->getFieldDescriptors()) {\n";
  os << "    ::bucle::ast::FieldRole role = fd.role;\n";
  os << "    if (role==::bucle::ast::FieldRole::Auto && fd.getterAny)\n";
  os << "      role = ::bucle::ast::FieldRole::Child;\n";
  os << "    if (role!=::bucle::ast::FieldRole::Child || !fd.getterAny) continue;\n";
  os << "    void* raw = nullptr;\n";
  os << "    if (!fd.getterAny(const_cast<::bucle::ast::BaseASTNode*>(node),raw)||!raw) continue;\n";
  os << "    collect_post_order_impl(static_cast<const ::bucle::ast::BaseASTNode*>(raw),result,seen);\n";
  os << "  }\n";
  os << "  result.push_back(node);\n";
  os << "}\n\n";

  os << "static std::vector<const ::bucle::ast::BaseASTNode*>\n";
  os << "collect_post_order(const ::bucle::ast::BaseASTNode& root) {\n";
  os << "  std::vector<const ::bucle::ast::BaseASTNode*> result;\n";
  os << "  std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;\n";
  os << "  collect_post_order_impl(&root,result,seen);\n";
  os << "  return result;\n";
  os << "}\n\n";

  os << "static bool block_has_terminator(const ::bucle::bir::BasicBlock* BB) {\n";
  os << "  if (!BB || BB->insts.empty()) return false;\n";
  os << "  const auto op = BB->insts.back().op;\n";
  os << "  return op==::bucle::bir::Op::Ret||op==::bucle::bir::Op::Br||op==::bucle::bir::Op::CondBr;\n";
  os << "}\n\n";

  os << "static bool node_type_matches(\n";
  os << "    const ::bucle::ast::BaseASTNode& node, const std::string& key) {\n";
  os << "  std::string actual;\n";
  os << "  if (!::bucle::ast::ASTNodeFactory::tryGetTypeNameById(node.nodeTypeId(),actual)) return false;\n";
  os << "  if (actual==key) return true;\n";
  os << "  const std::string suffix=\"::\"+key;\n";
  os << "  if (actual.size()>suffix.size())\n";
  os << "    return actual.compare(actual.size()-suffix.size(),suffix.size(),suffix)==0;\n";
  os << "  return false;\n";
  os << "}\n\n";

  // ---- GeneratedLowerer class ----
  os << "class GeneratedLowerer {\n";
  os << "public:\n";
  os << "  explicit GeneratedLowerer(::bucle::lower::LoweringContext& C) : C_(C) {\n";
  os << "    C_.lowerExprCallback=[this](const ::bucle::ast::BaseASTNode* n){lowerExprTree(n);};\n";
  os << "    C_.lowerStmtCallback=[this](const ::bucle::ast::BaseASTNode* n){lowerStatement(n);};\n";
  os << "  }\n";
  os << "  ~GeneratedLowerer() {\n";
  os << "    C_.lowerExprCallback=nullptr; C_.lowerStmtCallback=nullptr;\n";
  os << "  }\n\n";

  os << "  void lowerExprTree(const ::bucle::ast::BaseASTNode* root) {\n";
  os << "    if (!root) return;\n";
  os << "    auto nodes=collect_post_order(*root);\n";
  os << "    for (const auto* n:nodes) dispatchExpr(*n);\n";
  os << "  }\n\n";

  os << "  void lowerStatement(const ::bucle::ast::BaseASTNode* stmt) {\n";
  os << "    if (!stmt) return;\n";
  os << "    if (block_has_terminator(C_.B.BB)) {\n";
  os << "      if (!node_type_matches(*stmt,\"LabelEntryPointASTNode\")) return;\n";
  os << "    }\n";
  os << "    dispatchStmt(*stmt);\n";
  os << "  }\n\n";

  // dispatchExpr — routes to exec methods for expr hooks
  os << "  void dispatchExpr(const ::bucle::ast::BaseASTNode& node) {\n";
  for (const auto& [nodeName, hook] : pkg.nodeHooks) {
    if (hook.mode != "expr") continue;
    os << "    if (node_type_matches(node," << cxx_string_literal(nodeName) << ")) { exec_"
       << nodeName << "(node); return; }\n";
  }
  os << "  }\n\n";

  // dispatchStmt — routes to exec methods for stmt hooks
  os << "  void dispatchStmt(const ::bucle::ast::BaseASTNode& node) {\n";
  for (const auto& [nodeName, hook] : pkg.nodeHooks) {
    if (hook.mode == "expr") continue;
    os << "    if (node_type_matches(node," << cxx_string_literal(nodeName) << ")) { exec_"
       << nodeName << "(node); return; }\n";
  }
  os << "  }\n\n";

  // Per-hook exec methods
  for (const auto& [nodeName, hook] : pkg.nodeHooks) {
    os << "  void exec_" << nodeName << "(const ::bucle::ast::BaseASTNode& node) {\n";
    for (const auto& step : hook.steps)
      emit_lower_step_body(os, step);
    os << "  }\n\n";
  }

  os << "private:\n";
  os << "  ::bucle::lower::LoweringContext& C_;\n";
  os << "};\n\n";

  os << "} // namespace\n\n";

  // ---- generated_lower_entry ----
  os << "void generated_lower_entry(\n";
  os << "    const ::bucle::ast::BaseASTNode& root,\n";
  os << "    ::bucle::bir::Module& mod,\n";
  os << "    const ::bucle::sem::Context* sem) {\n";
  os << "  ::bucle::lower::LoweringContext C(mod, sem);\n";
  os << "  GeneratedLowerer lowerer(C);\n";
  os << "  lowerer.lowerStatement(&root);\n";
  os << "}\n\n";

  os << "} // namespace " << pkg.cppNamespace << "\n";
  return os.str();
}

} // namespace

bool emit_lower_from_package(const ::bucle::lower::LoweringPackage& package,
                              const LowerEmitOptions& opt,
                              LowerEmitResult* result,
                              std::string* err) {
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
