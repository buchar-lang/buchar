// =============================================
// File: src/gen/emit_tools.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/gen/emit_tools.hpp>

#include "embedded_templates.hpp"
#include <bucle/gen/gen_common.hpp>
#include <bucle/gen/tpl_render.hpp>

#include <bucle/util/fs_utils.hpp>

#include <cctype>
#include <filesystem>
#include <fstream>
#include <sstream>
#include <string>
#include <vector>

namespace fs = std::filesystem;

namespace bucle::cppgen::toolsgen {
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

} // namespace

bool emit_tools(const ToolsEmitOptions& opt,
                ToolsEmitResult* result,
                std::string* err) {
  const fs::path outRoot(opt.outRoot);
  const fs::path cliDir  = outRoot / opt.language / "cli";
  const fs::path cmdDir  = outRoot / opt.language / "commands";

  std::string fsErr;
  if (!::bucle::cli::fsutil::ensure_dir(cliDir, &fsErr)) {
    if (err) *err = fsErr; return false;
  }
  if (!::bucle::cli::fsutil::ensure_dir(cmdDir, &fsErr)) {
    if (err) *err = fsErr; return false;
  }

  // Templates and emit calls added in B3-3 through B3-5.
  (void)pascal_case; // suppress unused warning until templates are wired
  if (result) result->outputs.clear();
  return true;
}

} // namespace bucle::cppgen::toolsgen
