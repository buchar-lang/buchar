// =============================================
// File: src\tools\bglab\lab\console.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BGLAB_LAB_CONSOLE_HPP
#define BGLAB_LAB_CONSOLE_HPP

#include <string>

namespace bglab {

// Writes UTF-8 text to standard output. A Windows console is given it as
// UTF-16, so the tree's box-drawing characters and a non-ASCII lexeme read
// correctly whatever the console's code page, which the program never
// changes. A pipe or a file is given the bytes unchanged, so a golden sees
// exactly what was rendered.
void write_stdout(const std::string& utf8);

// Writes UTF-8 text to `path` byte for byte. False, with `*error` set, when the
// file cannot be written.
bool write_file(const std::string& path, const std::string& utf8, std::string* error);

} // namespace bglab

#endif // BGLAB_LAB_CONSOLE_HPP
