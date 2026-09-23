// =============================================
// File: tests\\pascalli\\cases\\compile\\character_basics_extended\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program CharacterBasicsExtended;
var
  first, second, mutableValue: char;
begin
  first := Chr(65);
  writeln(first);
  writeln(Ord(first));
  writeln(Chr(66));
  second := Chr(98);
  writeln(second);
  writeln(first = Chr(65));
  writeln(first <> Chr(66));
  writeln(Chr(97) < Chr(122));
  writeln(Chr(122) > Chr(97));
  writeln(Succ(Chr(97)));
  writeln(Pred(Chr(98)));
  mutableValue := Chr(109);
  mutableValue := Chr(110);
  writeln(mutableValue)
end.
