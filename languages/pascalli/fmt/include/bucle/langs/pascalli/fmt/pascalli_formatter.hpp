// =============================================
// File: languages\pascalli\fmt\include\bucle\langs\pascalli\fmt\pascalli_formatter.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef LANGUAGES_PASCALLI_FMT_INCLUDE_BUCLE_LANGS_PASCALLI_FMT_PASCALLI_FORMATTER_HPP
#define LANGUAGES_PASCALLI_FMT_INCLUDE_BUCLE_LANGS_PASCALLI_FMT_PASCALLI_FORMATTER_HPP

#include <bucle/fmt/comment_map.hpp>
#include <bucle/fmt/fmt_options.hpp>
#include <bucle/fmt/fmt_result.hpp>
#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <iosfwd>
#include <string>
#include <unordered_map>

namespace bucle { namespace langs { namespace pascalli { namespace fmt { 
class GeneratedPascalliFormatter {
public:
    GeneratedPascalliFormatter();

    bool format(const ::bucle::ast::BaseASTNode& root,
                const ::bucle::fmt::CommentMap& comments,
                const ::bucle::fmt::FmtOptions& opts,
                std::ostream& out,
                ::bucle::fmt::FmtResult& result);

private:
    std::unordered_map<std::string, int> prec_table_;
};

} } } } 
#endif // LANGUAGES_PASCALLI_FMT_INCLUDE_BUCLE_LANGS_PASCALLI_FMT_PASCALLI_FORMATTER_HPP
