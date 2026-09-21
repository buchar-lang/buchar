// =============================================
// File: languages\buchar\fmt\include\bucle\langs\buchar\fmt\buchar_formatter.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef LANGUAGES_BUCHAR_FMT_INCLUDE_BUCLE_LANGS_BUCHAR_FMT_BUCHAR_FORMATTER_HPP
#define LANGUAGES_BUCHAR_FMT_INCLUDE_BUCLE_LANGS_BUCHAR_FMT_BUCHAR_FORMATTER_HPP

#include <bucle/fmt/comment_map.hpp>
#include <bucle/fmt/fmt_options.hpp>
#include <bucle/fmt/fmt_result.hpp>
#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <iosfwd>
#include <string>
#include <unordered_map>

namespace bucle { namespace langs { namespace buchar { namespace fmt { 
class GeneratedBucharFormatter {
public:
    GeneratedBucharFormatter();

    bool format(const ::bucle::ast::BaseASTNode& root,
                const ::bucle::fmt::CommentMap& comments,
                const ::bucle::fmt::FmtOptions& opts,
                std::ostream& out,
                ::bucle::fmt::FmtResult& result);

private:
    std::unordered_map<std::string, int> prec_table_;
};

} } } } 
#endif // LANGUAGES_BUCHAR_FMT_INCLUDE_BUCLE_LANGS_BUCHAR_FMT_BUCHAR_FORMATTER_HPP
