// =============================================
// File: include\bucle\bir\function.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_BIR_FUNCTION_HPP
#define BUCLE_BIR_FUNCTION_HPP

#include <string>
#include <deque>
#include <bucle/compiler/bir/basic_block.hpp>
#include <bucle/compiler/bir/types.hpp>

namespace bucle::bir {

// blocks is a std::deque so that push_back never invalidates existing
// BasicBlock* pointers or references held by the Builder or lowering visitors.
struct Function {
  std::string name;
  Type* type = nullptr; // function type
  std::deque<BasicBlock> blocks;
};

} // namespace bucle::bir

#endif // BUCLE_BIR_FUNCTION_HPP
