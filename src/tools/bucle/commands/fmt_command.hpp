// =============================================
// File: src/tools/bucle/commands/fmt_command.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#pragma once

#include <bucle/cli/subcommand.hpp>
#include <memory>

namespace bucle::cli {
std::unique_ptr<Subcommand> make_fmt_command();
} // namespace bucle::cli
