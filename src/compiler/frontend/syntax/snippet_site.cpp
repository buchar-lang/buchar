// =============================================
// File: src\compiler\frontend\syntax\snippet_site.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/frontend/syntax/snippet_site.hpp>

namespace bucle::syntax {

std::string_view grammar_file_leaf(std::string_view path) noexcept {
    const auto pos = path.find_last_of("/\\");
    return pos == std::string_view::npos ? path : path.substr(pos + 1);
}

} // namespace bucle::syntax
