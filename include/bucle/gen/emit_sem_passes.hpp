// =============================================
// File: include\bucle\cppgen\emit_sem_passes.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_CPPGEN_EMIT_SEM_PASSES_HPP
#define BUCLE_CPPGEN_EMIT_SEM_PASSES_HPP

#include <bucle/compiler/sem/package.hpp>

#include <string>
#include <vector>

namespace bucle::cppgen::semgen {

struct SemEmitOptions {
  std::string outRoot;
  std::string acronym;
};

struct SemEmitResult {
  std::vector<std::string> outputs;
};

bool emit_sem_from_package(const ::bucle::sem::SemanticPackage& package,
                           const SemEmitOptions& opt,
                           SemEmitResult* result,
                           std::string* err);

} // namespace bucle::cppgen::semgen

#endif // BUCLE_CPPGEN_EMIT_SEM_PASSES_HPP
