// =============================================
// File: tests\\pascalli\\cases\\compile\\character_scalar_leaves\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program CharacterScalarLeaves;
type
  Cell = record
    value: char;
    number: integer;
  end;
  CharArray = array[0..2] of char;
function NextOf(value: char): char;
begin
  NextOf := Succ(value)
end;
function IsDigit(value: char): boolean;
begin
  IsDigit := (value >= Chr(48)) and (value <= Chr(57))
end;
var
  cellValue: Cell;
  values: CharArray;
  chars: set of char;
begin
  cellValue.value := Chr(81);
  cellValue.number := 7;
  writeln(cellValue.value, cellValue.number);
  values[0] := Chr(97);
  values[1] := Chr(98);
  values[2] := Chr(99);
  writeln(values[0]);
  writeln(values[1]);
  writeln(values[2]);
  chars := [Chr(97), Chr(98)];
  writeln(Chr(97) in chars);
  writeln(Chr(99) in chars);
  writeln(NextOf(Chr(97)));
  writeln(IsDigit(Chr(52)));
  writeln(IsDigit(Chr(120)));
  case Ord(cellValue.value) of
    81: writeln('queen');
  otherwise
    writeln('other')
  end
end.
