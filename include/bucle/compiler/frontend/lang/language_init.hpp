// =============================================
// File: include\bucle\lang\language_init.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

// BUCLE Language Initialization Registry
// - One place to register per-language pipeline wiring (AST→BIR lowerers,
//   pass aliases/default plans, intrinsics, etc.)

#ifndef BUCLE_LANG_LANGUAGE_INIT_HPP
#define BUCLE_LANG_LANGUAGE_INIT_HPP

#include <functional>
#include <mutex>
#include <string>
#include <string_view>
#include <unordered_map>
#include <unordered_set>

namespace bucle::lang {

// A language initializer performs all pipeline wiring for a given language key.
using LanguageInitFn = void(*)();

// Register / query / run
bool register_language_init(const std::string& key, LanguageInitFn fn);
bool has_language_init(std::string_view key);
void initLanguage(std::string_view key);  // idempotent; safe to call multiple times

// Convenience macro mirroring BUCLE_REGISTER_PROVIDER
#define BUCLE_REGISTER_LANGUAGE_INIT(KEY, FN) \
  namespace { \
    struct FN##_langinit_registrar_ { \
      FN##_langinit_registrar_() { \
        ::bucle::lang::register_language_init(KEY, FN); \
      } \
    } FN##_langinit_registrar_instance_; \
  }

} // namespace bucle::lang

#endif // BUCLE_LANG_LANGUAGE_INIT_HPP