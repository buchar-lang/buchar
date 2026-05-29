// =============================================
// File: languages\bubas\fmt\src\bubas_fmt_init.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUBAS’s Ultrasimple BUCLE Applied Syntax

#include <bucle/langs/bubas/fmt/bubas_formatter.hpp>
#include <bucle/langs/bubas/fmt/bubas_fmt_defaults.hpp>
#include <bucle/fmt/fmt_registry.hpp>

namespace {
struct BubasFmtRegistrar {
    BubasFmtRegistrar() {
        static bucle::langs::bubas::fmt::GeneratedBubasFormatter s_fmt;
        ::bucle::fmt::registerLanguageFormatter(
            "bubas",
            [](const ::bucle::ast::BaseASTNode& root,
               const ::bucle::fmt::CommentMap& cm,
               const ::bucle::fmt::FmtOptions& opts,
               std::ostream& out,
               ::bucle::fmt::FmtResult& result) {
                return s_fmt.format(root, cm, opts, out, result);
            });
        ::bucle::fmt::registerLanguageFormatterDefaults(
            "bubas",
            ::bucle::langs::bubas::fmt::getBubasFmtDefaults);
    }
} s_bubas_fmt_registrar;
} // namespace
