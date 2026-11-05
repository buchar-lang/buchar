// =============================================
// File: tests\pascalli\cases\compile\subrange_assign_runtime_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
// PASCALLI/ARRAY-BOUNDS: a value assigned to a subrange variable is checked
// against its range. `d := d + 1` used to store 10 into a `0..9`.
program SubrangeAssign;
type
  TDigit = 0..9;
var
  d: TDigit;
  n: integer;
begin
  n := 9;
  d := n;
  writeln(d);
  d := d + 1;
  writeln('unreachable')
end.
