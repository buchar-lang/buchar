// =============================================
// File: tests\pascalli\cases\compile\integer_relations_boolean_output\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program IntegerRelationsBooleanOutput;
var
  ok: boolean;
begin
  ok := 1 < 2;
  writeln(ok);
  ok := 2 <= 2;
  writeln(ok);
  ok := 3 = 4;
  writeln(ok);
  ok := 5 <> 6;
  writeln(ok);
  ok := 7 > 8;
  writeln(ok);
  ok := 9 >= 1;
  writeln(ok)
end.
