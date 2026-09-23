// =============================================
// File: tests\\pascalli\\cases\\compile\\function_argument_scalars\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program FunctionArgumentScalars;
function AddInts(x, y: integer): integer;
begin
  AddInts := x + y
end;
function FirstString(left, right: string): string;
begin
  FirstString := left
end;
function AddReals(value, increment: real): real;
begin
  AddReals := value + increment
end;
begin
  writeln(AddInts(10, 32));
  writeln(FirstString('hello', 'world'));
  writeln(AddReals(1.5, 1.5))
end.

