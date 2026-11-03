// =============================================
// File: tests\pascalli\fmt\unit_layout.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

unit UnitLayout;
interface
const
  base = 10;
var
  counter: integer;
procedure Reset;
function Next: integer;
implementation
procedure Reset;
begin
  counter := base
end;
function Next: integer;
begin
  counter := counter + 1;
  Next := counter
end;
end.
