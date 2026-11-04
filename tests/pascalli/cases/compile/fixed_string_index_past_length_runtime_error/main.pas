// =============================================
// File: tests\pascalli\cases\compile\fixed_string_index_past_length_runtime_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// A string[N] holds N characters at most, but only its length is indexable:
// writing past the end does not lengthen it.
program FixedStringIndexPastLengthRuntimeError;
var
  f: string[8];
  i: integer;
begin
  f := 'wxyz';
  f[4] := Chr(90);
  writeln(f);
  i := 6;
  f[i] := Chr(90);
  writeln(f)
end.
