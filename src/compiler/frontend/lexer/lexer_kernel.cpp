// =============================================
// File: src\core\lexer\lexer_kernel.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/frontend/lexer/lexer_kernel.hpp>
#include <algorithm>
#include <cctype>

namespace bucle::lex {

std::string to_lower_ascii(std::string s) {
    std::transform(s.begin(), s.end(), s.begin(), [](unsigned char c){
        return static_cast<char>(std::tolower(c));
    });
    return s;
}

bool is_ident_start(unsigned char ch) {
    return std::isalpha(ch) || ch == '_';
}

bool is_ident_continue(unsigned char ch) {
    return std::isalnum(ch) || ch == '_';
}

bool is_decimal_digit(unsigned char ch) {
    return ch >= '0' && ch <= '9';
}

} // namespace bucle::lex
