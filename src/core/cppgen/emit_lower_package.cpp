// =============================================
// File: src/core/cppgen/emit_lower_package.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/cppgen/emit_lower_package.hpp>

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

std::string emit_package_header(const ::bucle::lower::LoweringPackage& pkg,
                                const LowerEmitOptions& opt,
                                const std::string& relPath) {
  std::ostringstream os;
  emit_banner(os, relPath, opt.acronym);
  const std::string guard = make_guard(relPath);
  os << "#ifndef " << guard << "\n";
  os << "#define " << guard << "\n\n";
  os << "#include <bucle/lower/package.hpp>\n\n";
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
  os << "#include <bucle/lower/execution.hpp>\n";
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

  // Auto-register on startup so runLoweringPipeline finds the pre-built package.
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

  const fs::path packageHeaderPath = includeDir / "package.hpp";
  const fs::path packageSourcePath = srcDir / "package.cpp";

  if (!write_text_file(packageHeaderPath,
                       emit_package_header(package, opt, package_header_rel(package)),
                       err)) {
    return false;
  }
  if (!write_text_file(packageSourcePath,
                       emit_package_source(package, opt, package_source_rel(package)),
                       err)) {
    return false;
  }

  if (result) {
    result->outputs = {
      packageHeaderPath.string(),
      packageSourcePath.string()
    };
  }
  return true;
}

} // namespace bucle::cppgen::lowergen
