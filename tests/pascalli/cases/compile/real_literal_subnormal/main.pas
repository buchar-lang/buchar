// =============================================
// File: tests\\pascalli\\cases\\compile\\real_literal_subnormal\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// A real literal below the normal range is its value, and one below the
// smallest subnormal rounds to zero.
program RealLiteralSubnormal;
var tiny: real;
begin
  tiny := 1.0e-310;
  writeln(tiny * 1.0e10);
  writeln(1.0e-400)
end.
