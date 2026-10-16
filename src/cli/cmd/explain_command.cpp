// =============================================
// File: src/cli/cmd/explain_command.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/cli/cmd/explain_command.hpp>

#include <algorithm>
#include <cctype>
#include <filesystem>
#include <fstream>
#include <iostream>
#include <iterator>
#include <sstream>
#include <string>
#include <vector>

namespace fs = std::filesystem;

#if defined(_WIN32)
#include <windows.h>
#endif

namespace bucle::cli {
namespace {

// The resolution `licence` and the LLVM pipeline use: the pages are found
// relative to the running executable, never through an environment variable
// or a build-machine absolute path.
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

// A code is one capital letter and four digits (DG-DIAG-CODE-B), whichever
// language owns the letter. Holding the argument to that shape is also what
// keeps it a file name: nothing the user types can climb out of the folder.
bool normalize_code(const std::string& text, std::string& code) {
  if (text.size() != 5) return false;
  code.clear();
  for (std::size_t i = 0; i < text.size(); ++i) {
    const unsigned char ch = static_cast<unsigned char>(text[i]);
    if (i == 0 ? !std::isalpha(ch) : !std::isdigit(ch)) return false;
    code.push_back(static_cast<char>(std::toupper(ch)));
  }
  return true;
}

// The page without its leading comment block - the generated-file notice and
// the SPDX lines, which a reader in a terminal has no use for.
std::string page_body(const std::string& text) {
  std::istringstream in(text);
  std::string line;
  std::string out;
  bool head = true;
  while (std::getline(in, line)) {
    if (!line.empty() && line.back() == '\r') line.pop_back();
    if (head) {
      const bool comment = line.rfind("<!--", 0) == 0
                           && line.size() >= 3
                           && line.compare(line.size() - 3, 3, "-->") == 0;
      if (comment || line.empty()) continue;
      head = false;
    }
    out += line;
    out += '\n';
  }
  return out;
}

class ExplainCommand final : public Subcommand {
public:
  ExplainCommand(const char* binaryName, const char* language)
      : binaryName_(binaryName), language_(language) {}

  const char* name() const override { return "explain"; }
  const char* help() const override {
    return "print the page that explains a diagnostic code, such as the code "
           "in error[B0023]:";
  }

  int run(const std::vector<std::string>& args) override {
    for (const std::string& arg : args) {
      if (arg == "--help" || arg == "-h") {
        std::cout << "Usage: " << binaryName_ << " explain <code>\n\n"
                  << help() << "\n\n"
                  << "Prints the page installed with the documentation: the "
                     "refused program, the\nmessage, why the compiler refuses "
                     "it, and a program that compiles.\n";
        return 0;
      }
    }
    if (args.size() != 1) {
      std::cerr << "explain: expected one diagnostic code, such as B0023 "
                   "(try --help)\n";
      return 2;
    }
    std::string code;
    if (!normalize_code(args[0], code)) {
      std::cerr << "explain: '" << args[0] << "' is not a diagnostic code; "
                   "a code is a letter and four digits, such as B0023\n";
      return 2;
    }

    const fs::path base = current_executable_dir();
    if (base.empty()) {
      std::cerr << "explain: the path of this executable could not be "
                   "determined, so the pages cannot be found\n";
      return 1;
    }
    const fs::path errors = base / "docs" / "markdown" / "languages"
                            / language_ / "errors";
    std::error_code ec;
    if (!fs::is_directory(errors, ec)) {
      std::cerr << "explain: no error pages are installed beside this "
                   "executable\n    (looked in " << errors.string() << ")\n"
                << "    They ship with the documentation of an installation; "
                   "a build tree has none.\n";
      return 1;
    }

    std::ifstream in(errors / (code + ".md"), std::ios::binary);
    if (!in) {
      std::cerr << "explain: no page explains " << code << ".\n";
      reportAvailable(errors);
      return 1;
    }
    const std::string text((std::istreambuf_iterator<char>(in)),
                           std::istreambuf_iterator<char>());
    std::cout << page_body(text);
    return 0;
  }

private:
  // The codes that do have a page, read from the folder rather than from a
  // list, so the answer is what this installation carries.
  static void reportAvailable(const fs::path& errors) {
    std::vector<std::string> codes;
    std::error_code ec;
    for (const auto& entry : fs::directory_iterator(errors, ec)) {
      const fs::path file = entry.path();
      if (file.extension() == ".md") codes.push_back(file.stem().string());
    }
    if (codes.empty()) return;
    std::sort(codes.begin(), codes.end());
    std::cerr << "    Pages are installed for:";
    for (const std::string& c : codes) std::cerr << " " << c;
    std::cerr << "\n";
  }

  const char* binaryName_;
  const char* language_;
};

} // namespace

std::unique_ptr<Subcommand> make_explain_command(const char* binaryName,
                                                 const char* language) {
  return std::make_unique<ExplainCommand>(binaryName, language);
}

} // namespace bucle::cli
