// =============================================
// File: include/bucle/gen/emit_tools.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_GEN_EMIT_TOOLS_HPP
#define BUCLE_GEN_EMIT_TOOLS_HPP

#include <string>
#include <vector>

namespace bucle::cppgen::toolsgen {

struct ToolsEmitOptions {
  std::string outRoot;       // e.g. "out/generated/languages/pascalli/tools"
  std::string language;      // e.g. "pascalli"
  std::string acronym;       // language acronym for file banners
  std::string binaryName;    // executable name, from manifest tools.binaryName
  bool        enableFmt = false; // register the handwritten cut-CLI fmt command
  bool        enableExplain = false; // register the core explain command
  bool        enableExamples = false; // register the core examples command
};

struct ToolsEmitResult {
  std::vector<std::string> outputs;
};

// Generates all per-language CLI tool files into opt.outRoot:
//   {lang}/cli/main.cpp
//   {lang}/cli/args.hpp
//   {lang}/cli/registry.hpp
//   {lang}/cli/registry.cpp
//   {lang}/commands/lex_command.hpp
//   {lang}/commands/lex_command.cpp
//   {lang}/commands/parse_command.hpp
//   {lang}/commands/parse_command.cpp
//   {lang}/commands/compile_command.hpp
//   {lang}/commands/compile_command.cpp
//   {lang}/commands/run_command.hpp
//   {lang}/commands/run_command.cpp
bool emit_tools(const ToolsEmitOptions& opt,
                ToolsEmitResult* result,
                std::string* err);

} // namespace bucle::cppgen::toolsgen

#endif // BUCLE_GEN_EMIT_TOOLS_HPP
