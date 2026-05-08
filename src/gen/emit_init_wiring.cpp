// =============================================
// File: src/core/cppgen/emit_init_wiring.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/gen/emit_init_wiring.hpp>

#include <bucle/util/fs_utils.hpp>

#include <algorithm>
#include <cctype>
#include <filesystem>
#include <fstream>
#include <sstream>
#include <string>
#include <vector>

namespace fs = std::filesystem;

namespace bucle::cppgen::initgen {
namespace {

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

std::string upper_id(const std::string& text) {
  std::string out;
  for (const unsigned char ch : text)
    out.push_back(std::isalnum(ch) ? static_cast<char>(std::toupper(ch)) : '_');
  return out;
}

std::string cxx_string_literal(const std::string& text) {
  std::ostringstream os;
  os << '"';
  for (char ch : text) {
    switch (ch) {
      case '\\': os << "\\\\"; break;
      case '"':  os << "\\\""; break;
      default:   os << ch;     break;
    }
  }
  os << '"';
  return os.str();
}

bool write_text_file(const fs::path& path, const std::string& body, std::string* err) {
  std::string fsErr;
  if (!::bucle::cli::fsutil::ensure_parent_dir(path, &fsErr)) {
    if (err) *err = fsErr; return false;
  }
  std::ofstream out(path, std::ios::binary | std::ios::trunc);
  if (!out) { if (err) *err = "Cannot open: " + path.string(); return false; }
  out << body;
  if (!out) { if (err) *err = "Write failed: " + path.string(); return false; }
  return true;
}

void emit_banner(std::ostringstream& os, const std::string& relPath,
                 const std::string& acronym) {
  os << "// =============================================\n";
  os << "// File: " << relPath << "\n";
  os << "// =============================================\n";
  os << "// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory\n";
  if (!acronym.empty()) os << "// " << acronym << "\n";
  os << "\n";
}

// ---- Generate <lang>_control_panel.cpp ----
std::string emit_control_panel(const InitEmitOptions& opt) {
  const std::string& lang = opt.language;
  const std::string langNs = "bucle::langs::" + lang;
  const std::string langPfx = pascal_case(lang);
  const std::string relPath = "languages\\" + lang + "\\interface\\src\\" + lang + "_control_panel.cpp";

  std::ostringstream os;
  emit_banner(os, relPath, opt.acronym);

  os << "#include <bucle/compiler/frontend/lang/language_init.hpp>\n";
  os << "#include <bucle/compiler/lowering/ast_to_bir.hpp>\n";
  os << "#include <bucle/langs/" << lang << "/interface/lowering_entrypoint.hpp>\n";
  os << "#include <bucle/langs/" << lang << "/sem/passes.hpp>\n";
  os << "#include <bucle/compiler/sem/passes/pass_plan.hpp>\n";
  os << "#include <bucle/compiler/sem/passes/basic_ast_passes.hpp>\n\n";

  os << "namespace {\n\n";
  os << "static void register_" << lang << "_language() {\n";
  os << "    bucle::passes::register_basic_ast_passes();\n";
  os << "    ::" << langNs << "::sem::register_" << lang << "_semantic_passes();\n\n";
  os << "    bucle::lowering::registerAstToBirLowerer(\n";
  os << "      " << cxx_string_literal(lang) << ",\n";
  os << "      &::" << langNs << "::lowering::lower_ast_to_bir_entrypoint);\n\n";

  // Pass aliases
  if (opt.passAliases.is_object()) {
    for (const auto& [shortName, suffix] : opt.passAliases.items()) {
      const std::string className = langPfx + suffix.get<std::string>() + "AST";
      os << "    bucle::passes::registerAstPassAlias(\n";
      os << "      " << cxx_string_literal(lang) << ", "
         << cxx_string_literal(shortName) << ", "
         << cxx_string_literal(className) << ");\n";
    }
  }

  // Default pass plan
  if (!opt.defaultPlan.empty()) {
    os << "\n    bucle::passes::registerDefaultAstPassPlan(" << cxx_string_literal(lang) << ",\n";
    os << "        {";
    for (std::size_t i = 0; i < opt.defaultPlan.size(); ++i) {
      if (i) os << ", ";
      os << " " << cxx_string_literal(opt.defaultPlan[i]);
    }
    os << " });\n";
  }

  os << "}\n\n";
  os << "} // namespace\n\n";
  os << "BUCLE_REGISTER_LANGUAGE_INIT(" << cxx_string_literal(lang) << ", register_" << lang << "_language)\n";
  return os.str();
}

// ---- Generate provider_adapter.cpp ----
std::string emit_provider_adapter(const InitEmitOptions& opt) {
  const std::string& lang = opt.language;
  const std::string langNs = "bucle::langs::" + lang;
  const std::string langPfx = pascal_case(lang);
  const std::string className = langPfx + "HardcodedProvider";
  const std::string relPath = "languages\\" + lang + "\\interface\\src\\provider_adapter.cpp";

  std::ostringstream os;
  emit_banner(os, relPath, opt.acronym);

  os << "#include <bucle/langs/" << lang << "/interface/provider_adapter.hpp>\n\n";
  os << "#include <bucle/compiler/frontend/lang/provider_registry.hpp>\n";
  os << "#include <bucle/compiler/frontend/ast/lang_scoped.hpp>\n\n";
  os << "#include <bucle/langs/" << lang << "/ast/registry.hpp>\n";
  os << "#include <bucle/langs/" << lang << "/lexer/" << lang << "_tokens.hpp>\n";
  os << "#include <bucle/langs/" << lang << "/parser/" << lang << "_parser.hpp>\n\n";

  os << "namespace " << langNs << " {\n\n";

  // lexer_spec
  os << "const ::bucle::lex::LexerSpec& " << className << "::lexer_spec() const {\n";
  os << "  if (!cached_) {\n";
  os << "    cached_ = std::make_unique<::bucle::lex::LexerSpec>(\n";
  os << "      " << opt.lexerNs << "::" << opt.lexerFunc << "()\n";
  os << "    );\n";
  os << "  }\n";
  os << "  return *cached_;\n";
  os << "}\n\n";

  // parse_file
  os << "bool " << className << "::parse_file(\n";
  os << "  const std::string& path,\n";
  os << "  std::unique_ptr<::bucle::ast::BaseASTNode>& outRoot) const\n";
  os << "{\n";
  os << "  auto spec = " << opt.lexerNs << "::" << opt.lexerFunc << "();\n";
  os << "  return parse_file_with_spec(path, outRoot, spec);\n";
  os << "}\n\n";

  // parse_file_with_spec
  os << "bool " << className << "::parse_file_with_spec(\n";
  os << "  const std::string& path,\n";
  os << "  std::unique_ptr<::bucle::ast::BaseASTNode>& outRoot,\n";
  os << "  const ::bucle::lex::LexerSpec& spec) const\n";
  os << "{\n";
  os << "  ::bucle::ast::LangRegistrar reg(language_key());\n";
  os << "  this->register_ast_nodes(reg);\n";
  os << "  " << opt.parserNs << "::" << opt.parserClass << " P;\n";
  os << "  P.setAstLanguageKey(language_key());\n";
  os << "  P.resetSpec(spec);\n";
  os << "  if (!P.parseFile(path)) { outRoot.reset(); return false; }\n";
  os << "  outRoot = std::move(P.rootHandle());\n";
  os << "  return static_cast<bool>(outRoot);\n";
  os << "}\n\n";

  // register_ast_nodes
  os << "void " << className << "::register_ast_nodes(::bucle::ast::LangRegistrar& reg) const {\n";
  os << "  ::" << langNs << "::ast::register_" << lang << "_nodes(&reg);\n";
  os << "}\n\n";

  os << "BUCLE_REGISTER_PROVIDER(" << cxx_string_literal(lang) << ", " << className << ")\n\n";
  os << "} // namespace " << langNs << "\n";
  return os.str();
}

// ---- Generate lowering_entrypoint.cpp ----
std::string emit_lowering_entrypoint(const InitEmitOptions& opt) {
  const std::string& lang = opt.language;
  const std::string lowerNs = "bucle::langs::" + lang + "::lowering";
  const std::string relPath = "languages\\" + lang + "\\interface\\src\\lowering_entrypoint.cpp";

  std::ostringstream os;
  emit_banner(os, relPath, opt.acronym);

  os << "#include <bucle/langs/" << lang << "/interface/lowering_entrypoint.hpp>\n";
  os << "#include <bucle/langs/" << lang << "/lowering/lowering_engine.hpp>\n\n";

  os << "namespace " << lowerNs << " {\n\n";
  os << "void lower_ast_to_bir_entrypoint(\n";
  os << "    const ::bucle::ast::BaseASTNode& root,\n";
  os << "    ::bucle::bir::Module& mod,\n";
  os << "    const ::bucle::lowering::ASTLoweringOptions& opts) {\n";
  os << "  generated_lower_entry(root, mod, opts.sem);\n";
  os << "}\n\n";
  os << "} // namespace " << lowerNs << "\n";
  return os.str();
}

// ---- Generate cmake/<lang>_init.cmake ----
// Extracts the per-language provider-adapter block as a standalone cmake fragment
// that root CMakeLists.txt can include().  Variables set by
// bucle_add_language_frontend() are already in scope at include() time.
std::string emit_cmake_fragment(const InitEmitOptions& opt) {
  const std::string& lang = opt.language;
  const std::string LU = upper_id(lang);

  std::ostringstream os;
  os << "# Generated by bucle gen init --language " << lang << "\n";
  os << "# Include this file from root CMakeLists.txt after bucle_add_language_frontend():\n";
  os << "#   include(\"${BUCLE_LANG_DIR}/" << lang << "/cmake/" << lang << "_init.cmake\" OPTIONAL)\n\n";

  os << "if(TARGET bucle_lang_" << lang << ")\n";
  os << "  set(_" << LU << "_SEM_SRCS\n";
  os << "    ${BUCLE_LANG_" << LU << "_SEM_ROOT}/sem/src/passes.cpp\n";
  os << "  )\n";
  os << "  if(EXISTS \"${BUCLE_LANG_" << LU << "_SEM_ROOT}/sem/src/package.cpp\")\n";
  os << "    list(APPEND _" << LU << "_SEM_SRCS\n";
  os << "      ${BUCLE_LANG_" << LU << "_SEM_ROOT}/sem/src/package.cpp\n";
  os << "    )\n";
  os << "  endif()\n\n";

  os << "  set(_" << LU << "_LOWER_ROOT \"${BUCLE_LANG_DIR}/" << lang << "\")\n";
  os << "  if(BUCLE_LANG_" << LU << "_LOWER_MODE STREQUAL \"Dev\")\n";
  os << "    set(_" << LU << "_LOWER_ROOT \"${BUCLE_OUT_GEN}/languages/" << lang << "\")\n";
  os << "  endif()\n\n";

  os << "  set(_" << LU << "_LOWER_SRCS\n";
  os << "    languages/" << lang << "/lowering/src/context.cpp\n";
  os << "    languages/" << lang << "/lowering/src/bir_lowerer.cpp\n";
  os << "    languages/" << lang << "/lowering/src/lower_hooks.cpp\n";
  os << "    languages/" << lang << "/lowering/src/dynamic_lowerer.cpp\n";
  os << "  )\n";
  os << "  set(_" << LU << "_LOWER_INCLUDES \"\")\n";
  os << "  if(EXISTS \"${_" << LU << "_LOWER_ROOT}/lowering/src/package.cpp\")\n";
  os << "    list(APPEND _" << LU << "_LOWER_SRCS\n";
  os << "      \"${_" << LU << "_LOWER_ROOT}/lowering/src/package.cpp\"\n";
  os << "    )\n";
  os << "    list(APPEND _" << LU << "_LOWER_INCLUDES\n";
  os << "      \"${_" << LU << "_LOWER_ROOT}/lowering/include\"\n";
  os << "    )\n";
  os << "  endif()\n";
  os << "  if(EXISTS \"${_" << LU << "_LOWER_ROOT}/lowering/src/lowering_engine.cpp\")\n";
  os << "    list(APPEND _" << LU << "_LOWER_SRCS\n";
  os << "      \"${_" << LU << "_LOWER_ROOT}/lowering/src/lowering_engine.cpp\"\n";
  os << "    )\n";
  os << "    if(NOT EXISTS \"${_" << LU << "_LOWER_ROOT}/lowering/src/package.cpp\")\n";
  os << "      list(APPEND _" << LU << "_LOWER_INCLUDES\n";
  os << "        \"${_" << LU << "_LOWER_ROOT}/lowering/include\"\n";
  os << "      )\n";
  os << "    endif()\n";
  os << "  endif()\n\n";

  os << "  add_library(bucle_lang_" << lang << "_provider_adapter OBJECT\n";
  os << "    languages/" << lang << "/interface/src/provider_adapter.cpp\n";
  os << "    languages/" << lang << "/interface/src/" << lang << "_control_panel.cpp\n";
  os << "    languages/" << lang << "/interface/src/lowering_entrypoint.cpp\n";
  os << "    ${_" << LU << "_SEM_SRCS}\n";
  os << "    ${_" << LU << "_LOWER_SRCS}\n";
  os << "  )\n";
  os << "  target_include_directories(bucle_lang_" << lang << "_provider_adapter PUBLIC\n";
  os << "    ${BUCLE_INCLUDE_DIR}\n";
  os << "    ${BUCLE_LANG_DIR}/" << lang << "/interface/include\n";
  os << "    ${BUCLE_LANG_" << LU << "_AST_ROOT}/ast/include\n";
  os << "    ${BUCLE_LANG_DIR}/" << lang << "/ast/include\n";
  os << "    ${BUCLE_LANG_" << LU << "_SEM_ROOT}/sem/include\n";
  os << "    ${BUCLE_LANG_DIR}/" << lang << "/sem/include\n";
  os << "    ${BUCLE_LANG_DIR}/" << lang << "/lowering/include\n";
  os << "    ${_" << LU << "_LOWER_INCLUDES}\n";
  os << "    ${BUCLE_LANG_" << LU << "_PARSER_INC}\n";
  os << "    ${BUCLE_LANG_" << LU << "_LEXER_INC}\n";
  os << "    ${PROJECT_SOURCE_DIR}/third_party\n";
  os << "  )\n";
  os << "  set_target_properties(bucle_lang_" << lang << "_provider_adapter PROPERTIES\n";
  os << "    FOLDER \"languages/" << lang << "\")\n";
  os << "endif()\n";
  return os.str();
}

} // namespace

bool emit_init_wiring(const InitEmitOptions& opt,
                      InitEmitResult* result,
                      std::string* err) {
  const fs::path outRoot(opt.outRoot);
  const fs::path ifaceSrc  = outRoot / "interface" / "src";
  const fs::path cmakeDir  = outRoot / "cmake";

  std::string fsErr;
  if (!::bucle::cli::fsutil::ensure_dir(ifaceSrc, &fsErr)) {
    if (err) *err = fsErr; return false;
  }
  if (!::bucle::cli::fsutil::ensure_dir(cmakeDir, &fsErr)) {
    if (err) *err = fsErr; return false;
  }

  const fs::path cpPath  = ifaceSrc / (opt.language + "_control_panel.cpp");
  const fs::path paPath  = ifaceSrc / "provider_adapter.cpp";
  const fs::path lePath  = ifaceSrc / "lowering_entrypoint.cpp";
  const fs::path cmPath  = cmakeDir / (opt.language + "_init.cmake");

  if (!write_text_file(cpPath,  emit_control_panel(opt),       err)) return false;
  if (!write_text_file(paPath,  emit_provider_adapter(opt),    err)) return false;
  if (!write_text_file(lePath,  emit_lowering_entrypoint(opt), err)) return false;
  if (!write_text_file(cmPath,  emit_cmake_fragment(opt),      err)) return false;

  if (result) {
    result->outputs = {
      cpPath.string(), paPath.string(), lePath.string(), cmPath.string()
    };
  }
  return true;
}

} // namespace bucle::cppgen::initgen
