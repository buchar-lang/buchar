// =============================================
// File: include/bucle/compiler/dyn-lower/validator.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_LOWER_VALIDATOR_HPP
#define BUCLE_LOWER_VALIDATOR_HPP

#include <bucle/compiler/dyn-lower/package.hpp>

#include <string>

namespace bucle::lower {

bool validateLoweringPackage(const LoweringPackage& package, std::string* err);

} // namespace bucle::lower

#endif // BUCLE_LOWER_VALIDATOR_HPP
