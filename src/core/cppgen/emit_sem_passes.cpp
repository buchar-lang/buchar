// =============================================
// File: src\core\cppgen\emit_sem_passes.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/cppgen/emit_sem_passes.hpp>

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
    if (!std::isalnum(ch)) {
      up = true;
      continue;
    }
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

std::string emit_package_header(const ::bucle::sem::SemanticPackage& package,
                                const SemEmitOptions& opt,
                                const std::string& relPath) {
  std::ostringstream os;
  emit_banner(os, relPath, opt.acronym);
  const std::string guard = make_guard(relPath);
  os << "#ifndef " << guard << "\n";
  os << "#define " << guard << "\n\n";
  os << "#include <bucle/sem/package.hpp>\n\n";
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

std::string emit_passes_source(const ::bucle::sem::SemanticPackage& package,
                               const SemEmitOptions& opt,
                               const std::string& relPath) {
  std::ostringstream os;
  emit_banner(os, relPath, opt.acronym);
  os << "#include <bucle/langs/" << package.language << "/sem/package.hpp>\n";
  os << "#include <bucle/langs/" << package.language << "/sem/passes.hpp>\n\n";
  os << "#include <bucle/passes/ast_pass.hpp>\n";
  os << "#include <bucle/passes/registry.hpp>\n";
  os << "#include <bucle/sem/interpreter.hpp>\n\n";
  os << "#include <memory>\n";
  os << "#include <string>\n";
  os << "#include <vector>\n\n";
  os << "namespace " << package.cppNamespace << " {\n";
  os << "namespace {\n\n";
  os << "bool run_generated_pass(std::size_t passIndex,\n";
  os << "                        ::bucle::ast::BaseASTNode& root,\n";
  os << "                        ::bucle::passes::ASTPassContext& ctx) {\n";
  os << "  if (!ctx.sem) return true;\n";
  os << "  const auto& package = get_" << package.language << "_semantic_package();\n";
  os << "  if (passIndex >= package.passes.size()) return false;\n";
  os << "  ::bucle::sem::prepareSemanticContextForPackage(package, *ctx.sem);\n";
  os << "  std::vector<const ::bucle::sem::SemanticPass*> executionOrder;\n";
  os << "  executionOrder.push_back(&package.passes[passIndex]);\n";
  os << "  std::string err;\n";
  os << "  return ::bucle::sem::executeSemanticPassOrder(package, root, *ctx.sem, executionOrder, err);\n";
  os << "}\n\n";

  for (std::size_t i = 0; i < package.passes.size(); ++i) {
    const auto& pass = package.passes[i];
    const std::string className = pass_class_name(package.language, pass.name);
    os << "class " << className << " final : public ::bucle::passes::ASTPass {\n";
    os << "public:\n";
    os << "  const char* name() const override { return " << cxx_string_literal(className) << "; }\n";
    os << "  bool run(::bucle::ast::BaseASTNode& root, ::bucle::passes::ASTPassContext& ctx) override {\n";
    os << "    return run_generated_pass(" << i << ", root, ctx);\n";
    os << "  }\n";
    os << "};\n\n";
  }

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
  const fs::path passesHeaderPath = includeDir / "passes.hpp";
  const fs::path packageSourcePath = srcDir / "package.cpp";
  const fs::path passesSourcePath = srcDir / "passes.cpp";

  if (!write_text_file(packageHeaderPath,
                       emit_package_header(package, opt, package_header_rel_path(package)),
                       err)) {
    return false;
  }
  if (!write_text_file(passesHeaderPath,
                       emit_passes_header(package, opt, passes_header_rel_path(package)),
                       err)) {
    return false;
  }
  if (!write_text_file(packageSourcePath,
                       emit_package_source(package, opt, package_source_rel_path(package)),
                       err)) {
    return false;
  }
  if (!write_text_file(passesSourcePath,
                       emit_passes_source(package, opt, passes_source_rel_path(package)),
                       err)) {
    return false;
  }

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
