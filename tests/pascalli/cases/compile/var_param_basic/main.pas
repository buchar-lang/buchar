// =============================================
// File: tests\pascalli\cases\compile\var_param_basic\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program VarParamBasic;

procedure Increment(var n: integer);
begin
  n := n + 1
end;

var x: integer;
begin
  x := 10;
  Increment(x);
  writeln(x)
end.
