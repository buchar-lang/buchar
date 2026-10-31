// =============================================
// File: src/cli/cmd/licence_command.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/cli/cmd/licence_command.hpp>

#include <filesystem>
#include <iostream>
#include <string>
#include <vector>

namespace fs = std::filesystem;

#if defined(_WIN32)
#include <windows.h>
#endif

namespace bucle::cli {
namespace {

// Same resolution compile_engine.cpp and the LLVM pipeline use for the target
// sysroot: the notices are found relative to the running executable, never
// through an environment variable or a build-machine absolute path.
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

// Every file NOTICE promises a distribution carries. The order is the order
// NOTICE lists them in, so the two can be read against each other, and
// tests/runtime/check_license_notices.py checks that they agree.
const char* const kStagedNotices[] = {
  "licenses/NOTICE",
  "licenses/NOTICE-COMPILED-PROGRAM.txt",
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
  "lib/targets/x86_64-windows-ucrt/LICENSE.TXT",
  "lib/targets/x86_64-windows-ucrt/COPYING.MinGW-w64-runtime.txt",
};

const char* const kSummary = R"(BUCHAR / BUCLE - licensing summary
==================================

This compiler                            Apache-2.0 WITH LLVM-exception
    Copyright (c) 2025-2026 Pavel Mokry. The editor integrations are MIT;
    the marks are reserved - see TRADEMARKS.md. What the examples write
    under results/ is CC-BY-4.0. COPYRIGHT is the map.

A program you compile with it            no obligation from this project
    The LLVM Exception waives Apache-2.0 sections 4(a), 4(b) and 4(d) for
    the runtime this compiler embeds in your program, and waives the
    sections that conflict with the GPLv2. Licence your program as you
    please, proprietary or GPLv2 included. You need not mention this
    project.

    Your program does contain the mingw-w64 C runtime, and parts of it ask
    that their notice be reproduced with a binary. One file discharges
    that, and mingw-w64 wrote it for exactly this purpose:

        lib/targets/x86_64-windows-ucrt/COPYING.MinGW-w64-runtime.txt

    Copy that file into your distribution. That is the whole requirement.
    NOTICE-COMPILED-PROGRAM.txt states the full component list and is
    written to be copied alongside it.

This executable, if you redistribute it  Apache-2.0 section 4 applies in full
    It is statically linked and contains LLVM and LLD, LLVM libc's
    elementary functions, libc++, libunwind, the compiler-rt builtins, the
    mingw-w64 runtime, nlohmann/json and cxxopts. Linking a library is not
    compiling, so the exception above does not reach this case: ship the
    licence texts and NOTICE with the binary. NOTICE lists them and says
    why.
)";

class LicenceCommand final : public Subcommand {
public:
  const char* name() const override { return "licence"; }
  const char* help() const override {
    return "state what this compiler and the programs it builds contain, and "
           "which notice files ship with each";
  }

  int run(const std::vector<std::string>& args) override {
    for (const std::string& arg : args) {
      if (arg == "--help" || arg == "-h") {
        std::cout << "Usage: licence\n\n" << help() << "\n\n"
                  << "Takes no options. Prints the licensing summary and "
                     "reports which notice\nfiles are present beside this "
                     "executable. docs/legal/compiler-output.md\ncarries the "
                     "reasoning.\n";
        return 0;
      }
      std::cerr << "licence: unexpected argument '" << arg
                << "' (the command takes none; try --help)\n";
      return 2;
    }

    std::cout << kSummary;
    reportStagedNotices();
    std::cout << "\nThe reasoning is in docs/legal/compiler-output.md.\n";
    return 0;
  }

private:
  // A summary that named files without saying whether they are there would be
  // the same silent no-op DG-LICENCE-G removed from the build, one level out.
  static void reportStagedNotices() {
    const fs::path base = current_executable_dir();
    std::cout << "\nNotice files beside this executable\n";
    if (base.empty()) {
      std::cout << "    (the path of this executable could not be "
                   "determined, so nothing was checked)\n";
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
                 "    In a build tree that means the staging step did not "
                 "run; in a\n    distribution it means the distribution is "
                 "incomplete.\n";
  }
};

} // namespace

std::unique_ptr<Subcommand> make_licence_command() {
  return std::make_unique<LicenceCommand>();
}

} // namespace bucle::cli
