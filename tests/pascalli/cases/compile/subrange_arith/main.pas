// =============================================
// File: tests\pascalli\cases\compile\subrange_arith\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program SubrangeArith;
type
  Small = 0..100;
var
  a, b: Small;
begin
  a := 3;
  b := 4;
  writeln(a + b)
end.
