// =============================================
// File: tests\pascalli\cases\compile\forward_now_optional\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program ForwardNowOptional;
(* 'forward' still declares a subprogram ahead of its definition, and it is now
   optional: the two pairs below differ only in whether it is written, and they
   compute the same thing. *)
function Declared: integer; forward;
function UsesDeclared: integer;
begin
  UsesDeclared := Declared + 1
end;
function Declared: integer;
begin
  Declared := 41
end;
function UsesUndeclared: integer;
begin
  UsesUndeclared := Undeclared + 1
end;
function Undeclared: integer;
begin
  Undeclared := 41
end;
begin
  writeln(UsesDeclared);
  writeln(UsesUndeclared)
end.
