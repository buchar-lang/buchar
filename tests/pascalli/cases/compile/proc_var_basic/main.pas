// =============================================
// File: tests\pascalli\cases\compile\proc_var_basic\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program ProcVarBasic;
procedure Say;
begin
  writeln(7)
end;
var p: procedure;
begin
  p := Say;
  p()
end.
