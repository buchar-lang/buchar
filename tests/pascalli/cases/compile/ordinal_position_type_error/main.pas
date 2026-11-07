// =============================================
// File: tests\pascalli\cases\compile\ordinal_position_type_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI/CHAR-LITERAL: a case label is of its selector's type, a `for` bound
// of its control variable's, and the elements of one set of one base. None was
// checked: `case c of 1:` never matched, and a string label or set element
// failed IR verification.
program OrdinalPositionTypeError;
type
  Color = (Red, Green, Blue);
var
  c: char;
  n: integer;
  r: real;
  s: string;
  e: Color;
  letters: set of char;
  colors: set of Color;
begin
  c := 'a';
  n := 1;
  case c of
    1: writeln(1);
    'ab': writeln(2);
  end;
  case n of
    'b': writeln(3);
    2.5: writeln(4);
  end;
  case s of
    'x': writeln(5);
  end;
  for c := 1 to 3 do writeln(c);
  for n := 'a' to 'c' do writeln(n);
  for n := 1 to 2.5 do writeln(n);
  for r := 1 to 3 do writeln(r);
  letters := [1, 2];
  letters := ['a', 1];
  letters := ['ab'];
  letters := ['a'..1];
  colors := letters;
  letters := letters + [1];
  writeln(c in [1, 2], e in letters)
end.
