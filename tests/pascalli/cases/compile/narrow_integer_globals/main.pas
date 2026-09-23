// =============================================
// File: tests\\pascalli\\cases\\compile\\narrow_integer_globals\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program NarrowIntegerGlobals;
var
  signedByte, negativeByte: shortint;
  wideSigned: integer;
  unsignedByte: byte;
  unsignedWord: word;
  unsignedLong, cardinalValue: longword;
begin
  signedByte := 100;
  wideSigned := 1000;
  negativeByte := -128;
  unsignedByte := 255;
  unsignedWord := 65535;
  unsignedLong := 4294967295;
  cardinalValue := 2147483647;
  writeln(signedByte);
  writeln(wideSigned);
  writeln(negativeByte);
  writeln(unsignedByte);
  writeln(unsignedWord);
  writeln(unsignedLong);
  writeln(cardinalValue)
end.

