// =============================================
// File: include/bucle/gen/emit_fmt_package.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_CPPGEN_EMIT_FMT_PACKAGE_HPP
#define BUCLE_CPPGEN_EMIT_FMT_PACKAGE_HPP

#include <bucle/fmt/fmt_package.hpp>

#include <string>
#include <vector>

namespace bucle::cppgen::fmtgen {

struct FmtEmitOptions {
    std::string outRoot;
    std::string acronym;
};

struct FmtEmitResult {
    std::vector<std::string> outputs;  // paths of all emitted files
};

// Emit four C++ files from a FmtPackage:
//   <lang>_formatter.hpp / .cpp   — Generated<Lang>Formatter class with format_node dispatch
//   <lang>_fmt_defaults.hpp / .cpp — get<Lang>FmtDefaults() compiled-in defaults function
//   <lang>_fmt_init.cpp            — static registerLanguageFormatter call
//
// Returns false and fills *err on failure.
bool emit_fmt_from_package(const ::bucle::fmt::FmtPackage& package,
                            const FmtEmitOptions& opt,
                            FmtEmitResult* result,
                            std::string* err);

} // namespace bucle::cppgen::fmtgen

#endif // BUCLE_CPPGEN_EMIT_FMT_PACKAGE_HPP
