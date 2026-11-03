// =============================================
// File: src\tools\bglab\commands\licence_command.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include "licence_command.hpp"

#include <filesystem>
#include <iostream>
#include <string>
#include <system_error>
#include <vector>

#if defined(_WIN32)
#include <windows.h>
#endif

namespace fs = std::filesystem;

namespace bglab {
namespace {

// The notices are found beside the running executable, as the compilers'
// `licence` finds its own: never through an environment variable or a
// build-machine path.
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

// Every file NOTICE names that covers bglab, at the path the bglab image puts
// it (DG-BUCLE-LAB-5-A): one licenses/ directory, since that image carries no
// target sysroot to keep the LLVM Project and mingw-w64 runtime texts beside.
// The compilers' list less NOTICE-COMPILED-PROGRAM.txt, because bglab builds
// no program. tests/runtime/check_license_notices.py checks that NOTICE names
// each one and that the bglab image carries exactly these.
const char* const kStagedNotices[] = {
  "licenses/NOTICE",
  "licenses/LICENSE",
  "licenses/COPYRIGHT",
  "licenses/TRADEMARKS.md",
  "licenses/Apache-2.0.txt",
  "licenses/LLVM-exception.txt",
  "licenses/MIT.txt",
  "licenses/LicenseRef-BUCHAR-marks.txt",
  "licenses/CC-BY-4.0.txt",
  "licenses/nlohmann-json.licence.mit",
  "licenses/cxxopts.licence.mit",
  "licenses/LLVM-LICENSE.TXT",
  "licenses/COPYING.MinGW-w64-runtime.txt",
};

const char* const kSummary = R"(BGLAB - licensing summary
=========================

This tool                                Apache-2.0 WITH LLVM-exception
    Copyright (c) 2025-2026 Pavel Mokry. The marks are reserved - see
    TRADEMARKS.md. What the starter grammars keep under results/ is
    CC-BY-4.0. COPYRIGHT is the map.

What you make with it                    no obligation from this project
    The grammars and sources you write are yours, and so are the trees
    bglab prints and draws from them. An HTML page it writes also carries
    a short style sheet and script of this project's; you may use,
    change and pass on such a page without mentioning this project.

This executable, if you redistribute it  Apache-2.0 section 4 applies in full
    It is statically linked and contains this project's lexer, grammar,
    parser and tree code, libc++, libunwind, the compiler-rt builtins, the
    mingw-w64 runtime, nlohmann/json and cxxopts. It contains no LLVM or
    LLD library and builds no program, so no compiled-program notice
    applies. Ship the licence texts and NOTICE with the binary. NOTICE
    lists them and says why.
)";

class LicenceCommand final : public bucle::cli::Subcommand {
public:
  const char* name() const override { return "licence"; }
  const char* help() const override {
    return "state what this tool contains and which notice files ship with it";
  }

  int run(const std::vector<std::string>& args) override {
    for (const std::string& arg : args) {
      if (arg == "--help" || arg == "-h") {
        std::cout << "Usage: bglab licence\n\n" << help() << "\n\n"
                  << "Takes no options. Prints the licensing summary and reports which notice\n"
                     "files are present beside this executable.\n";
        return 0;
      }
      std::cerr << "bglab licence: unexpected argument '" << arg
                << "' (the command takes none; try --help)\n";
      return 2;
    }

    std::cout << kSummary;
    reportStagedNotices();
    return 0;
  }

private:
  static void reportStagedNotices() {
    const fs::path base = current_executable_dir();
    std::cout << "\nNotice files beside this executable\n";
    if (base.empty()) {
      std::cout << "    (the path of this executable could not be determined, so nothing\n"
                   "    was checked)\n";
      return;
    }
    std::cout << "    " << base.string() << "\n\n";

    std::size_t missing = 0;
    for (const char* rel : kStagedNotices) {
      std::error_code ec;
      const bool present = fs::exists(base / rel, ec) && !ec;
      if (!present) ++missing;
      std::cout << (present ? "    [ ok ]  " : "    [ -- ]  ") << rel << "\n";
    }

    if (missing == 0) return;
    std::cout << "\n    " << missing
              << " of the files this distribution should carry are absent.\n"
                 "    In a build tree that means the staging step did not run; in a\n"
                 "    distribution it means the distribution is incomplete.\n";
  }
};

} // namespace

std::unique_ptr<bucle::cli::Subcommand> make_licence_command() {
  return std::make_unique<LicenceCommand>();
}

} // namespace bglab
