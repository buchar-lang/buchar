// =============================================
// File: tests\pascalli\cases\compile$1\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/SEM-FIX-3: a name no declaration reaches is reported where it is
// used. Before, `n := zz` read 0, the subscript, field, pointer and assignment
// targets lowered to nothing, the loop ran nothing, and a call failed in
// lowering as an internal error.
program UnknownIdentifierError;
var n: integer;
begin
  n := zz;
  zz[1] := 4;
  zz.x := 4;
  zz^ := 4;
  zz := 4;
  for zz := 1 to 2 do writeln(n);
  n := NoSuchFunction(1);
  NoSuchProcedure
end.
