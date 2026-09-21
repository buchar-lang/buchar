// =============================================
// File: tests\pascalli\cases\frontend\smoke\function_decl_and_call\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program FuncCall;
var a: integer;
function F(x: integer): integer;
begin
  F := x + 1
end;
begin
  a := F(3)
end.