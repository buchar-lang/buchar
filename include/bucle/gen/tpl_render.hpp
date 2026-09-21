// =============================================
// File: include/bucle/gen/tpl_render.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_GEN_TPL_RENDER_HPP
#define BUCLE_GEN_TPL_RENDER_HPP

#include <initializer_list>
#include <string>
#include <string_view>
#include <vector>

namespace bucle::gen {

// A single key→value binding for tpl_render.
// Both key and value are non-owning views — the caller must keep the
// underlying strings alive for the duration of the tpl_render call.
struct TplVar {
    std::string_view key;
    std::string_view value;
};

// Replace every {{KEY}} occurrence in tpl with the matching value.
// Unresolved placeholders are emitted verbatim (permissive — no assert).
// Use the initializer_list overload for fixed var sets (zero heap allocation).
std::string tpl_render(const char* tpl,
                       std::initializer_list<TplVar> vars);

// Use the vector overload when vars must be built conditionally at runtime.
std::string tpl_render(const char* tpl,
                       const std::vector<TplVar>& vars);

} // namespace bucle::gen

#endif // BUCLE_GEN_TPL_RENDER_HPP
