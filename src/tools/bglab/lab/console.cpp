// =============================================
// File: src\tools\bglab\lab\console.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include "console.hpp"

#include <cstdio>
#include <fstream>
#include <iostream>

#if defined(_WIN32)
#include <windows.h>
#endif

namespace bglab {
namespace {

#if defined(_WIN32)
// True, with the text written, when standard output is a console. A console's
// code page is the user's, so UTF-8 bytes would print as mojibake there.
bool write_console(const std::string& utf8) {
  HANDLE out = GetStdHandle(STD_OUTPUT_HANDLE);
  DWORD mode = 0;
  if (out == INVALID_HANDLE_VALUE || out == nullptr || !GetConsoleMode(out, &mode))
    return false;
  if (utf8.empty()) return true;
  const int n = MultiByteToWideChar(CP_UTF8, 0, utf8.data(), static_cast<int>(utf8.size()),
                                    nullptr, 0);
  if (n <= 0) return false;
  std::wstring wide(static_cast<std::size_t>(n), L'\0');
  MultiByteToWideChar(CP_UTF8, 0, utf8.data(), static_cast<int>(utf8.size()),
                      wide.data(), n);
  DWORD written = 0;
  return WriteConsoleW(out, wide.data(), static_cast<DWORD>(wide.size()), &written, nullptr) != 0;
}
#endif

} // namespace

void write_stdout(const std::string& utf8) {
  std::cout.flush();
#if defined(_WIN32)
  if (write_console(utf8)) return;
#endif
  std::fwrite(utf8.data(), 1, utf8.size(), stdout);
  std::fflush(stdout);
}

bool write_file(const std::string& path, const std::string& utf8, std::string* error) {
  std::ofstream out(path, std::ios::binary | std::ios::trunc);
  if (!out) {
    if (error) *error = "cannot write '" + path + "'";
    return false;
  }
  out.write(utf8.data(), static_cast<std::streamsize>(utf8.size()));
  if (!out) {
    if (error) *error = "cannot write '" + path + "'";
    return false;
  }
  return true;
}

} // namespace bglab
