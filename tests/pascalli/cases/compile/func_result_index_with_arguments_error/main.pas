// =============================================
// File: tests\pascalli\cases\compile\func_result_index_with_arguments_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/SEM-FIX-2: outside its own body, a function that takes arguments
// has no call to make when it is named as a subscript base. Before, the
// subscript was typed as the element and read 0.
program FuncResultIndexWithArgumentsError;
type
  TNums = array[1..3] of integer;
var
  n: integer;

function Nums(k: integer): TNums;
begin
  Nums[1] := k;
  Nums[2] := k + 1;
  Nums[3] := k + 2
end;

begin
  n := Nums[2];
  writeln(n)
end.
