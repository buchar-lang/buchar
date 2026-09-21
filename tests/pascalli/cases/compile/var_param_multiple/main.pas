// =============================================
// File: tests\pascalli\cases\compile\var_param_multiple\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program VarParamMultiple;

procedure Swap(var a: integer; var b: integer);
var t: integer;
begin
  t := a;
  a := b;
  b := t
end;

var x: integer;
var y: integer;
begin
  x := 3;
  y := 7;
  Swap(x, y);
  writeln(x);
  writeln(y)
end.
