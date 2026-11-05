// =============================================
// File: tests\pascalli\cases\compile\func_result_element_assignment_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/SEM-FIX-2: outside its own body, a subscript of a function names an
// element of a call's result, which is no variable: the store would reach a
// temporary and be lost.
program FuncResultElementAssignmentError;
type
  TPair = array[1..2] of string;

function Pair: TPair;
begin
  Pair[1] := 'a';
  Pair[2] := 'b'
end;

begin
  Pair[1] := 'z'
end.
