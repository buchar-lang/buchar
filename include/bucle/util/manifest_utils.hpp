// =============================================
// File: include\bucle\cli\manifest_utils.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_CLI_MANIFEST_UTILS_HPP
#define BUCLE_CLI_MANIFEST_UTILS_HPP

#include <optional>
#include <string>
#include <vector>
#include <filesystem>
#include <fstream>

/*
#if defined(_WIN32)
  #include <windows.h>      // <-- needed if you call GetModuleFileNameW
#elif defined(__APPLE__)
  #include <mach-o/dyld.h>  // <-- needed if you call _NSGetExecutablePath
#endif
*/

#include <nlohmann/json.hpp>

namespace bucle::cli::paths {

// Split on the platform path separator (';' on Windows, ':' elsewhere),
// dropping empty entries.
std::vector<std::filesystem::path> split_path_list(const std::string& list);

std::vector<std::filesystem::path> split_path_list_env(const char* name);

std::optional<std::filesystem::path>
resolve_manifest_path(const std::string& languageArg,
                      const std::optional<std::filesystem::path>& languagesDirOpt);

std::optional<nlohmann::json>
load_manifest_resolved(const std::string& languageArg,
                       const std::optional<std::filesystem::path>& languagesDirOpt,
                       std::string& err);

} // namespace

#define BUCLE_CLI_ARGS_HPP

#include <optional>
#include <string>
#include <vector>
#include <filesystem>
#include <nlohmann/json.hpp>

namespace bucle::cli::paths {

std::vector<std::filesystem::path> split_path_list_env(const char* name);

std::optional<std::filesystem::path>
resolve_manifest_path(const std::string& languageArg,
                      const std::optional<std::filesystem::path>& languagesDirOpt);

std::optional<nlohmann::json>
load_manifest_resolved(const std::string& languageArg,
                       const std::optional<std::filesystem::path>& languagesDirOpt,
                       std::string& err);

} // namespace bucle::cli::paths

#endif // BUCLE_CLI_MANIFEST_UTILS_HPP