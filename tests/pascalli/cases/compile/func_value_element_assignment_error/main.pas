// =============================================
// File: tests\pascalli\cases\compile\func_value_element_assignment_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/SEM-FIX-2: a subscript of a function variable names an element of
// its call's result, which is no variable.
program FuncValueElementAssignmentError;
type
  TPair = array[1..2] of string;
var
  h: function: TPair;

function Pair: TPair;
begin
  Pair[1] := 'a';
  Pair[2] := 'b'
end;

begin
  h := Pair;
  h[1] := 'z'
end.
