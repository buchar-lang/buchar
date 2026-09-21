// =============================================
// File: tests\pascalli\cases\compile\forward_func_basic\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program ForwardFuncBasic;
function Foo: integer; forward;
function Bar: integer;
begin
  Bar := Foo
end;
function Foo: integer;
begin
  Foo := 42
end;
begin
  writeln(Bar)
end.
