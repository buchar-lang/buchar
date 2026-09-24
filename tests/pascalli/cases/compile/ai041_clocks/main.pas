// =============================================
// File: tests\pascalli\cases\compile\ai041_clocks\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
program Guide;
var t0: real; i, total: integer;
begin
// snippet-doc:begin example
t0 := Now;
for i := 1 to 100000 do
  total := total + i;
writeln(Now - t0 >= 0.0)   (* true *)
// snippet-doc:end example
end.
