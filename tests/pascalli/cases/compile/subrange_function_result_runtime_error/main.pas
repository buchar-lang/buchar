// =============================================
// File: tests\pascalli\cases\compile\subrange_function_result_runtime_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
// PASCALLI/ARRAY-BOUNDS: a subrange function result is checked when assigned.
program SubrangeFunctionResult;
type
  TDigit = 0..9;

function Digit(k: integer): TDigit;
begin
  Digit := k
end;

begin
  writeln(Digit(4));
  writeln(Digit(12))
end.
