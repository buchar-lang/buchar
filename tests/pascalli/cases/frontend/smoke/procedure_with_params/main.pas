// =============================================
// File: tests\pascalli\cases\frontend\smoke\procedure_with_params\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program ProcParams;
var a: integer;
procedure Add(x: integer; y: integer);
begin
  x := x + y
end;
begin
  a := 1;
  Add(a, 5)
end.