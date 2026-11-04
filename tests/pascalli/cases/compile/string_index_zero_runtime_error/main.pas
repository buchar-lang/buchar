// =============================================
// File: tests\pascalli\cases\compile\string_index_zero_runtime_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// A string's first position is 1, so 0 is outside it, as is Length(s) + 1.
program StringIndexZeroRuntimeError;
var
  s: string;
  i: integer;
begin
  s := 'abcd';
  writeln(s[4]);
  i := 0;
  writeln(s[i])
end.
