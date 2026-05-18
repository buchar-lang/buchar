// =============================================
// File: include\bucle\bir\module.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_BIR_MODULE_HPP
#define BUCLE_BIR_MODULE_HPP

#include <string>
#include <deque>
#include <unordered_set>
#include <vector>
#include <bucle/compiler/bir/function.hpp>
#include <bucle/compiler/bir/types.hpp>

namespace bucle::bir {

// funcs is a std::deque so that push_back (e.g. adding runtime-hook stubs)
// never invalidates existing Function* pointers held by Builder::F or
// the lowering context's currentFn.
struct Module {
  std::string name = "bucle-module";
  bool isUnit = false;
  std::unordered_set<std::string> exportedFunctions;
  std::vector<Type*> types;     // optional; for uniqueing later
  std::deque<Function> funcs;
  // TODO: globals, data layout, attrs
};

} // namespace bucle::bir

#endif // BUCLE_BIR_MODULE_HPP
