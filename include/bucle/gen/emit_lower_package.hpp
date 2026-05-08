// =============================================
// File: include/bucle/gen/emit_lower_package.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_CPPGEN_EMIT_LOWER_PACKAGE_HPP
#define BUCLE_CPPGEN_EMIT_LOWER_PACKAGE_HPP

#include <bucle/compiler/dyn-lower/package.hpp>

#include <string>
#include <vector>

namespace bucle::cppgen::lowergen {

struct LowerEmitOptions {
  std::string outRoot;
  std::string acronym;
};

struct LowerEmitResult {
  std::vector<std::string> outputs;
};

bool emit_lower_from_package(const ::bucle::lower::LoweringPackage& package,
                              const LowerEmitOptions& opt,
                              LowerEmitResult* result,
                              std::string* err);

} // namespace bucle::cppgen::lowergen

#endif // BUCLE_CPPGEN_EMIT_LOWER_PACKAGE_HPP
