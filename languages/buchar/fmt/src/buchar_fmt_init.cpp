// =============================================
// File: languages\buchar\fmt\src\buchar_fmt_init.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/fmt/buchar_formatter.hpp>
#include <bucle/langs/buchar/fmt/buchar_fmt_defaults.hpp>
#include <bucle/fmt/fmt_registry.hpp>

namespace {
struct BucharFmtRegistrar {
    BucharFmtRegistrar() {
        static bucle::langs::buchar::fmt::GeneratedBucharFormatter s_fmt;
        ::bucle::fmt::registerLanguageFormatter(
            "buchar",
            [](const ::bucle::ast::BaseASTNode& root,
               const ::bucle::fmt::CommentMap& cm,
               const ::bucle::fmt::FmtOptions& opts,
               std::ostream& out,
               ::bucle::fmt::FmtResult& result) {
                return s_fmt.format(root, cm, opts, out, result);
            });
        ::bucle::fmt::registerLanguageFormatterDefaults(
            "buchar",
            ::bucle::langs::buchar::fmt::getBucharFmtDefaults);
    }
} s_buchar_fmt_registrar;
} // namespace
