// =============================================
// File: include/bucle/compiler/dyn-lower/validator.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_LOWER_VALIDATOR_HPP
#define BUCLE_LOWER_VALIDATOR_HPP

#include <bucle/compiler/dyn-lower/package.hpp>

#include <string>
#include <unordered_set>

namespace bucle::lower {

bool validateLoweringPackage(const LoweringPackage& package, std::string* err);

// Register language-specific opcodes so validateLoweringPackage accepts them
// for packages whose LoweringPackage::language matches lang.
// Called once at static-init time by each language's dynamic_lowerer.cpp.
void registerLanguageOpcodes(const std::string& lang,
                             std::unordered_set<std::string> exprOpcodes,
                             std::unordered_set<std::string> stmtOpcodes);

} // namespace bucle::lower

#endif // BUCLE_LOWER_VALIDATOR_HPP
