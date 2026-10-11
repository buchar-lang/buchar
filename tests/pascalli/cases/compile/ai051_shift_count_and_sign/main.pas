// =============================================
// File: tests\pascalli\cases\compile\ai051_shift_count_and_sign\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program Guide;
var a, n: integer;
begin
  a := -8;
  n := 64;
// snippet-doc:begin example
writeln(a shr 1);        (* 9223372036854775804: shr shifts in zeros *)
writeln(a div 2);        (* -4 *)
writeln(1 shl n);        (* 0: a count of 64 or more gives 0 *)
writeln(a shr n)         (* 0 *)
// snippet-doc:end example
end.
