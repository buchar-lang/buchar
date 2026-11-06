// =============================================
// File: tests\pascalli\cases\compile\func_result_field_assignment_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/FIELD-INDEX: outside its own body, a field of a function's result,
// and an element of one, is no variable however the chain mixes them: the
// store would reach a temporary and be lost.
program FuncResultFieldAssignmentError;
type
  TItem = record
    k: integer;
    v: array[1..2] of integer;
  end;
  TItems = array[1..2] of TItem;

function Make: TItem;
begin
  Make.k := 1
end;

function Pair: TItems;
begin
  Pair[1].k := 2
end;

begin
  Make.k := 5;
  Make.v[1] := 5;
  Pair[1].k := 5
end.
