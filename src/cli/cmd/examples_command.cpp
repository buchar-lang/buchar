// =============================================
// File: src/cli/cmd/examples_command.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/cli/cmd/examples_command.hpp>

#include <algorithm>
#include <cctype>
#include <filesystem>
#include <iostream>
#include <string>
#include <system_error>
#include <vector>

namespace fs = std::filesystem;

#if defined(_WIN32)
#include <windows.h>
#endif

namespace bucle::cli {
namespace {

// The resolution `licence` and `explain` use: the examples are found relative
// to the running executable, never through an environment variable or a
// build-machine absolute path.
fs::path current_executable_dir() {
#if defined(_WIN32)
  wchar_t buf[MAX_PATH];
  const DWORD n = GetModuleFileNameW(nullptr, buf, MAX_PATH);
  if (n > 0 && n < MAX_PATH) return fs::path(buf).parent_path();
#else
  std::error_code ec;
  const fs::path self = fs::read_symlink("/proc/self/exe", ec);
  if (!ec) return self.parent_path();
#endif
  return {};
}

// A language key names a folder, so it is held to a key's shape: nothing
// typed after `--language` can climb out of `examples/`.
bool is_language_key(const std::string& text) {
  if (text.empty() || !std::islower(static_cast<unsigned char>(text[0])))
    return false;
  return std::all_of(text.begin(), text.end(), [](char c) {
    const unsigned char ch = static_cast<unsigned char>(c);
    return std::islower(ch) || std::isdigit(ch) || ch == '_';
  });
}

std::vector<std::string> sorted_subdirectories(const fs::path& dir) {
  std::vector<std::string> names;
  std::error_code ec;
  for (fs::directory_iterator it(dir, ec), end; !ec && it != end;
       it.increment(ec)) {
    std::error_code kind;
    if (it->is_directory(kind)) names.push_back(it->path().filename().u8string());
  }
  std::sort(names.begin(), names.end());
  return names;
}

// A bundle is `<area>/<bundle>`, the layout every installed example has.
// Each is read from the folders, so the answer is what this installation
// carries, and an `--only` value is matched against them, never joined to a
// path as typed.
std::vector<std::string> list_bundles(const fs::path& root) {
  std::vector<std::string> bundles;
  for (const std::string& area : sorted_subdirectories(root))
    for (const std::string& bundle : sorted_subdirectories(root / fs::u8path(area)))
      bundles.push_back(area + "/" + bundle);
  return bundles;
}

// `physics` selects an area, `physics/05_orbital_period` one bundle; a
// backslash is accepted where a reader on Windows types one.
std::vector<std::string> select_bundles(const std::vector<std::string>& all,
                                        std::string only) {
  std::replace(only.begin(), only.end(), '\\', '/');
  while (!only.empty() && only.back() == '/') only.pop_back();
  std::vector<std::string> chosen;
  for (const std::string& bundle : all)
    if (bundle == only || bundle.rfind(only + "/", 0) == 0)
      chosen.push_back(bundle);
  return chosen;
}

bool is_within(const fs::path& inner, const fs::path& outer) {
  std::error_code ec;
  const fs::path a = fs::weakly_canonical(inner, ec);
  if (ec) return false;
  const fs::path b = fs::weakly_canonical(outer, ec);
  if (ec) return false;
  auto ai = a.begin();
  for (auto bi = b.begin(); bi != b.end(); ++bi, ++ai) {
    if (bi->empty()) continue;          // a trailing separator
    if (ai == a.end() || *ai != *bi) return false;
  }
  return true;
}

// An installed file may be read-only; its copy is the reader's to change.
void make_writable(const fs::path& root) {
  std::error_code ec;
  for (fs::recursive_directory_iterator it(root, ec), end; !ec && it != end;
       it.increment(ec)) {
    std::error_code kind;
    if (it->is_regular_file(kind))
      fs::permissions(it->path(), fs::perms::owner_write,
                      fs::perm_options::add, kind);
  }
}

class ExamplesCommand final : public Subcommand {
public:
  ExamplesCommand(const char* binaryName, const char* language)
      : binaryName_(binaryName), language_(language ? language : "") {}

  const char* name() const override { return "examples"; }
  const char* help() const override {
    return "copy the examples this installation carries into a folder of "
           "your own";
  }

  int run(const std::vector<std::string>& args) override {
    std::string language = language_;
    std::string destination;
    std::string only;
    bool list = false;
    for (std::size_t i = 0; i < args.size(); ++i) {
      const std::string& arg = args[i];
      if (arg == "--help" || arg == "-h") {
        printUsage();
        return 0;
      }
      if (arg == "--list") {
        list = true;
      } else if (arg == "--only" || (language_.empty() && arg == "--language")) {
        if (i + 1 >= args.size()) {
          std::cerr << "examples: " << arg << " needs a value (try --help)\n";
          return 2;
        }
        (arg == "--only" ? only : language) = args[++i];
      } else if (!arg.empty() && arg[0] == '-') {
        std::cerr << "examples: unknown option '" << arg << "' (try --help)\n";
        return 2;
      } else if (destination.empty()) {
        destination = arg;
      } else {
        std::cerr << "examples: expected at most one destination folder "
                     "(try --help)\n";
        return 2;
      }
    }
    if (language.empty()) {
      std::cerr << "examples: name the language with --language, such as "
                   "--language buchar (try --help)\n";
      return 2;
    }
    if (!is_language_key(language)) {
      std::cerr << "examples: '" << language << "' is not a language key\n";
      return 2;
    }

    const fs::path base = current_executable_dir();
    if (base.empty()) {
      std::cerr << "examples: the path of this executable could not be "
                   "determined, so the examples cannot be found\n";
      return 1;
    }
    const fs::path root = base / "examples" / fs::u8path(language);
    std::error_code ec;
    if (!fs::is_directory(root, ec)) {
      std::cerr << "examples: no " << language << " examples are installed "
                   "beside this executable\n    (looked in "
                << root.u8string() << ")\n"
                << "    They ship with an installation; a build tree has "
                   "none.\n";
      return 1;
    }

    const std::vector<std::string> all = list_bundles(root);
    if (list) {
      for (const std::string& bundle : all) std::cout << bundle << "\n";
      return 0;
    }
    const std::vector<std::string> chosen =
        only.empty() ? all : select_bundles(all, only);
    if (chosen.empty()) {
      std::cerr << "examples: no example matches '" << only << "'; "
                << binaryName_ << " examples --list names them\n";
      return 1;
    }

    const fs::path target = fs::absolute(
        fs::u8path(destination.empty() ? language + "-examples" : destination),
        ec);
    if (ec) {
      std::cerr << "examples: '" << destination << "' is not a usable path\n";
      return 2;
    }
    if (is_within(target, base / "examples")) {
      std::cerr << "examples: " << target.u8string() << " is inside the "
                   "installed examples; name a folder of your own\n";
      return 1;
    }

    // Nothing the reader changed is ever overwritten or mixed with a fresh
    // copy: an existing bundle folder refuses the whole command before any
    // file is written, and an existing destination is otherwise welcome.
    std::vector<std::string> existing;
    for (const std::string& bundle : chosen)
      if (fs::exists(target / fs::u8path(bundle), ec)) existing.push_back(bundle);
    if (!existing.empty()) {
      std::cerr << "examples: " << existing.size()
                << (existing.size() == 1 ? " example to copy already exists"
                                         : " examples to copy already exist")
                << " in " << target.u8string()
                << ", so nothing was copied:\n";
      for (const std::string& bundle : existing)
        std::cerr << "    " << bundle << "\n";
      std::cerr << "    Name another folder, or copy others with --only.\n";
      return 1;
    }

    for (const std::string& bundle : chosen) {
      const fs::path to = target / fs::u8path(bundle);
      fs::create_directories(to.parent_path(), ec);
      if (!ec) fs::copy(root / fs::u8path(bundle), to,
                        fs::copy_options::recursive, ec);
      if (ec) {
        std::cerr << "examples: copying " << bundle << " to "
                  << to.u8string() << " failed: " << ec.message() << "\n";
        return 1;
      }
      make_writable(to);
    }
    // The set's own files, such as its README, come with the whole set and
    // are left alone where the reader already has them.
    if (only.empty()) {
      for (fs::directory_iterator it(root, ec), end; !ec && it != end;
           it.increment(ec)) {
        std::error_code file;
        const fs::path to = target / it->path().filename();
        if (it->is_regular_file(file) && !fs::exists(to, file)) {
          fs::copy_file(it->path(), to, file);
          fs::permissions(to, fs::perms::owner_write, fs::perm_options::add,
                          file);
        }
      }
    }

    std::cout << "copied " << chosen.size()
              << (chosen.size() == 1 ? " example" : " examples") << " to "
              << target.u8string() << "\n";
    return 0;
  }

private:
  void printUsage() const {
    const bool fused = language_.empty();
    std::cout << "Usage: " << binaryName_ << " examples"
              << (fused ? " --language <lang>" : "")
              << " [<folder>] [--only <area>[/<example>]]\n"
              << "       " << binaryName_ << " examples"
              << (fused ? " --language <lang>" : "") << " --list\n\n"
              << help() << ".\n\n"
              << "Copies the examples installed beside this executable into "
                 "<folder>, by default\n"
              << (fused ? "<lang>" : language_)
              << "-examples in the current folder, and prints where they "
                 "went. Each example\nkeeps its <area>/<example> path. "
                 "An example that already exists in <folder>\nis never "
                 "overwritten: the command then copies nothing and names it.\n\n"
              << "  --only <area>[/<example>]  copy one area, or one example\n"
              << "  --list                     print the examples, one per "
                 "line\n";
    if (fused)
      std::cout << "  --language <lang>          the language whose examples "
                   "to copy\n";
  }

  const char* binaryName_;
  std::string language_;
};

} // namespace

std::unique_ptr<Subcommand> make_examples_command(const char* binaryName,
                                                  const char* language) {
  return std::make_unique<ExamplesCommand>(binaryName, language);
}

} // namespace bucle::cli
