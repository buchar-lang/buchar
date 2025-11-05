// =============================================
// File: include\bucle\bir\function.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_BIR_FUNCTION_HPP
#define BUCLE_BIR_FUNCTION_HPP

#include <string>
#include <vector>
#include <bucle/bir/basic_block.hpp>
#include <bucle/bir/types.hpp>

namespace bucle::bir {

struct Function {
  std::string name;
  Type* type = nullptr; // function type
  std::vector<BasicBlock> blocks;
};

} // namespace bucle::bir

#endif // BUCLE_BIR_FUNCTION_HPP
