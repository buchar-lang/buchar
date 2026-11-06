// =============================================
// File: tests\pascalli\cases\compile\func_result_field_with_arguments_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/FIELD-INDEX: outside its own body, a function that takes arguments
// has no call to make when it is named as a field base, as it has none as a
// subscript base.
program FuncResultFieldWithArgumentsError;
type
  TItem = record
    k: integer;
  end;
var
  n: integer;

function MakeN(m: integer): TItem;
begin
  MakeN.k := m
end;

begin
  n := MakeN.k;
  writeln(n)
end.
