// =============================================
// File: include/buchar/cli/fs_utils.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_CLI_FS_UTILS_HPP
#define BUCHAR_CLI_FS_UTILS_HPP

#include <filesystem>
#include <string>
#include <unordered_map>

namespace buchar::cli::fsutil {

bool dir_exists(const std::filesystem::path& p) noexcept;
bool file_exists(const std::filesystem::path& p) noexcept;

// Create a directory (recursively). Returns true on success.
// If err != nullptr, writes a human-readable error on failure.
bool ensure_dir(const std::filesystem::path& dir, std::string* err = nullptr) noexcept;

// Ensure parent directory of 'path' exists. Returns true on success.
bool ensure_parent_dir(const std::filesystem::path& path, std::string* err = nullptr) noexcept;

// Remove a directory tree quietly (no throw).
void rm_tree_quiet(const std::filesystem::path& p) noexcept;

// Reset a directory: remove it if present, then recreate it.
// Returns true on success; writes error to *err if provided.
bool reset_dir(const std::filesystem::path& dir, std::string* err = nullptr, bool quiet = false) noexcept;

// Recursively copy 'src' into 'dst', overwriting files. Throws std::runtime_error on failure.
// Guarantees parent directories are created as needed (like your previous implementations).
void copy_tree_overwrite(const std::filesystem::path& src, const std::filesystem::path& dst);

// Timestamp helper: "YYYYMMDD-HHMMSS"
std::string timestamp_yyyymmdd_hhmmss();

// String helpers used for path templating.
std::string substitute_outroot(const std::string& s, const std::string& outRoot);
std::string expand_vars(std::string s, const std::unordered_map<std::string, std::string>& vars);

} // namespace buchar::cli::fsutil

#endif // BUCHAR_CLI_FS_UTILS_HPP
