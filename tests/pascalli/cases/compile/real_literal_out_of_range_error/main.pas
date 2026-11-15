// =============================================
// File: tests\\pascalli\\cases\\compile\\real_literal_out_of_range_error\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// A real literal past the largest real is refused at the literal.
program RealLiteralOutOfRangeError;
var x: real;
begin
  x := 2.0;
  writeln(x * 1.0e400)
end.
