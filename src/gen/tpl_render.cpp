// =============================================
// File: src/gen/tpl_render.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/gen/tpl_render.hpp>

#include <cstring>

namespace bucle::gen {

namespace {

std::string render_impl(const char* tpl, const TplVar* data, std::size_t count) {
    if (!tpl) return {};
    std::string out;
    const char* p = tpl;
    while (*p) {
        if (p[0] == '{' && p[1] == '{') {
            const char* close = std::strstr(p + 2, "}}");
            if (close) {
                const std::string_view key(p + 2,
                    static_cast<std::size_t>(close - (p + 2)));
                bool found = false;
                for (std::size_t i = 0; i < count; ++i) {
                    if (data[i].key == key) {
                        out += data[i].value;
                        found = true;
                        break;
                    }
                }
                if (!found) out.append(p, close + 2); // leave verbatim if unresolved
                p = close + 2;
                continue;
            }
        }
        out.push_back(*p++);
    }
    return out;
}

} // namespace

std::string tpl_render(const char* tpl, std::initializer_list<TplVar> vars) {
    return render_impl(tpl, vars.begin(), vars.size());
}

std::string tpl_render(const char* tpl, const std::vector<TplVar>& vars) {
    return render_impl(tpl, vars.data(), vars.size());
}

} // namespace bucle::gen
