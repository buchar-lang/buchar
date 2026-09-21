// =============================================
// File: tests\pascalli\cases\compile\out_param_basic\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program OutParamBasic;

procedure GetValue(out result: integer);
begin
  result := 42
end;

var x: integer;
begin
  x := 0;
  GetValue(x);
  writeln(x)
end.
