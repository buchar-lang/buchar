// =============================================
// File: tests\\pascalli\\cases\\compile\\fixed_string_mixed_builtins\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program FixedStringMixedBuiltins;
type BufferText = string[16];
var
  fixed: BufferText;
  arcValue: string;
  blank: string[4];
begin
  fixed := 'hello';
  arcValue := 'hello';
  writeln(fixed = arcValue);
  writeln(arcValue = fixed);
  writeln(fixed = 'hello');
  writeln('hello' = fixed);
  writeln(fixed <> arcValue);
  writeln(fixed <> 'world');
  writeln(Pos(fixed, 'say hello now'));
  writeln(Pos('ell', fixed));
  writeln(Pos(fixed, arcValue));
  writeln(Concat(fixed, arcValue));
  writeln(Concat(arcValue, fixed));
  writeln(Length(blank));
  writeln(blank = '');
  writeln(Concat(blank, fixed))
end.

