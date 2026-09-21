// =============================================
// File: include/bucle/gen/gen_common.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_GEN_GEN_COMMON_HPP
#define BUCLE_GEN_GEN_COMMON_HPP

#include <algorithm>
#include <string>
#include <string_view>
#include <unordered_map>
#include <utility>
#include <vector>

namespace bucle::gen {

// ---- Path helpers ----

// Strip everything up to and including the first "/include/" segment,
// returning a public include path like "bucle/langs/foo/bar.hpp".
// Falls back to the basename if "/include/" is not found.
std::string to_public_include_path(std::string path);

// ---- Namespace helpers ----

// Emit nested namespace opens for a "::" separated namespace string.
// "a::b::c" → "namespace a { namespace b { namespace c { "
std::string ns_open(const std::string& ns);

// Emit matching closing braces.
// "a::b::c" → "} } } "
std::string ns_close(const std::string& ns);

// ---- C++ string literal helpers ----

// Escape special characters in s (no surrounding quotes).
std::string cxx_escape(std::string_view s);

// Escape s and wrap in double quotes: "content".
// Handles \\, \", \n, \r, \t, and low control chars as \xNN.
std::string cxx_string_literal(std::string_view s);

// ---- Identifier helpers ----

// Replace every non-alnum/underscore character with '_'; prepend '_' if the
// result would start with a digit or is empty.
std::string sanitize_ident(const std::string& s);

// ---- Include guard helpers ----

// Convert a relative path string to an ALL_CAPS include guard macro name
// (alnum kept uppercase, everything else → '_').
std::string make_guard(std::string s);

// ---- Deterministic-iteration helpers ----

// Sort an unordered_map's entries by key before an emitter walks them for
// text output. A std::unordered_map's iteration order is standard-library-
// implementation-defined, so an emitter that walks one directly produces
// text whose byte order depends on which toolchain built `bucle.exe` (MSVC
// STL vs. libc++ — BUCLE/TOOLCHAIN). Every generator that turns a name-keyed
// unordered_map into generated text should go through this first.
template <typename V>
std::vector<std::pair<std::string, V>>
sorted_by_key(const std::unordered_map<std::string, V>& m) {
  std::vector<std::pair<std::string, V>> out(m.begin(), m.end());
  std::sort(out.begin(), out.end(),
            [](const auto& a, const auto& b) { return a.first < b.first; });
  return out;
}

} // namespace bucle::gen

#endif // BUCLE_GEN_GEN_COMMON_HPP
