// =============================================
// File: languages\bubas\fmt\include\bucle\langs\bubas\fmt\bubas_formatter.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUBAS’s Ultrasimple BUCLE Applied Syntax

#ifndef LANGUAGES_BUBAS_FMT_INCLUDE_BUCLE_LANGS_BUBAS_FMT_BUBAS_FORMATTER_HPP
#define LANGUAGES_BUBAS_FMT_INCLUDE_BUCLE_LANGS_BUBAS_FMT_BUBAS_FORMATTER_HPP

#include <bucle/fmt/comment_map.hpp>
#include <bucle/fmt/fmt_options.hpp>
#include <bucle/fmt/fmt_result.hpp>
#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <iosfwd>
#include <string>
#include <unordered_map>

namespace bucle { namespace langs { namespace bubas { namespace fmt { 
class GeneratedBubasFormatter {
public:
    GeneratedBubasFormatter();

    bool format(const ::bucle::ast::BaseASTNode& root,
                const ::bucle::fmt::CommentMap& comments,
                const ::bucle::fmt::FmtOptions& opts,
                std::ostream& out,
                ::bucle::fmt::FmtResult& result);

private:
    std::unordered_map<std::string, int> prec_table_;
};

} } } } 
#endif // LANGUAGES_BUBAS_FMT_INCLUDE_BUCLE_LANGS_BUBAS_FMT_BUBAS_FORMATTER_HPP
