// =============================================
// File: src\cli\fs_utils.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/util/fs_utils.hpp>

#include <chrono>
#include <iomanip>
#include <iostream>
#include <sstream>
#include <stdexcept>
#include <system_error>
#include <optional>

namespace bucle::cli::fsutil {

bool dir_exists(const std::filesystem::path& p) noexcept {
  std::error_code ec;
  return std::filesystem::exists(p, ec) && std::filesystem::is_directory(p, ec);
}

bool file_exists(const std::filesystem::path& p) noexcept {
  std::error_code ec;
  return std::filesystem::exists(p, ec) && std::filesystem::is_regular_file(p, ec);
}

bool ensure_dir(const std::filesystem::path& dir, std::string* err) noexcept {
  if (dir.empty()) return true;
  std::error_code ec;
  if (std::filesystem::exists(dir)) return true;
  std::filesystem::create_directories(dir, ec);
  if (ec) {
    if (err) *err = "Failed to create directory: " + dir.string() + " (" + ec.message() + ")";
    return false;
  }
  return true;
}

bool ensure_parent_dir(const std::filesystem::path& path, std::string* err) noexcept {
  const std::filesystem::path parent = path.parent_path();
  if (parent.empty()) return true;
  return ensure_dir(parent, err);
}

void rm_tree_quiet(const std::filesystem::path& p) noexcept {
  std::error_code ec;
  std::filesystem::remove_all(p, ec);
}

bool reset_dir(const std::filesystem::path& dir, std::string* err, bool quiet) noexcept {
  std::error_code ec;
  if (!quiet) std::cout << "Resetting directory: " << dir.string() << "\n";
  std::filesystem::remove_all(dir, ec); // ignore if missing
  if (ec) {
    if (err) *err = "Failed to remove '" + dir.string() + "': " + ec.message();
    return false;
  }
  ec.clear();
  std::filesystem::create_directories(dir, ec);
  if (ec) {
    if (err) *err = "Failed to create '" + dir.string() + "': " + ec.message();
    return false;
  }
  return true;
}

void copy_tree_overwrite(const std::filesystem::path& src, const std::filesystem::path& dst) {
  // Create dst root
  std::string err;
  (void)ensure_dir(dst, &err);
  if (!err.empty()) {
    throw std::runtime_error("Failed to ensure dst root '" + dst.string() + "': " + err);
  }

  for (std::filesystem::recursive_directory_iterator it(src), end; it != end; ++it) {
    const auto& entry = *it;
    const std::filesystem::path rel = std::filesystem::relative(entry.path(), src);
    const std::filesystem::path target = dst / rel;

    std::error_code ec;
    if (entry.is_directory()) {
      std::filesystem::create_directories(target, ec);
      if (ec) {
        throw std::runtime_error("Failed to create directory: " + target.string() + " (" + ec.message() + ")");
      }
    } else if (entry.is_regular_file()) {
      (void)ensure_dir(target.parent_path(), &err);
      if (!err.empty()) {
        throw std::runtime_error("Failed to prepare parent: " + target.parent_path().string() + " (" + err + ")");
      }
      std::filesystem::copy_file(entry.path(), target,
                                 std::filesystem::copy_options::overwrite_existing, ec);
      if (ec) {
        throw std::runtime_error(
            "Failed to copy file: " + entry.path().string() + " -> " + target.string() + " (" + ec.message() + ")");
      }
    }
  }
}

std::string timestamp_yyyymmdd_hhmmss() {
  using clock = std::chrono::system_clock;
  const std::time_t t = clock::to_time_t(clock::now());
  std::tm tm{};
#if defined(_WIN32)
  localtime_s(&tm, &t);
#else
  localtime_r(&t, &tm);
#endif
  std::ostringstream os;
  os << std::put_time(&tm, "%Y%m%d-%H%M%S");
  return os.str();
}

std::string substitute_outroot(const std::string& s, const std::string& outRoot) {
  const std::string key = "${outRoot}";
  std::string out;
  out.reserve(s.size() + outRoot.size());
  std::size_t pos = 0, prev = 0;
  while ((pos = s.find(key, prev)) != std::string::npos) {
    out.append(s, prev, pos - prev);
    out.append(outRoot);
    prev = pos + key.size();
  }
  out.append(s, prev, std::string::npos);
  return out;
}

std::string expand_vars(std::string s, const std::unordered_map<std::string, std::string>& vars) {
  for (const auto& kv : vars) {
    const std::string needle = std::string("${") + kv.first + "}";
    std::size_t pos = 0;
    while ((pos = s.find(needle, pos)) != std::string::npos) {
      s.replace(pos, needle.size(), kv.second);
      pos += kv.second.size();
    }
  }
  return s;
}

std::string replace_extension(const std::string& path, const char* newExt) {
  std::filesystem::path p(path);
  p.replace_extension(newExt);
  return p.string();
}
std::string deriveOutputPath(const std::string& baseInput,
               const std::optional<std::string>& outDir,
               const char* newExt)
{
  std::filesystem::path input(baseInput);
  const std::string filename = input.filename().string();
  const std::string withExt = replace_extension(filename, newExt);

  if (outDir && !outDir->empty()) {
  std::filesystem::path dir(*outDir);
  std::error_code ec;
  std::filesystem::create_directories(dir, ec); // ignore errors like the original
  return (dir / withExt).string();
  }

  return withExt;
}


} // namespace bucle::cli::fsutil
