// =============================================
// File: tests\pascalli\cases\compile\ai012_forward_declaration\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
program Guide;
// snippet-doc:begin example
function Foo: integer; forward;
function Foo: integer;
begin
  Foo := 42
end;
// snippet-doc:end example
begin
end.
