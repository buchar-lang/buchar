// =============================================
// File: include\bucle\sem\names.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_SEM_NAMES_HPP
#define BUCLE_SEM_NAMES_HPP

#include <string>
#include <string_view>

namespace bucle::sem {

std::string canonicalize_name(std::string_view text, bool case_sensitive);
bool names_equal(std::string_view lhs, std::string_view rhs, bool case_sensitive);

} // namespace bucle::sem

#endif // BUCLE_SEM_NAMES_HPP
