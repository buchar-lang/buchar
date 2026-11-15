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

// The release version, `<major>.<minor>.<release>`: major and minor from
// project(... VERSION) in CMakeLists.txt, hand-set because this project carries
// no tags, and the patch the release number below (BUCHAR/INSTALL-9). The patch
// reads 0 outside a Git worktree. Every image, package and export is named by
// this string.
const char* buildVersion();

// The abbreviated commit the source tree sat on when it was configured, with
// "-dirty" appended when tracked files had uncommitted changes. Reads "unknown"
// outside a Git worktree - a source archive, for example.
const char* buildCommit();

// How many commits are reachable from that one: `git rev-list --count HEAD`.
// A build number in the ordinary sense - it rises with every commit on the
// line being built, so two releases can be ordered by it without parsing a
// commit hash or consulting the repository.
//
// It is derived rather than stored, which keeps BUCLE/REPRO-1's property
// intact: the count is a function of the commit graph, so two worktrees at one
// commit compute the same number and still produce identical bytes.
//
// It counts from HEAD, so it answers for what was built. On `main` and
// `integration` that rises monotonically; on a phase branch it is the
// integration count plus that branch's own commits, and two parallel phase
// branches can therefore report the same number. A release is cut from the
// release line, where the number is unambiguous. Reads "unknown" outside a
// Git worktree.
const char* buildNumber();

// How many distinct days carry a commit reachable from that one, by committer
// date in the zone the commit recorded (BUCHAR/INSTALL-8). It rises on the
// first commit of a new day, so it names a day of the release line where the
// build number names a commit. Derived for the build number's reason, and
// branch-relative on the same terms. Reads "unknown" outside a Git worktree.
const char* buildRelease();

// The version of the LLVM this compiler was linked against.
const char* buildLlvmVersion();

} // namespace bucle

#endif // BUCLE_BUILD_INFO_HPP
