// =============================================
// File: src\cli\manifest_utils.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/util/manifest_utils.hpp>
#include <cstdlib>
#if defined(_WIN32)
static constexpr char kPathSep = ';';
#else
static constexpr char kPathSep = ':';
#endif

namespace fs = std::filesystem;

namespace bucle::cli::paths {

std::vector<fs::path> split_path_list(const std::string& s) {
  std::vector<fs::path> out;
  size_t start = 0;
  while (start <= s.size()) {
    size_t pos = s.find(kPathSep, start);
    std::string item = s.substr(start, pos == std::string::npos ? pos : pos - start);
    if (!item.empty()) out.emplace_back(item);
    if (pos == std::string::npos) break;
    start = pos + 1;
  }
  return out;
}

std::vector<fs::path> split_path_list_env(const char* name) {
  if (const char* v = std::getenv(name)) return split_path_list(v);
  return {};
}

static std::vector<fs::path> default_roots() {
  std::vector<fs::path> roots;

  // 1) BUCHAR_LANG_PATH
  auto envRoots = split_path_list_env("BUCHAR_LANG_PATH");
  roots.insert(roots.end(), envRoots.begin(), envRoots.end());

  // 2) Executable-relative (best effort)
    /*
  try {
#if defined(_WIN32)
    wchar_t buf[MAX_PATH]; DWORD n = GetModuleFileNameW(NULL, buf, MAX_PATH);
    fs::path exe = (n ? fs::path(buf) : fs::path());
#elif defined(__APPLE__)
    char buf[4096]; uint32_t size = sizeof(buf);
    if (_NSGetExecutablePath(buf, &size) == 0) { exe = fs::canonical(buf); }
    else { exe.clear(); }
#else
    fs::path exe = fs::canonical("/proc/self/exe");
#endif
    if (!exe.empty()) {
      fs::path dir = exe.parent_path();
      roots.push_back(dir / ".." / "share" / "buchar" / "languages");
      roots.push_back(dir / "languages");
    }
  } catch (...) {}
    */

  // 3) System-wide (POSIX)
#ifndef _WIN32
  roots.emplace_back("/usr/local/share/buchar/languages");
  roots.emplace_back("/usr/share/buchar/languages");
#endif

  // 4) CWD fallback (for dev runs)
  roots.emplace_back(fs::current_path() / "languages");
  return roots;
}

std::optional<fs::path>
resolve_manifest_path(const std::string& languageArg,
                      const std::optional<fs::path>& languagesDirOpt)
{
  // If languageArg is a file ending with .json, use it
  {
    fs::path p(languageArg);
    if (p.has_filename() && p.extension() == ".json") {
      if (fs::exists(p)) return fs::canonical(p);
    }
  }

  // If languageArg is a directory, look for <dir>/manifest.json
  {
    fs::path p(languageArg);
    if (fs::is_directory(p)) {
      fs::path m = p / "manifest.json";
      if (fs::exists(m)) return fs::canonical(m);
    }
  }

  // If languageArg is a bare name, search in:
  // 1) --languages-dir (if provided)
  // 2) default_roots()
  auto try_under = [&](const fs::path& root) -> std::optional<fs::path> {
    fs::path m = root / languageArg / "manifest.json";
    std::error_code ec;
    if (fs::exists(m, ec)) return fs::canonical(m, ec);
    return std::nullopt;
  };

  if (languagesDirOpt) {
    if (auto r = try_under(*languagesDirOpt)) return r;
  }
  for (const auto& root : default_roots()) {
    if (auto r = try_under(root)) return r;
  }

  return std::nullopt;
}

std::optional<nlohmann::json>
load_manifest_resolved(const std::string& languageArg,
                       const std::optional<fs::path>& languagesDirOpt,
                       std::string& err)
{
  auto p = resolve_manifest_path(languageArg, languagesDirOpt);
  if (!p) { err = "Could not locate manifest for '" + languageArg + "'"; return std::nullopt; }
  try {
    std::ifstream in(*p, std::ios::binary);
    if (!in) { err = "Cannot open manifest: " + p->string(); return std::nullopt; }
    nlohmann::json j; in >> j; return j;
  } catch (const std::exception& e) {
    err = std::string("Invalid JSON in manifest: ") + e.what();
    return std::nullopt;
  }
}

} // namespace bucle::cli::paths
