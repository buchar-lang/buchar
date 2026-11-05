// =============================================
// File: tests\pascalli\cases\compile\subrange_argument_runtime_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
// PASCALLI/ARRAY-BOUNDS: an integer passed to a subrange value parameter is
// accepted, and checked against its range at the call. It used to be refused
// whatever its value.
program SubrangeArgument;
type
  TDigit = 0..9;
var
  n: integer;

procedure Show(x: TDigit);
begin
  writeln(x)
end;

begin
  n := 9;
  Show(n);
  n := 12;
  Show(n)
end.
