// =============================================
// File: tests\pascalli\cases\compile\subrange_constant_out_of_range_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
// PASCALLI/ARRAY-BOUNDS: a constant outside a subrange's range is refused where
// it is assigned, returned or passed.
program SubrangeConstantOutOfRange;
type
  TDigit = 0..9;
const
  Big = 20;
var
  d: TDigit;

function Digit: TDigit;
begin
  Digit := 10
end;

procedure Show(x: TDigit);
begin
  writeln(x)
end;

begin
  d := 12;
  d := -1;
  d := Big;
  Show(15)
end.
