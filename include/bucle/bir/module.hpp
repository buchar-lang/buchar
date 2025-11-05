// =============================================
// File: include\bucle\bir\module.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_BIR_MODULE_HPP
#define BUCLE_BIR_MODULE_HPP

#include <string>
#include <vector>
#include <bucle/bir/function.hpp>
#include <bucle/bir/types.hpp>

namespace bucle::bir {

struct Module {
  std::string name = "bucle-module";
  std::vector<Type*> types;     // optional; for uniqueing later
  std::vector<Function> funcs;
  // TODO: globals, data layout, attrs
};

} // namespace bucle::bir

#endif // BUCLE_BIR_MODULE_HPP
