// =============================================
// File: tests\pascalli\fmt\routines.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program Routines;
var i, a, b: integer; x: real; ok: boolean; name: string[20];
procedure Later; forward;
function HostValue: integer; external;
procedure Later;
begin
  writeln('later')
end;
begin
  for i := 3 down to 1 do writeln(i);
  x := 1.0 / (-1.0 * x);
  a := (a + b) DIV 2;
  b := a - (b - a);
  ok := (a >= 1) AND (a <= 9);
  ok := not (ok or ok);
  Later
end.
