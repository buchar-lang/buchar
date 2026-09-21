// =============================================
// File: tests\pascalli\cases\compile\case_basic\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program CaseBasic;
var x: integer;
begin
  x := 2;
  case x of
    1: writeln(1);
    2: writeln(2);
    3: writeln(3);
  otherwise
    writeln(0)
  end
end.
