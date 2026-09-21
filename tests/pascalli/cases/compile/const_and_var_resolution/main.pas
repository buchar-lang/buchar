// =============================================
// File: tests\pascalli\cases\compile\const_and_var_resolution\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program ConstAndVarResolution;
const
  Answer = 42;
var
  x: integer;
begin
  x := Answer;
  writeln(x)
end.
