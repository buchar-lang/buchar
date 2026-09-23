// =============================================
// File: tests\\pascalli\\cases\\compile\\static_array_return_local\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program StaticArrayReturnLocal;
type IntTriple = array[0..2] of integer;
function Pick: IntTriple;
begin
  Pick[0] := 10;
  Pick[1] := 20;
  Pick[2] := 30
end;
var values: IntTriple;
begin
  values := Pick;
  writeln(values[0]);
  writeln(values[1]);
  writeln(values[2])
end.

