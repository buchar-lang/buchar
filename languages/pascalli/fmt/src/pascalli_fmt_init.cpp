// =============================================
// File: languages\pascalli\fmt\src\pascalli_fmt_init.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/fmt/pascalli_formatter.hpp>
#include <bucle/langs/pascalli/fmt/pascalli_fmt_defaults.hpp>
#include <bucle/fmt/fmt_registry.hpp>

namespace {
struct PascalliFmtRegistrar {
    PascalliFmtRegistrar() {
        static bucle::langs::pascalli::fmt::GeneratedPascalliFormatter s_fmt;
        ::bucle::fmt::registerLanguageFormatter(
            "pascalli",
            [](const ::bucle::ast::BaseASTNode& root,
               const ::bucle::fmt::CommentMap& cm,
               const ::bucle::fmt::FmtOptions& opts,
               std::ostream& out,
               ::bucle::fmt::FmtResult& result) {
                return s_fmt.format(root, cm, opts, out, result);
            });
        ::bucle::fmt::registerLanguageFormatterDefaults(
            "pascalli",
            ::bucle::langs::pascalli::fmt::getPascalliFmtDefaults);
    }
} s_pascalli_fmt_registrar;
} // namespace
