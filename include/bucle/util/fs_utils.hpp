// =============================================
// File: include\bucle\cli\fs_utils.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_CLI_FS_UTILS_HPP
#define BUCLE_CLI_FS_UTILS_HPP

#include <filesystem>
#include <string>
#include <string_view>
#include <unordered_map>
#include <optional>

namespace bucle::cli::fsutil {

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

// Write 'content' to 'path', creating its parent directories, unless the file
// already holds exactly those bytes. An identical file is left untouched,
// timestamp included: a build tool decides what to recompile by timestamp, so
// rewriting unchanged bytes recompiles everything that includes them
// (BUCHAR/INSTALL-8, DG-INSTALL-8-B). *written, when given, reports whether the
// file was written. Returns false and sets *err on failure.
bool write_file_if_changed(const std::filesystem::path& path,
                           std::string_view content,
                           std::string* err = nullptr,
                           bool* written = nullptr) noexcept;

// Copy 'src' over 'dst' on the same terms: an identical 'dst' is left
// untouched. *copied, when given, reports whether the copy happened.
bool copy_file_if_changed(const std::filesystem::path& src,
                          const std::filesystem::path& dst,
                          std::string* err = nullptr,
                          bool* copied = nullptr) noexcept;

// Timestamp helper: "YYYYMMDD-HHMMSS"
std::string timestamp_yyyymmdd_hhmmss();

// String helpers used for path templating.
std::string substitute_outroot(const std::string& s, const std::string& outRoot);
std::string expand_vars(std::string s, const std::unordered_map<std::string, std::string>& vars);

// Replace file extension in 'path' with 'newExt' (including dot), e.g. ".ll"
std::string replace_extension(const std::string& path, const char* newExt);

// Derive output path from base input, optional output dir, and new extension.
std::string deriveOutputPath(const std::string& baseInput,
                                    const std::optional<std::string>& outDir,
                                    const char* newExt);

} // namespace bucle::cli::fsutil

#endif // BUCLE_CLI_FS_UTILS_HPP
