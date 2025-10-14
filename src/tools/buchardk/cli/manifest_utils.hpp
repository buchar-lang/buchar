// =============================================
// File: src\tools\buchar\cli\manifest_utils.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_CLI_MANIFEST_UTILS_HPP
#define BUCHAR_CLI_MANIFEST_UTILS_HPP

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

namespace buchar::cli::paths {

std::vector<std::filesystem::path> split_path_list_env(const char* name);

std::optional<std::filesystem::path>
resolve_manifest_path(const std::string& languageArg,
                      const std::optional<std::filesystem::path>& languagesDirOpt);

std::optional<nlohmann::json>
load_manifest_resolved(const std::string& languageArg,
                       const std::optional<std::filesystem::path>& languagesDirOpt,
                       std::string& err);

} // namespace

#define BUCHAR_CLI_ARGS_HPP

#include <optional>
#include <string>
#include <vector>
#include <filesystem>
#include <nlohmann/json.hpp>

namespace buchar::cli::paths {

std::vector<std::filesystem::path> split_path_list_env(const char* name);

std::optional<std::filesystem::path>
resolve_manifest_path(const std::string& languageArg,
                      const std::optional<std::filesystem::path>& languagesDirOpt);

std::optional<nlohmann::json>
load_manifest_resolved(const std::string& languageArg,
                       const std::optional<std::filesystem::path>& languagesDirOpt,
                       std::string& err);

} // namespace buchar::cli::paths

#endif // BUCHAR_CLI_MANIFEST_UTILS_HPP