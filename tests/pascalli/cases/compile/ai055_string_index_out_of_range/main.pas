// =============================================
// File: tests\pascalli\cases\compile\ai055_string_index_out_of_range\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
program Guide;
var s: string; c: char;
begin
  s := 'abc';
// snippet-doc:begin example
c := s[Length(s) + 1];   (* runtime error: string index 4 out of range for a string of length 3 *)
// snippet-doc:end example
end.
