// =============================================
// File: tests\pascalli\cases\compile\subrange_narrower_runtime_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
// PASCALLI/ARRAY-BOUNDS: a subrange assigned to a narrower subrange is checked
// against the narrower range.
program SubrangeNarrower;
var
  d: 0..9;
  e: 1..5;
begin
  d := 4;
  e := d;
  writeln(e);
  d := 7;
  e := d;
  writeln('unreachable')
end.
