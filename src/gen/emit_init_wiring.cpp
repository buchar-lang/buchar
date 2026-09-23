// =============================================
// File: src/gen/emit_init_wiring.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/gen/emit_init_wiring.hpp>

#include "embedded_templates.hpp"
#include <bucle/gen/gen_common.hpp>
#include <bucle/gen/tpl_render.hpp>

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

// ---- Generate <lang>_control_panel.cpp ----
std::string emit_control_panel(const InitEmitOptions& opt) {
  const std::string& lang = opt.language;
  const std::string langPfx = pascal_case(lang);
  const std::string relPath = "languages\\" + lang + "\\interface\\src\\" + lang + "_control_panel.cpp";

  std::ostringstream os;
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER,
         {{"FILE_PATH", relPath}, {"ACRONYM", opt.acronym}});
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::INIT_CONTROL_PANEL_PREAMBLE,
         {{"LANG", lang}, {"LANG_PASCAL", langPfx}});

  // Pass aliases
  if (opt.passAliases.is_object()) {
    for (const auto& [shortName, suffix] : opt.passAliases.items()) {
      const std::string className = langPfx + suffix.get<std::string>() + "AST";
      os << "    bucle::passes::registerAstPassAlias(\n";
      os << "      " << ::bucle::gen::cxx_string_literal(lang) << ", "
         << ::bucle::gen::cxx_string_literal(shortName) << ", "
         << ::bucle::gen::cxx_string_literal(className) << ");\n";
    }
  }

  // Default pass plan
  if (!opt.defaultPlan.empty()) {
    os << "\n    bucle::passes::registerDefaultAstPassPlan(" << ::bucle::gen::cxx_string_literal(lang) << ",\n";
    os << "        {";
    for (std::size_t i = 0; i < opt.defaultPlan.size(); ++i) {
      if (i) os << ", ";
      os << " " << ::bucle::gen::cxx_string_literal(opt.defaultPlan[i]);
    }
    os << " });\n";
  }

  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::INIT_CONTROL_PANEL_POSTAMBLE, {{"LANG", lang}});
  return os.str();
}

// ---- Generate provider_adapter.cpp ----
std::string emit_provider_adapter(const InitEmitOptions& opt) {
  const std::string& lang = opt.language;
  const std::string className = pascal_case(lang) + "HardcodedProvider";
  const std::string relPath = "languages\\" + lang + "\\interface\\src\\provider_adapter.cpp";

  std::ostringstream os;
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER,
         {{"FILE_PATH", relPath}, {"ACRONYM", opt.acronym}});
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::INIT_PROVIDER_ADAPTER, {
      {"LANG",         lang},
      {"CLASS_NAME",   className},
      {"LEXER_NS",     opt.lexerNs},
      {"LEXER_FUNC",   opt.lexerFunc},
      {"PARSER_NS",    opt.parserNs},
      {"PARSER_CLASS", opt.parserClass},
  });
  return os.str();
}

// ---- Generate lowering_entrypoint.cpp ----
std::string emit_lowering_entrypoint(const InitEmitOptions& opt) {
  const std::string& lang = opt.language;
  const std::string relPath = "languages\\" + lang + "\\interface\\src\\lowering_entrypoint.cpp";

  std::ostringstream os;
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER,
         {{"FILE_PATH", relPath}, {"ACRONYM", opt.acronym}});
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::INIT_LOWERING_ENTRYPOINT, {{"LANG", lang}});
  return os.str();
}

// ---- Generate lowering/include/.../context.hpp ----
std::string emit_lower_context_header(const InitEmitOptions& opt) {
  const std::string& lang = opt.language;
  const std::string relPath = "languages\\" + lang + "\\lowering\\include\\bucle\\langs\\"
                              + lang + "\\lowering\\context.hpp";
  const std::string guard = ::bucle::gen::make_guard(
      "bucle/langs/" + lang + "/lowering/context.hpp");

  std::ostringstream os;
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER,
         {{"FILE_PATH", relPath}, {"ACRONYM", opt.acronym}});
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_OPEN, {{"GUARD", guard}});
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::INIT_LOWER_CONTEXT_HEADER, {
      {"LANG",                lang},
      {"LOWER_CONTEXT_COMMENT", opt.lowerContextComment},
  });
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_CLOSE, {{"GUARD", guard}});
  return os.str();
}

// ---- Generate lowering/include/.../visitor_api.hpp ----
std::string emit_lower_visitor_api_header(const InitEmitOptions& opt) {
  const std::string& lang = opt.language;
  const std::string langClass = pascal_case(lang);
  const std::string relPath = "languages\\" + lang + "\\lowering\\include\\bucle\\langs\\"
                              + lang + "\\lowering\\visitor_api.hpp";
  const std::string guard = ::bucle::gen::make_guard(
      "bucle/langs/" + lang + "/lowering/visitor_api.hpp");

  std::ostringstream os;
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER,
         {{"FILE_PATH", relPath}, {"ACRONYM", opt.acronym}});
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_OPEN, {{"GUARD", guard}});
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::INIT_LOWER_VISITOR_API_HEADER, {
      {"LANG",       lang},
      {"LANG_CLASS", langClass},
  });
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_CLOSE, {{"GUARD", guard}});
  return os.str();
}

// ---- Generate lowering/include/.../default_visitor.hpp ----
std::string emit_lower_default_visitor_header(const InitEmitOptions& opt) {
  const std::string& lang = opt.language;
  const std::string langClass = pascal_case(lang);
  const std::string relPath = "languages\\" + lang + "\\lowering\\include\\bucle\\langs\\"
                              + lang + "\\lowering\\default_visitor.hpp";
  const std::string guard = ::bucle::gen::make_guard(
      "bucle/langs/" + lang + "/lowering/default_visitor.hpp");

  std::ostringstream os;
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER,
         {{"FILE_PATH", relPath}, {"ACRONYM", opt.acronym}});
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_OPEN, {{"GUARD", guard}});
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::INIT_LOWER_DEFAULT_VISITOR_HEADER, {
      {"LANG",       lang},
      {"LANG_CLASS", langClass},
  });
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_CLOSE, {{"GUARD", guard}});
  return os.str();
}

// ---- Generate lowering/include/.../bir_lowerer.hpp ----
std::string emit_lower_bir_lowerer_header(const InitEmitOptions& opt) {
  const std::string& lang = opt.language;
  const std::string langClass = pascal_case(lang);
  const std::string relPath = "languages\\" + lang + "\\lowering\\include\\bucle\\langs\\"
                              + lang + "\\lowering\\bir_lowerer.hpp";
  const std::string guard = ::bucle::gen::make_guard(
      "bucle/langs/" + lang + "/lowering/bir_lowerer.hpp");

  std::ostringstream os;
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER,
         {{"FILE_PATH", relPath}, {"ACRONYM", opt.acronym}});
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_OPEN, {{"GUARD", guard}});
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::INIT_LOWER_BIR_LOWERER_HEADER, {
      {"LANG",       lang},
      {"LANG_CLASS", langClass},
  });
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_CLOSE, {{"GUARD", guard}});
  return os.str();
}

// ---- Generate lowering/include/.../lower_hook_registry.hpp ----
std::string emit_lower_hook_registry_header(const InitEmitOptions& opt) {
  const std::string& lang = opt.language;
  const std::string relPath = "languages\\" + lang + "\\lowering\\include\\bucle\\langs\\"
                              + lang + "\\lowering\\lower_hook_registry.hpp";
  const std::string guard = ::bucle::gen::make_guard(
      "bucle/langs/" + lang + "/lowering/lower_hook_registry.hpp");

  std::ostringstream os;
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER,
         {{"FILE_PATH", relPath}, {"ACRONYM", opt.acronym}});
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_OPEN, {{"GUARD", guard}});
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::INIT_LOWER_HOOK_REGISTRY_HEADER,
         {{"LANG", lang}});
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_CLOSE, {{"GUARD", guard}});
  return os.str();
}

// ---- Generate lowering/include/.../postorder.hpp ----
std::string emit_lower_postorder_header(const InitEmitOptions& opt) {
  const std::string& lang = opt.language;
  const std::string relPath = "languages\\" + lang + "\\lowering\\include\\bucle\\langs\\"
                              + lang + "\\lowering\\postorder.hpp";
  const std::string guard = ::bucle::gen::make_guard(
      "bucle/langs/" + lang + "/lowering/postorder.hpp");

  std::ostringstream os;
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER,
         {{"FILE_PATH", relPath}, {"ACRONYM", opt.acronym}});
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_OPEN, {{"GUARD", guard}});
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::INIT_LOWER_POSTORDER_HEADER,
         {{"LANG", lang}});
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_CLOSE, {{"GUARD", guard}});
  return os.str();
}

// ---- Generate lowering/src/dynamic_lowerer.cpp ----
std::string emit_lower_dynamic_lowerer(const InitEmitOptions& opt) {
  const std::string& lang = opt.language;
  const std::string langClass = pascal_case(lang);
  const std::string relPath = "languages\\" + lang + "\\lowering\\src\\dynamic_lowerer.cpp";

  std::ostringstream os;
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER,
         {{"FILE_PATH", relPath}, {"ACRONYM", opt.acronym}});
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::INIT_LOWER_DYNAMIC_LOWERER, {
      {"LANG",       lang},
      {"LANG_CLASS", langClass},
  });
  return os.str();
}

// ---- Generate lowering/src/lower_hooks.cpp ----
std::string emit_lower_hooks(const InitEmitOptions& opt) {
  const std::string& lang = opt.language;
  const std::string relPath = "languages\\" + lang + "\\lowering\\src\\lower_hooks.cpp";

  std::ostringstream os;
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER,
         {{"FILE_PATH", relPath}, {"ACRONYM", opt.acronym}});
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::INIT_LOWER_HOOKS, {{"LANG", lang}});
  return os.str();
}

// ---- Generate sem/include/.../json_hooks.hpp ----
std::string emit_sem_json_hooks_header(const InitEmitOptions& opt) {
  const std::string& lang = opt.language;
  const std::string langClass = pascal_case(lang);
  const std::string relPath = "languages\\" + lang + "\\sem\\include\\bucle\\langs\\"
                              + lang + "\\sem\\json_hooks.hpp";
  const std::string guard = ::bucle::gen::make_guard(
      "bucle/langs/" + lang + "/sem/json_hooks.hpp");

  std::ostringstream os;
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER,
         {{"FILE_PATH", relPath}, {"ACRONYM", opt.acronym}});
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_OPEN, {{"GUARD", guard}});
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::INIT_SEM_JSON_HOOKS_HEADER,
         {{"LANG", lang}, {"LANG_CLASS", langClass}});
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_CLOSE, {{"GUARD", guard}});
  return os.str();
}

// ---- Generate sem/src/json_hooks.cpp ----
std::string emit_sem_json_hooks_impl(const InitEmitOptions& opt) {
  const std::string& lang = opt.language;
  const std::string langClass = pascal_case(lang);
  const std::string relPath = "languages\\" + lang + "\\sem\\src\\json_hooks.cpp";

  std::ostringstream os;
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER,
         {{"FILE_PATH", relPath}, {"ACRONYM", opt.acronym}});
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::INIT_SEM_JSON_HOOKS_IMPL, {
      {"LANG",       lang},
      {"LANG_CLASS", langClass},
  });
  return os.str();
}

// ---- Generate interface/include/.../provider_adapter.hpp ----
std::string emit_provider_adapter_header(const InitEmitOptions& opt) {
  const std::string& lang = opt.language;
  const std::string className = pascal_case(lang) + "HardcodedProvider";
  const std::string relPath = "languages\\" + lang + "\\interface\\include\\bucle\\langs\\"
                              + lang + "\\interface\\provider_adapter.hpp";
  const std::string guard = ::bucle::gen::make_guard(
      "bucle/langs/" + lang + "/interface/provider_adapter.hpp");

  std::ostringstream os;
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER,
         {{"FILE_PATH", relPath}, {"ACRONYM", opt.acronym}});
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_OPEN, {{"GUARD", guard}});
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::INIT_PROVIDER_ADAPTER_HEADER, {
      {"LANG",       lang},
      {"CLASS_NAME", className},
  });
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_CLOSE, {{"GUARD", guard}});
  return os.str();
}

// ---- Generate interface/include/.../lowering_entrypoint.hpp ----
std::string emit_lowering_entrypoint_header(const InitEmitOptions& opt) {
  const std::string& lang = opt.language;
  const std::string relPath = "languages\\" + lang + "\\interface\\include\\bucle\\langs\\"
                              + lang + "\\interface\\lowering_entrypoint.hpp";
  const std::string guard = ::bucle::gen::make_guard(
      "bucle/langs/" + lang + "/interface/lowering_entrypoint.hpp");

  std::ostringstream os;
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER,
         {{"FILE_PATH", relPath}, {"ACRONYM", opt.acronym}});
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_OPEN, {{"GUARD", guard}});
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::INIT_LOWERING_ENTRYPOINT_HEADER,
         {{"LANG", lang}});
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_CLOSE, {{"GUARD", guard}});
  return os.str();
}

// ---- Generate cmake/<lang>_init.cmake (bootstrap / legacy path) ----
// Used as a fallback when manifest has no integration block.
static std::string emit_cmake_fragment_legacy(const InitEmitOptions& opt) {
  const std::string& lang = opt.language;
  const std::string LU = upper_id(lang);

  std::ostringstream os;
  // The two SPDX tags come first: tests/docs/check_license_headers.py holds
  // every submitted product to the licence map, and this product is emitted as
  // `#` comments rather than through file_banner_generated.tpl, which is C++.
  os << "# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry\n";
  os << "# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception\n";
  os << "# Generated by bucle gen init --language " << lang << "\n";
  os << "# Include this file from root CMakeLists.txt after bucle_add_language_frontend():\n";
  os << "#   include(\"${BUCLE_LANG_DIR}/" << lang << "/cmake/" << lang << "_init.cmake\" OPTIONAL)\n\n";

  os << "if(TARGET bucle_lang_" << lang << ")\n";
  os << "  set(_" << LU << "_SEM_SRCS\n";
  os << "    ${BUCLE_LANG_" << LU << "_SEM_ROOT}/sem/src/passes.cpp\n";
  os << "  )\n";
  os << "  if(EXISTS \"${BUCLE_LANG_" << LU << "_SEM_ROOT}/sem/src/json_hooks.cpp\")\n";
  os << "    list(APPEND _" << LU << "_SEM_SRCS\n";
  os << "      ${BUCLE_LANG_" << LU << "_SEM_ROOT}/sem/src/json_hooks.cpp\n";
  os << "    )\n";
  os << "  endif()\n";
  os << "  if(EXISTS \"${BUCLE_LANG_" << LU << "_SEM_ROOT}/sem/src/module_resolution_pass.cpp\")\n";
  os << "    list(APPEND _" << LU << "_SEM_SRCS\n";
  os << "      ${BUCLE_LANG_" << LU << "_SEM_ROOT}/sem/src/module_resolution_pass.cpp\n";
  os << "    )\n";
  os << "  endif()\n";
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

// ---- Helper: load a JSON file silently; returns false on any failure ----
static bool load_json_file(const std::string& path, nlohmann::json& out) {
  std::ifstream f(path, std::ios::binary);
  if (!f) return false;
  try { f >> out; return true; }
  catch (...) { return false; }
}

// ---- Helper: unique push_back for short string vectors ----
static void unique_push(std::vector<std::string>& v, const std::string& s) {
  for (const auto& e : v) if (e == s) return;
  v.push_back(s);
}

// ---- Helper: derive "X/include" prefix from a path like "X/include/bucle/..." ----
static std::string derive_include_root(const std::string& path) {
  std::string result, tok;
  for (char c : path) {
    if (c == '/' || c == '\\') {
      if (!tok.empty()) {
        result += (result.empty() ? "" : "/") + tok;
        if (tok == "include") return result;
        tok.clear();
      }
    } else {
      tok += c;
    }
  }
  return "";
}

static bool uses_schema_v2_ownership(const nlohmann::json& manifest) {
  return manifest.value("schemaVersion", 1) == 2
      && manifest.contains("ownership")
      && manifest.at("ownership").is_object();
}

static std::vector<std::string> handwritten_files(const nlohmann::json& manifest) {
  std::vector<std::string> result;
  if (uses_schema_v2_ownership(manifest)) {
    const auto& ownership = manifest.at("ownership");
    if (ownership.contains("handwrittenBuildFiles")
        && ownership.at("handwrittenBuildFiles").is_array())
      for (const auto& path : ownership.at("handwrittenBuildFiles"))
        if (path.is_string()) result.push_back(path.get<std::string>());
    if (ownership.contains("handwritten")
        && ownership.at("handwritten").is_object()
        && ownership.at("handwritten").contains("headers")
        && ownership.at("handwritten").at("headers").is_array())
      for (const auto& path : ownership.at("handwritten").at("headers"))
        if (path.is_string()) result.push_back(path.get<std::string>());
    return result;
  }
  if (!manifest.contains("integration")
      || !manifest.at("integration").is_object()
      || !manifest.at("integration").contains("handwrittenSources")) {
    return result;
  }
  for (const auto& path : manifest.at("integration").at("handwrittenSources"))
    if (path.is_string()) result.push_back(path.get<std::string>());
  return result;
}

static std::vector<std::string> generated_build_files(
    const nlohmann::json& manifest) {
  std::vector<std::string> result;
  if (uses_schema_v2_ownership(manifest)) {
    const auto& ownership = manifest.at("ownership");
    if (!ownership.contains("generatedBuildFiles")
        || !ownership.at("generatedBuildFiles").is_array()) {
      return result;
    }
    for (const auto& path : ownership.at("generatedBuildFiles"))
      if (path.is_string()) result.push_back(path.get<std::string>());
    return result;
  }
  if (!manifest.contains("integration")
      || !manifest.at("integration").is_object()
      || !manifest.at("integration").contains("generatedSources")) {
    return result;
  }
  for (const auto& path : manifest.at("integration").at("generatedSources"))
    if (path.is_string()) result.push_back(path.get<std::string>());
  return result;
}

// ---- Generate cmake/<lang>_init.cmake (manifest-driven) ----
static std::string emit_cmake_fragment_from_manifest(const InitEmitOptions& opt) {
  const std::string& lang = opt.language;
  const std::string LU = upper_id(lang);

  auto has_ext = [](const std::string& p, const char* ext) {
    const std::size_t el = std::strlen(ext);
    return p.size() >= el && p.compare(p.size() - el, el, ext) == 0;
  };
  auto starts_with = [](const std::string& p, const char* prefix) {
    const std::size_t pl = std::strlen(prefix);
    return p.size() >= pl && p.compare(0, pl, prefix) == 0;
  };
  auto generated_root = [&](const std::string& p) {
    if (starts_with(p, "sem/"))
      return std::string("${BUCLE_LANG_") + LU + "_SEM_ROOT}";
    if (starts_with(p, "lowering/"))
      return std::string("${BUCLE_LANG_") + LU + "_LOWER_ROOT}";
    return std::string("${BUCLE_LANG_DIR}/") + lang;
  };

  std::vector<std::string> hw_cpps, hw_incl_roots;
  for (const auto& p : handwritten_files(opt.manifest)) {
    if (has_ext(p, ".cpp"))      hw_cpps.push_back(p);
    else if (has_ext(p, ".hpp")) {
      const std::string root = derive_include_root(p);
      if (!root.empty()) unique_push(hw_incl_roots, root);
    }
  }

  std::vector<std::string> gen_cpps, gen_incl_roots;
  for (const auto& p : generated_build_files(opt.manifest)) {
    if (has_ext(p, ".cpp"))      gen_cpps.push_back(p);
    else if (has_ext(p, ".hpp")) {
      const std::string root = derive_include_root(p);
      if (!root.empty()) unique_push(gen_incl_roots, root);
    }
  }

  std::ostringstream os;
  // The two SPDX tags come first: tests/docs/check_license_headers.py holds
  // every submitted product to the licence map, and this product is emitted as
  // `#` comments rather than through file_banner_generated.tpl, which is C++.
  os << "# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry\n";
  os << "# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception\n";
  os << "# Generated by bucle gen init --language " << lang << "\n";
  os << "# Source lists driven by manifest.json ownership contract.\n";
  os << "# Include this file from root CMakeLists.txt after bucle_add_language_frontend():\n";
  os << "#   include(\"${BUCLE_LANG_DIR}/" << lang << "/cmake/" << lang << "_init.cmake\" OPTIONAL)\n\n";

  os << "if(TARGET bucle_lang_" << lang << ")\n\n";

  os << "  # Handwritten sources (never generated, never overwritten by bucle gen/submit)\n";
  if (hw_cpps.empty()) {
    os << "  set(_" << LU << "_HW_SRCS)\n\n";
  } else {
    os << "  set(_" << LU << "_HW_SRCS\n";
    for (const auto& p : hw_cpps)
      os << "    ${BUCLE_LANG_DIR}/" << lang << "/" << p << "\n";
    os << "  )\n\n";
  }

  os << "  # Generated sources use independently selected semantic and lowering roots.\n";

  if (gen_cpps.empty()) {
    os << "  set(_" << LU << "_GEN_SRCS)\n";
    os << "  set(_" << LU << "_GEN_INCLUDES)\n\n";
  } else {
    os << "  set(_" << LU << "_GEN_SRCS\n";
    for (const auto& p : gen_cpps)
      os << "    \"" << generated_root(p) << "/" << p << "\"\n";
    os << "  )\n";
    if (gen_incl_roots.empty()) {
      os << "  set(_" << LU << "_GEN_INCLUDES)\n\n";
    } else {
      os << "  set(_" << LU << "_GEN_INCLUDES\n";
      for (const auto& r : gen_incl_roots)
        os << "    \"" << generated_root(r) << "/" << r << "\"\n";
      os << "  )\n\n";
    }
  }

  os << "  add_library(bucle_lang_" << lang << "_provider_adapter OBJECT\n";
  os << "    ${_" << LU << "_HW_SRCS}\n";
  os << "    ${_" << LU << "_GEN_SRCS}\n";
  os << "  )\n";

  os << "  target_include_directories(bucle_lang_" << lang << "_provider_adapter PUBLIC\n";
  os << "    ${BUCLE_INCLUDE_DIR}\n";
  os << "    ${BUCLE_LANG_DIR}/" << lang << "/interface/include\n";
  os << "    ${BUCLE_LANG_" << LU << "_AST_ROOT}/ast/include\n";
  os << "    ${BUCLE_LANG_DIR}/" << lang << "/ast/include\n";
  os << "    ${BUCLE_LANG_" << LU << "_SEM_ROOT}/sem/include\n";
  os << "    ${BUCLE_LANG_DIR}/" << lang << "/sem/include\n";
  for (const auto& r : hw_incl_roots)
    if (r != "sem/include" && r != "interface/include")
      os << "    ${BUCLE_LANG_DIR}/" << lang << "/" << r << "\n";
  os << "    ${_" << LU << "_GEN_INCLUDES}\n";
  os << "    ${BUCLE_LANG_" << LU << "_PARSER_INC}\n";
  os << "    ${BUCLE_LANG_" << LU << "_LEXER_INC}\n";
  os << "    ${PROJECT_SOURCE_DIR}/third_party\n";
  os << "  )\n";
  os << "  set_target_properties(bucle_lang_" << lang << "_provider_adapter PROPERTIES\n";
  os << "    FOLDER \"languages/" << lang << "\")\n";
  os << "endif()\n";
  return os.str();
}

// ---- Dispatcher: use manifest-driven CMake when ownership is declared ----
static std::string emit_cmake_fragment(const InitEmitOptions& opt) {
  if (opt.manifest.contains("integration")
      || uses_schema_v2_ownership(opt.manifest))
    return emit_cmake_fragment_from_manifest(opt);
  return emit_cmake_fragment_legacy(opt);
}

// ---- Generate sem composition adapter (GR-4) ----
static std::string emit_sem_registry_header(const InitEmitOptions& opt) {
  const std::string& lang = opt.language;
  const std::string relPath = "languages\\" + lang
                              + "\\sem\\include\\bucle\\langs\\" + lang
                              + "\\sem\\semantic_registry.generated.hpp";
  const std::string guard = "BUCLE_LANGS_" + upper_id(lang)
                            + "_SEM_SEMANTIC_REGISTRY_GENERATED_HPP";

  std::ostringstream os;
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER,
         {{"FILE_PATH", relPath}, {"ACRONYM", opt.acronym}});
  os << "// Generated semantic composition adapter declaration.\n";
  os << "// Regenerate: bucle gen init --language " << lang << "\n\n";
  os << "#ifndef " << guard << "\n";
  os << "#define " << guard << "\n\n";
  os << "namespace bucle::langs::" << lang << "::sem {\n\n";
  os << "void register_" << lang << "_semantic_extensions();\n\n";
  os << "} // namespace bucle::langs::" << lang << "::sem\n\n";
  os << "#endif // " << guard << "\n";
  return os.str();
}

static std::string emit_sem_registry_wrapper(const InitEmitOptions& opt) {
  const std::string& lang = opt.language;
  const std::string relPath = "languages\\" + lang
                              + "\\sem\\src\\semantic_registry.generated.cpp";

  std::string hookHeader, hookRegistrar;
  // Name-policy values to bake into the generated C++ registration call.
  // Read from the sem JSON at code-generation time so the hardcoded pipeline
  // requires zero JSON parsing at runtime for these fields.
  bool   policyCs        = true;
  std::string policyCan  = "ascii";
  std::string policyLitInt  = "integer";
  std::string policyLitReal = "real";
  if (opt.manifest.contains("sem") && opt.manifest.at("sem").contains("main")
      && opt.manifest.at("sem").at("main").is_string())
  {
    nlohmann::json semJson;
    if (load_json_file(opt.manifest.at("sem").at("main").get<std::string>(), semJson)) {
      if (semJson.contains("extensions") && semJson.at("extensions").is_object()) {
        const auto& ext = semJson.at("extensions");
        if (ext.contains("hookHeader")    && ext.at("hookHeader").is_string())
          hookHeader    = ext.at("hookHeader").get<std::string>();
        if (ext.contains("hookRegistrar") && ext.at("hookRegistrar").is_string())
          hookRegistrar = ext.at("hookRegistrar").get<std::string>();
      }
      if (semJson.contains("namePolicy") && semJson.at("namePolicy").is_object()) {
        const auto& np = semJson.at("namePolicy");
        policyCs       = np.value("caseSensitive",      true);
        policyCan      = np.value("canonicalization",   "ascii");
        policyLitInt   = np.value("literalIntTypeName",  "integer");
        policyLitReal  = np.value("literalRealTypeName", "real");
      }
    }
  }

  std::ostringstream os;
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER,
         {{"FILE_PATH", relPath}, {"ACRONYM", opt.acronym}});
  os << "// Generated composition wrapper — sem extension registry.\n";
  os << "// Regenerate: bucle gen init --language " << lang << "\n\n";
  os << "#include <bucle/langs/" << lang
     << "/sem/semantic_registry.generated.hpp>\n";
  os << "#include <bucle/compiler/sem/package.hpp>\n";
  if (!hookHeader.empty())
    os << "#include \"" << hookHeader << "\"\n";
  else
    os << "// No hookHeader declared in extensions block.\n";
  os << "\nnamespace bucle::langs::" << lang << "::sem {\n\n";
  os << "void register_" << lang << "_semantic_extensions() {\n";
  // Name policy registration: values are baked in at code-generation time so
  // the hardcoded pipeline reads a plain C++ struct with no JSON I/O at runtime.
  os << "  ::bucle::sem::registerLanguageNamePolicy(" << ::bucle::gen::cxx_string_literal(lang) << ", {\n";
  os << "    /*caseSensitive*/      " << (policyCs ? "true" : "false") << ",\n";
  os << "    /*canonicalization*/   " << ::bucle::gen::cxx_string_literal(policyCan) << ",\n";
  os << "    /*literalIntTypeName*/ " << ::bucle::gen::cxx_string_literal(policyLitInt) << ",\n";
  os << "    /*literalRealTypeName*/" << ::bucle::gen::cxx_string_literal(policyLitReal) << "\n";
  os << "  });\n";
  if (!hookRegistrar.empty())
    os << "  " << hookRegistrar << "();\n";
  os << "}\n\n";
  os << "} // namespace bucle::langs::" << lang << "::sem\n";
  return os.str();
}

// ---- Generate lowering composition adapter (GR-4) ----
static std::string emit_lower_registry_header(const InitEmitOptions& opt,
                                              const std::string& registrar) {
  const std::string& lang = opt.language;
  const std::string relPath = "languages\\" + lang
                              + "\\lowering\\include\\bucle\\langs\\" + lang
                              + "\\lowering\\lowering_registry.generated.hpp";
  const std::string guard = "BUCLE_LANGS_" + upper_id(lang)
                            + "_LOWERING_LOWERING_REGISTRY_GENERATED_HPP";

  std::ostringstream os;
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER,
         {{"FILE_PATH", relPath}, {"ACRONYM", opt.acronym}});
  os << "// Generated lowering composition adapter declaration.\n";
  os << "// Regenerate: bucle gen init --language " << lang << "\n\n";
  os << "#ifndef " << guard << "\n";
  os << "#define " << guard << "\n\n";
  os << "namespace bucle::langs::" << lang << "::lowering {\n\n";
  os << "void " << registrar << "();\n\n";
  os << "} // namespace bucle::langs::" << lang << "::lowering\n\n";
  os << "#endif // " << guard << "\n";
  return os.str();
}

// When extensions.dispatcherFn and extensions.dynamicLowererFn are declared,
// generates real wiring (extern declarations + static registration initializer).
// Otherwise generates a stub comment block.
static std::string emit_lower_registry_wrapper(const InitEmitOptions& opt) {
  const std::string& lang = opt.language;
  const std::string relPath = "languages\\" + lang
                              + "\\lowering\\src\\lowering_registry.generated.cpp";

  std::string cppNs, dynamicLowererHeader, runtimeHeader, opcodeRegistrar;
  std::string runtimeRegistrar, dynamicLowererFn, dispatcherFn;
  std::vector<std::string> exprOps, stmtOps;

  if (opt.manifest.contains("lower") && opt.manifest.at("lower").contains("main")
      && opt.manifest.at("lower").at("main").is_string())
  {
    nlohmann::json lowerJson;
    if (load_json_file(opt.manifest.at("lower").at("main").get<std::string>(), lowerJson)) {
      cppNs = lowerJson.value("cppNamespace", "");
      if (lowerJson.contains("extensions") && lowerJson.at("extensions").is_object()) {
        const auto& ext = lowerJson.at("extensions");
        auto sv = [&](const char* k) -> std::string {
          return (ext.contains(k) && ext.at(k).is_string())
                 ? ext.at(k).get<std::string>() : std::string{};
        };
        dynamicLowererHeader = sv("dynamicLowererHeader");
        runtimeHeader        = sv("runtimeHeader");
        opcodeRegistrar      = sv("opcodeRegistrar");
        runtimeRegistrar     = sv("runtimeRegistrar");
        dynamicLowererFn = sv("dynamicLowererFn");
        dispatcherFn     = sv("dispatcherFn");
      }
      if (lowerJson.contains("tierCOpcodes") && lowerJson.at("tierCOpcodes").is_array())
        for (const auto& op : lowerJson.at("tierCOpcodes")) {
          if (!op.is_object()) continue;
          const std::string name = op.value("name", "");
          if (name.empty()) continue;
          if (op.value("kind", "expr") == "stmt") stmtOps.push_back(name);
          else                                     exprOps.push_back(name);
        }
    }
  }

  std::ostringstream os;
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER,
         {{"FILE_PATH", relPath}, {"ACRONYM", opt.acronym}});

  const bool hasWiring = !dynamicLowererHeader.empty() && !runtimeHeader.empty()
                         && !opcodeRegistrar.empty() && !runtimeRegistrar.empty()
                         && !dynamicLowererFn.empty();

  if (!hasWiring) {
    // Stub: wiring fields not yet declared — pre-GEN-6 language
    os << "// Generated composition wrapper — lowering extension registry.\n";
    os << "// Add extensions.dynamicLowererFn and extensions.dispatcherFn to\n";
    os << "// " << lang << "_lower.json to enable real wiring.\n";
    os << "// Regenerate: bucle gen init --language " << lang << "\n\n";
    return os.str();
  }

  os << "// Generated composition wrapper — lowering extension registry.\n";
  os << "// Wires the handwritten dynamic lowerer, optional Tier C dispatcher, and\n";
  os << "// runtime registrar into the BUCLE lowering pipeline. Driven by "
     << lang << "_lower.json.\n";
  os << "// Regenerate: bucle gen init --language " << lang << "\n\n";

  os << "#include <bucle/langs/" << lang
     << "/lowering/lowering_registry.generated.hpp>\n";
  os << "#include \"" << dynamicLowererHeader << "\"\n";
  os << "#include \"" << runtimeHeader << "\"\n";
  os << "#include <bucle/compiler/dyn-lower/execution.hpp>\n";
  if (!dispatcherFn.empty()) {
    os << "#include <bucle/compiler/dyn-lower/interpreter.hpp>\n";
    os << "#include <bucle/compiler/dyn-lower/validator.hpp>\n";
  }
  os << "\n";

  if (!cppNs.empty()) os << "namespace " << cppNs << " {\n\n";

  const std::string cxxLang = ::bucle::gen::cxx_string_literal(lang);
  os << "void " << opcodeRegistrar << "() {\n";
  os << "    ::bucle::lower::registerDynamicLowerer(" << cxxLang
     << ", &" << dynamicLowererFn << ");\n";
  if (!dispatcherFn.empty()) {
    os << "    ::bucle::lower::registerLangOpcodeDispatcher(" << cxxLang
       << ", &" << dispatcherFn << ");\n";
    os << "    ::bucle::lower::registerLanguageOpcodes(" << cxxLang << ",\n";
    os << "      {\n";
    for (const auto& name : exprOps)
      os << "        " << ::bucle::gen::cxx_string_literal(name) << ",\n";
    os << "      },\n";
    os << "      {\n";
    for (const auto& name : stmtOps)
      os << "        " << ::bucle::gen::cxx_string_literal(name) << ",\n";
    os << "      });\n";
  }
  os << "    " << runtimeRegistrar << "();\n";
  os << "}\n\n";

  if (!cppNs.empty()) os << "} // namespace " << cppNs << "\n";
  return os.str();
}

} // namespace

bool emit_init_wiring(const InitEmitOptions& opt,
                      InitEmitResult* result,
                      std::string* err) {
  const fs::path outRoot(opt.outRoot);
  const fs::path ifaceSrc  = outRoot / "interface" / "src";
  const fs::path cmakeDir  = outRoot / "cmake";
  const bool emitInterfaceWrappers = !uses_schema_v2_ownership(opt.manifest);

  std::string fsErr;
  if (emitInterfaceWrappers
      && !::bucle::cli::fsutil::ensure_dir(ifaceSrc, &fsErr)) {
    if (err) *err = fsErr; return false;
  }
  if (!::bucle::cli::fsutil::ensure_dir(cmakeDir, &fsErr)) {
    if (err) *err = fsErr; return false;
  }

  const fs::path cpPath  = ifaceSrc / (opt.language + "_control_panel.cpp");
  const fs::path paPath  = ifaceSrc / "provider_adapter.cpp";
  const fs::path lePath  = ifaceSrc / "lowering_entrypoint.cpp";
  const fs::path cmPath  = cmakeDir / (opt.language + "_init.cmake");

  if (emitInterfaceWrappers) {
    if (!write_text_file(cpPath, emit_control_panel(opt), err)) return false;
    if (!write_text_file(paPath, emit_provider_adapter(opt), err)) return false;
    if (!write_text_file(lePath, emit_lowering_entrypoint(opt), err)) return false;
  }
  if (!write_text_file(cmPath,  emit_cmake_fragment(opt),      err)) return false;

  if (result) {
    result->outputs = {cmPath.string()};
    if (emitInterfaceWrappers) {
      result->outputs.insert(result->outputs.begin(), {
        cpPath.string(), paPath.string(), lePath.string()
      });
    }
  }

  // ---- GEN-3: generate composition wrapper stubs ----
  // sem registry wrapper
  {
    const fs::path semRoot = outRoot.parent_path() / "sem";
    const fs::path semSrcDir = semRoot / "src";
    const fs::path semIncDir = semRoot / "include" / "bucle" / "langs"
                               / opt.language / "sem";
    if (!::bucle::cli::fsutil::ensure_dir(semSrcDir, &fsErr)) {
      if (err) *err = fsErr; return false;
    }
    if (!::bucle::cli::fsutil::ensure_dir(semIncDir, &fsErr)) {
      if (err) *err = fsErr; return false;
    }
    const fs::path semRegPath = semSrcDir / "semantic_registry.generated.cpp";
    const fs::path semRegHeaderPath = semIncDir / "semantic_registry.generated.hpp";
    if (!write_text_file(semRegPath, emit_sem_registry_wrapper(opt), err)) return false;
    if (!write_text_file(semRegHeaderPath, emit_sem_registry_header(opt), err)) return false;
    if (result) {
      result->outputs.push_back(semRegPath.string());
      result->outputs.push_back(semRegHeaderPath.string());
    }
  }
  // lowering composition adapter
  {
    const fs::path lowerRoot = outRoot.parent_path() / "lowering";
    const fs::path lowerSrcDir = lowerRoot / "src";
    const fs::path lowerIncDir = lowerRoot / "include" / "bucle" / "langs"
                                 / opt.language / "lowering";
    if (!::bucle::cli::fsutil::ensure_dir(lowerSrcDir, &fsErr)) {
      if (err) *err = fsErr; return false;
    }
    if (!::bucle::cli::fsutil::ensure_dir(lowerIncDir, &fsErr)) {
      if (err) *err = fsErr; return false;
    }
    const fs::path lowerRegPath = lowerSrcDir / "lowering_registry.generated.cpp";
    const fs::path lowerRegHeaderPath = lowerIncDir / "lowering_registry.generated.hpp";
    if (!write_text_file(lowerRegPath, emit_lower_registry_wrapper(opt), err)) return false;
    std::string registrar = "register" + pascal_case(opt.language)
                            + "LoweringExtensions";
    if (opt.manifest.contains("lower") && opt.manifest.at("lower").contains("main")) {
      nlohmann::json lowerJson;
      if (load_json_file(opt.manifest.at("lower").at("main").get<std::string>(),
                         lowerJson)
          && lowerJson.contains("extensions")
          && lowerJson.at("extensions").is_object())
        registrar = lowerJson.at("extensions").value("opcodeRegistrar", registrar);
    }
    if (!write_text_file(lowerRegHeaderPath,
                         emit_lower_registry_header(opt, registrar), err)) return false;
    if (result) {
      result->outputs.push_back(lowerRegPath.string());
      result->outputs.push_back(lowerRegHeaderPath.string());
    }
  }

  return true;
}

bool emit_bootstrap_scaffold(const InitEmitOptions& opt,
                             InitEmitResult* result,
                             std::string* err) {
  if (result) result->outputs.clear();
  if (!opt.scaffoldEnabled) return true;

  const fs::path outRoot(opt.outRoot);
  std::string fsErr;

  // ---- Scaffold: interface headers + sem hooks stubs (gated on manifest.scaffold.enabled) ----
  if (opt.scaffoldEnabled) {
    const fs::path ifaceInc = outRoot / "interface" / "include" / "bucle" / "langs"
                              / opt.language / "interface";
    if (!::bucle::cli::fsutil::ensure_dir(ifaceInc, &fsErr)) {
      if (err) *err = fsErr; return false;
    }

    // Sem hooks and lowering headers are bootstrap-only starting points.
    // stubs for new languages; ordinary generation and submit never use them.
    const fs::path semInc = outRoot / "sem" / "include" / "bucle" / "langs"
                            / opt.language / "sem";
    if (!::bucle::cli::fsutil::ensure_dir(semInc, &fsErr)) {
      if (err) *err = fsErr; return false;
    }

    const fs::path semSrc = outRoot / "sem" / "src";
    if (!::bucle::cli::fsutil::ensure_dir(semSrc, &fsErr)) {
      if (err) *err = fsErr; return false;
    }

    const fs::path lowerSrc = outRoot / "lowering" / "src";
    if (!::bucle::cli::fsutil::ensure_dir(lowerSrc, &fsErr)) {
      if (err) *err = fsErr; return false;
    }

    const fs::path lowerInc = outRoot / "lowering" / "include" / "bucle" / "langs"
                              / opt.language / "lowering";
    if (!::bucle::cli::fsutil::ensure_dir(lowerInc, &fsErr)) {
      if (err) *err = fsErr; return false;
    }

    const fs::path pahPath  = ifaceInc / "provider_adapter.hpp";
    const fs::path lehPath  = ifaceInc / "lowering_entrypoint.hpp";
    const fs::path jhhPath  = semInc   / "json_hooks.hpp";
    const fs::path jhcPath  = semSrc   / "json_hooks.cpp";
    const fs::path dlPath   = lowerSrc / "dynamic_lowerer.cpp";
    const fs::path lhPath   = lowerSrc / "lower_hooks.cpp";
    const fs::path ctxPath  = lowerInc / "context.hpp";
    const fs::path visPath  = lowerInc / "visitor_api.hpp";
    const fs::path dvPath   = lowerInc / "default_visitor.hpp";
    const fs::path blPath   = lowerInc / "bir_lowerer.hpp";
    const fs::path hrPath   = lowerInc / "lower_hook_registry.hpp";
    const fs::path poPath   = lowerInc / "postorder.hpp";

    if (!write_text_file(pahPath,  emit_provider_adapter_header(opt),      err)) return false;
    if (!write_text_file(lehPath,  emit_lowering_entrypoint_header(opt),   err)) return false;
    if (!write_text_file(jhhPath,  emit_sem_json_hooks_header(opt),        err)) return false;
    if (!write_text_file(jhcPath,  emit_sem_json_hooks_impl(opt),          err)) return false;
    if (!write_text_file(dlPath,   emit_lower_dynamic_lowerer(opt),        err)) return false;
    if (!write_text_file(lhPath,   emit_lower_hooks(opt),                  err)) return false;
    if (!write_text_file(ctxPath,  emit_lower_context_header(opt),         err)) return false;
    if (!write_text_file(visPath,  emit_lower_visitor_api_header(opt),     err)) return false;
    if (!write_text_file(dvPath,   emit_lower_default_visitor_header(opt), err)) return false;
    if (!write_text_file(blPath,   emit_lower_bir_lowerer_header(opt),     err)) return false;
    if (!write_text_file(hrPath,   emit_lower_hook_registry_header(opt),   err)) return false;
    if (!write_text_file(poPath,   emit_lower_postorder_header(opt),       err)) return false;

    if (result) {
      result->outputs.push_back(pahPath.string());
      result->outputs.push_back(lehPath.string());
      result->outputs.push_back(jhhPath.string());
      result->outputs.push_back(jhcPath.string());
      result->outputs.push_back(dlPath.string());
      result->outputs.push_back(lhPath.string());
      result->outputs.push_back(ctxPath.string());
      result->outputs.push_back(visPath.string());
      result->outputs.push_back(dvPath.string());
      result->outputs.push_back(blPath.string());
      result->outputs.push_back(hrPath.string());
      result->outputs.push_back(poPath.string());
    }
  }

  return true;
}

} // namespace bucle::cppgen::initgen
