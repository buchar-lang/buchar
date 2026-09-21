// =============================================
// File: include\bucle\passes\bir_pass.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_PASSES_BIR_PASS_HPP
#define BUCLE_PASSES_BIR_PASS_HPP

#include <string>

namespace bucle { namespace bir { struct Module; } }

namespace bucle::passes {
struct BIRPass {
  virtual ~BIRPass() = default;
  virtual const char* name() const = 0;
  virtual bool run(bucle::bir::Module& m) = 0;
};

} // namespace

#endif // BUCLE_PASSES_BIR_PASS_HPP
