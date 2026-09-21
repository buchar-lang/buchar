// =============================================
// File: tests\pascalli\cases\compile\uses_array_subrange\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program UsesArraySubrange;
uses shapes;
var
  d: TDigit;
  v: TVec;
begin
  d := 5;
  v[1] := 42;
  v[3] := 7;
  writeln(d);
  writeln(v[1]);
  writeln(v[3])
end.
