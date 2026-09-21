// =============================================
// File: include\bucle\bir\function.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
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
//
// isPure declares the function side-effect-free: its result depends only on its
// arguments, it reads and writes no memory, it always returns, and it does not
// unwind. The backend realizes this as LLVM function attributes, which is what
// lets a middle-end pass merge two calls with equal arguments; without it LLVM
// cannot rule out side effects and must keep both. Purity is a property of the
// declaration, not of any one call site, so it lives here rather than on Instr.
// The claim is language policy: core never decides that a name is pure, it only
// transports and realizes the decision a language lowering supplies (Tier B).
struct Function {
  std::string name;
  Type* type = nullptr; // function type
  std::deque<BasicBlock> blocks;
  bool isPure = false;
};

} // namespace bucle::bir

#endif // BUCLE_BIR_FUNCTION_HPP
