// =============================================
// File: tests\pascalli\cases\compile\array_function_result_index_runtime_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
// PASCALLI/ARRAY-BOUNDS: `F[k] := v` inside F subscripts its own result, and an
// index past the result's bounds traps. It used to write past the result's
// storage and crash at -O 0.
program ArrayFunctionResultIndex;
type
  Row = array[1..3] of integer;

function F(k: integer): Row;
begin
  F[1] := 0;
  F[2] := 0;
  F[3] := 0;
  F[k] := 1
end;

var r: Row;
begin
  r := F(5);
  writeln(r[1])
end.
