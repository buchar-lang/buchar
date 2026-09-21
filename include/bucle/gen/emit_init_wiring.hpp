// =============================================
// File: include/bucle/gen/emit_init_wiring.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_CPPGEN_EMIT_INIT_WIRING_HPP
#define BUCLE_CPPGEN_EMIT_INIT_WIRING_HPP

#include <bucle/util/json_wrapper.hpp>

#include <string>
#include <vector>

namespace bucle::cppgen::initgen {

struct InitEmitOptions {
  std::string outRoot;
  std::string acronym;
  std::string language;
  nlohmann::json passAliases;
  std::vector<std::string> defaultPlan;
  std::string lexerFunc;
  std::string lexerNs;
  std::string parserClass;
  std::string parserNs;
  bool scaffoldEnabled = false;
  std::string lowerContextComment;
  nlohmann::json manifest;
};

struct InitEmitResult {
  std::vector<std::string> outputs;
};

// Generates ordinary integration wiring below opt.outRoot. These files
// participate in regular `bucle gen` inventory and submission.
bool emit_init_wiring(const InitEmitOptions& opt,
                      InitEmitResult* result,
                      std::string* err);

// Generates one-time scaffold files below opt.outRoot. These files are
// consumed only by `bucle bootstrap`; ordinary `bucle gen` never emits them.
bool emit_bootstrap_scaffold(const InitEmitOptions& opt,
                             InitEmitResult* result,
                             std::string* err);

} // namespace bucle::cppgen::initgen

#endif // BUCLE_CPPGEN_EMIT_INIT_WIRING_HPP
