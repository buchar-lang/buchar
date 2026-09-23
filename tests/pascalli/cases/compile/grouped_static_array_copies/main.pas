// =============================================
// File: tests\\pascalli\\cases\\compile\\grouped_static_array_copies\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program GroupedStaticArrayCopies;
type Pair = array[0..1] of integer;
var
  first, second, firstCopy, secondCopy: Pair;
begin
  first[0] := 1;
  first[1] := 2;
  second[0] := 3;
  second[1] := 4;
  writeln(first[0]);
  writeln(first[1]);
  writeln(second[0]);
  writeln(second[1]);
  firstCopy := first;
  secondCopy := second;
  firstCopy[0] := 99;
  writeln(firstCopy[0]);
  writeln(firstCopy[1]);
  writeln(secondCopy[0]);
  writeln(secondCopy[1]);
  writeln(first[0])
end.

