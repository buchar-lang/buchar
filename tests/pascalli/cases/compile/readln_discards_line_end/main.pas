// =============================================
// File: tests\pascalli\cases\compile\readln_discards_line_end\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/STR-PLUS: ReadLn discards the rest of its line after a number or a
// char, and a bare ReadLn skips one line. A string already reads to the line
// end, so ReadLn(s) discards nothing more.
program ReadlnDiscardsLineEnd;
var
  n, m: integer;
  s, t: string;
begin
  ReadLn(n);
  ReadLn(s);
  ReadLn;
  ReadLn(t);
  Read(m);
  writeln(n, '|', s, '|', t, '|', m)
end.
