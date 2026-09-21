// =============================================
// File: tests\pascalli\cases\compile\uses_func_value\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program UsesFuncValue;
uses funcs;
var
  f: function: integer;
  r: integer;
begin
  handler := Say;
  handler();
  Run(Say);
  f := GetAnswer;
  r := f;
  writeln(r)
end.
