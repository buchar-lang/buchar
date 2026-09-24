// =============================================
// File: include/bucle/build_info.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_BUILD_INFO_HPP
#define BUCLE_BUILD_INFO_HPP

namespace bucle {

// The facts a support or audit question asks of a binary that is already
// built: which version it claims to be, and which commit and toolchain
// produced it (BUCLE/REPRO-1).
//
// The definitions are generated. CMake configures src/cli/cmd/build_info.cpp.in
// into the build tree, so the values are fixed when the tree is configured
// rather than read from the environment when the binary runs - a compiler that
// answered from its surroundings could be moved and change its answer, which is
// the opposite of what these are for.
//
// Every one returns a stable non-null string. A fact CMake could not establish
// reads "unknown" rather than being absent, so a caller never has to decide
// what an empty answer means.

// The project version, from project(... VERSION) in CMakeLists.txt. It is
// hand-set: this project carries no tags, so nothing derives it.
const char* buildVersion();

// The abbreviated commit the source tree sat on when it was configured, with
// "-dirty" appended when tracked files had uncommitted changes. Reads "unknown"
// outside a Git worktree - a source archive, for example.
const char* buildCommit();

// The version of the LLVM this compiler was linked against.
const char* buildLlvmVersion();

} // namespace bucle

#endif // BUCLE_BUILD_INFO_HPP
