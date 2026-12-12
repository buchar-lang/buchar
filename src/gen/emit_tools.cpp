// =============================================
// File: src/gen/emit_tools.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/gen/emit_tools.hpp>

#include "embedded_templates.hpp"
#include <bucle/gen/gen_common.hpp>
#include <bucle/gen/tpl_render.hpp>

#include <bucle/util/fs_utils.hpp>

#include <cctype>
#include <filesystem>
#include <sstream>
#include <string>
#include <vector>

namespace fs = std::filesystem;

namespace bucle::cppgen::toolsgen {
namespace {

// ---- Shared helpers ----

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

std::string upper_case(std::string text) {
  for (char& ch : text)
    ch = static_cast<char>(std::toupper(static_cast<unsigned char>(ch)));
  return text;
}

bool write_text_file(const fs::path& path, const std::string& body, std::string* err) {
  // Unchanged bytes keep their timestamp, so a rebuild recompiles only what
  // generation changed (DG-INSTALL-8-B).
  return ::bucle::cli::fsutil::write_file_if_changed(path, body, err);
}

std::string banner(const ToolsEmitOptions& opt, const std::string& relPath) {
  return ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER,
           {{"FILE_PATH", relPath}, {"ACRONYM", opt.acronym}});
}

// ---- cli/main.cpp ----
std::string emit_main(const ToolsEmitOptions& opt) {
  const std::string relPath = "languages\\" + opt.language + "\\tools\\"
                              + opt.language + "\\cli\\main.cpp";
  std::ostringstream os;
  os << banner(opt, relPath);
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::TOOLS_MAIN, {
      {"LANG",        opt.language},
      {"LANG_CLASS",  pascal_case(opt.language)},
      {"BINARY_NAME", opt.binaryName},
      {"ACRONYM",     opt.acronym},
      {"FMT_INCLUDE", opt.enableFmt ? "#include \"../commands/fmt_command.hpp\"" : ""},
      {"FMT_REGISTER", opt.enableFmt ? "  reg.add(\"fmt\",     &make_fmt_command);" : ""},
      // Each value opens with its own line break, so a CLI without the
      // command gets no empty line where it would have been.
      {"EXPLAIN_INCLUDE", opt.enableExplain
           ? "\n// The page a diagnostic code names, as the installation "
             "carries it\n// (DOCS/WEB-13).\n"
             "#include <bucle/cli/cmd/explain_command.hpp>"
           : ""},
      {"EXPLAIN_REGISTER", opt.enableExplain
           ? std::string("\n  reg.add(\"explain\", [] { return make_explain_command(\"")
             + opt.binaryName + "\", \"" + opt.language + "\"); });"
           : ""},
      {"EXAMPLES_INCLUDE", opt.enableExamples
           ? "\n// The installed examples, copied somewhere writable "
             "(BUCHAR/INSTALL-6).\n"
             "#include <bucle/cli/cmd/examples_command.hpp>"
           : ""},
      {"EXAMPLES_REGISTER", opt.enableExamples
           ? std::string("\n  reg.add(\"examples\", [] { return make_examples_command(\"")
             + opt.binaryName + "\", \"" + opt.language + "\"); });"
           : ""},
  });
  return os.str();
}

// ---- cli/args.hpp ----
std::string emit_args_header(const ToolsEmitOptions& opt) {
  const std::string relPath = "languages\\" + opt.language + "\\tools\\"
                              + opt.language + "\\cli\\args.hpp";
  const std::string guard = ::bucle::gen::make_guard(
      "bucle/langs/" + opt.language + "/tools/args.hpp");
  std::ostringstream os;
  os << banner(opt, relPath);
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_OPEN, {{"GUARD", guard}});
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::TOOLS_ARGS_HEADER, {{"LANG", opt.language}});
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_CLOSE, {{"GUARD", guard}});
  return os.str();
}

// ---- cli/registry.hpp ----
std::string emit_registry_header(const ToolsEmitOptions& opt) {
  const std::string relPath = "languages\\" + opt.language + "\\tools\\"
                              + opt.language + "\\cli\\registry.hpp";
  const std::string guard = ::bucle::gen::make_guard(
      "bucle/langs/" + opt.language + "/tools/registry.hpp");
  std::ostringstream os;
  os << banner(opt, relPath);
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_OPEN, {{"GUARD", guard}});
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::TOOLS_REGISTRY_HEADER, {{"LANG", opt.language}});
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_CLOSE, {{"GUARD", guard}});
  return os.str();
}

// ---- cli/registry.cpp ----
std::string emit_registry_impl(const ToolsEmitOptions& opt) {
  const std::string relPath = "languages\\" + opt.language + "\\tools\\"
                              + opt.language + "\\cli\\registry.cpp";
  std::ostringstream os;
  os << banner(opt, relPath);
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::TOOLS_REGISTRY_IMPL, {{"LANG", opt.language}});
  return os.str();
}

// ---- commands/lex_command.hpp ----
std::string emit_lex_command_header(const ToolsEmitOptions& opt) {
  const std::string langClass = pascal_case(opt.language);
  const std::string relPath = "languages\\" + opt.language + "\\tools\\"
                              + opt.language + "\\commands\\lex_command.hpp";
  const std::string guard = ::bucle::gen::make_guard(
      "bucle/langs/" + opt.language + "/tools/lex_command.hpp");
  std::ostringstream os;
  os << banner(opt, relPath);
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_OPEN, {{"GUARD", guard}});
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::TOOLS_LEX_COMMAND_HEADER,
         {{"LANG", opt.language}, {"LANG_CLASS", langClass}});
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_CLOSE, {{"GUARD", guard}});
  return os.str();
}

// ---- commands/lex_command.cpp ----
std::string emit_lex_command_impl(const ToolsEmitOptions& opt) {
  const std::string relPath = "languages\\" + opt.language + "\\tools\\"
                              + opt.language + "\\commands\\lex_command.cpp";
  std::ostringstream os;
  os << banner(opt, relPath);
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::TOOLS_LEX_COMMAND_IMPL, {
      {"LANG",        opt.language},
      {"LANG_CLASS",  pascal_case(opt.language)},
      {"BINARY_NAME", opt.binaryName},
  });
  return os.str();
}

// ---- commands/parse_command.hpp ----
std::string emit_parse_command_header(const ToolsEmitOptions& opt) {
  const std::string relPath = "languages\\" + opt.language + "\\tools\\"
                              + opt.language + "\\commands\\parse_command.hpp";
  const std::string guard = ::bucle::gen::make_guard(
      "bucle/langs/" + opt.language + "/tools/parse_command.hpp");
  std::ostringstream os;
  os << banner(opt, relPath);
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_OPEN, {{"GUARD", guard}});
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::TOOLS_PARSE_COMMAND_HEADER,
         {{"LANG", opt.language}});
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_CLOSE, {{"GUARD", guard}});
  return os.str();
}

// ---- commands/parse_command.cpp ----
std::string emit_parse_command_impl(const ToolsEmitOptions& opt) {
  const std::string relPath = "languages\\" + opt.language + "\\tools\\"
                              + opt.language + "\\commands\\parse_command.cpp";
  std::ostringstream os;
  os << banner(opt, relPath);
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::TOOLS_PARSE_COMMAND_IMPL, {
      {"LANG",        opt.language},
      {"LANG_CLASS",  pascal_case(opt.language)},
      {"BINARY_NAME", opt.binaryName},
  });
  return os.str();
}

// ---- commands/compile_command.hpp ----
std::string emit_compile_command_header(const ToolsEmitOptions& opt) {
  const std::string relPath = "languages\\" + opt.language + "\\tools\\"
                              + opt.language + "\\commands\\compile_command.hpp";
  const std::string guard = ::bucle::gen::make_guard(
      "bucle/langs/" + opt.language + "/tools/compile_command.hpp");
  std::ostringstream os;
  os << banner(opt, relPath);
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_OPEN, {{"GUARD", guard}});
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::TOOLS_COMPILE_COMMAND_HEADER,
         {{"LANG", opt.language}});
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_CLOSE, {{"GUARD", guard}});
  return os.str();
}

// ---- commands/compile_command.cpp ----
std::string emit_compile_command_impl(const ToolsEmitOptions& opt) {
  const std::string relPath = "languages\\" + opt.language + "\\tools\\"
                              + opt.language + "\\commands\\compile_command.cpp";
  std::ostringstream os;
  os << banner(opt, relPath);
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::TOOLS_COMPILE_COMMAND_IMPL, {
      {"LANG",        opt.language},
      {"LANG_CLASS",  pascal_case(opt.language)},
      {"BINARY_NAME", opt.binaryName},
  });
  return os.str();
}

// ---- commands/run_command.hpp ----
std::string emit_run_command_header(const ToolsEmitOptions& opt) {
  const std::string relPath = "languages\\" + opt.language + "\\tools\\"
                              + opt.language + "\\commands\\run_command.hpp";
  const std::string guard = ::bucle::gen::make_guard(
      "bucle/langs/" + opt.language + "/tools/run_command.hpp");
  std::ostringstream os;
  os << banner(opt, relPath);
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_OPEN, {{"GUARD", guard}});
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::TOOLS_RUN_COMMAND_HEADER,
         {{"LANG", opt.language}});
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_CLOSE, {{"GUARD", guard}});
  return os.str();
}

// ---- commands/run_command.cpp ----
std::string emit_run_command_impl(const ToolsEmitOptions& opt) {
  const std::string relPath = "languages\\" + opt.language + "\\tools\\"
                              + opt.language + "\\commands\\run_command.cpp";
  std::ostringstream os;
  os << banner(opt, relPath);
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::TOOLS_RUN_COMMAND_IMPL, {
      {"LANG",        opt.language},
      {"LANG_UPPER",  upper_case(opt.language)},
      {"BINARY_NAME", opt.binaryName},
  });
  return os.str();
}

} // namespace

bool emit_tools(const ToolsEmitOptions& opt,
                ToolsEmitResult* result,
                std::string* err) {
  const fs::path outRoot(opt.outRoot);
  const fs::path cliDir = outRoot / opt.language / "cli";
  const fs::path cmdDir = outRoot / opt.language / "commands";

  std::string fsErr;
  if (!::bucle::cli::fsutil::ensure_dir(cliDir, &fsErr)) {
    if (err) *err = fsErr; return false;
  }
  if (!::bucle::cli::fsutil::ensure_dir(cmdDir, &fsErr)) {
    if (err) *err = fsErr; return false;
  }

  const fs::path mainPath  = cliDir / "main.cpp";
  const fs::path argsPath  = cliDir / "args.hpp";
  const fs::path regHPath  = cliDir / "registry.hpp";
  const fs::path regCPath  = cliDir / "registry.cpp";
  const fs::path lexHPath  = cmdDir / "lex_command.hpp";
  const fs::path lexCPath  = cmdDir / "lex_command.cpp";
  const fs::path parHPath  = cmdDir / "parse_command.hpp";
  const fs::path parCPath  = cmdDir / "parse_command.cpp";
  const fs::path cmpHPath  = cmdDir / "compile_command.hpp";
  const fs::path cmpCPath  = cmdDir / "compile_command.cpp";
  const fs::path runHPath  = cmdDir / "run_command.hpp";
  const fs::path runCPath  = cmdDir / "run_command.cpp";

  if (!write_text_file(mainPath,  emit_main(opt),                  err)) return false;
  if (!write_text_file(argsPath,  emit_args_header(opt),           err)) return false;
  if (!write_text_file(regHPath,  emit_registry_header(opt),       err)) return false;
  if (!write_text_file(regCPath,  emit_registry_impl(opt),         err)) return false;
  if (!write_text_file(lexHPath,  emit_lex_command_header(opt),    err)) return false;
  if (!write_text_file(lexCPath,  emit_lex_command_impl(opt),      err)) return false;
  if (!write_text_file(parHPath,  emit_parse_command_header(opt),  err)) return false;
  if (!write_text_file(parCPath,  emit_parse_command_impl(opt),    err)) return false;
  if (!write_text_file(cmpHPath,  emit_compile_command_header(opt), err)) return false;
  if (!write_text_file(cmpCPath,  emit_compile_command_impl(opt),  err)) return false;
  if (!write_text_file(runHPath,  emit_run_command_header(opt),     err)) return false;
  if (!write_text_file(runCPath,  emit_run_command_impl(opt),       err)) return false;

  if (result) {
    result->outputs = {
      mainPath.string(), argsPath.string(),
      regHPath.string(), regCPath.string(),
      lexHPath.string(), lexCPath.string(),
      parHPath.string(), parCPath.string(),
      cmpHPath.string(), cmpCPath.string(),
      runHPath.string(), runCPath.string(),
    };
  }
  return true;
}

} // namespace bucle::cppgen::toolsgen
