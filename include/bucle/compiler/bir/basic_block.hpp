// =============================================
// File: include\bucle\bir\basic_block.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_BIR_BASIC_BLOCK_HPP
#define BUCLE_BIR_BASIC_BLOCK_HPP

#include <string>
#include <vector>
#include <bucle/compiler/bir/instruction.hpp>

namespace bucle::bir {

struct BasicBlock {
  std::string name;
  std::vector<Instr> insts;
};

} // namespace bucle::bir

#endif // BUCLE_BIR_BASIC_BLOCK_HPP
