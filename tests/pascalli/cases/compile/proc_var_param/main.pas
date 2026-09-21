// =============================================
// File: tests\pascalli\cases\compile\proc_var_param\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program ProcVarParam;
procedure Say;
begin
  writeln(3)
end;
procedure Run(p: procedure);
begin
  p()
end;
var myP: procedure;
begin
  myP := Say;
  Run(myP)
end.
