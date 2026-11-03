// =============================================
// File: tests\bglab\cases\ast_pascalli\input.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
program Contract;
var
  i, total: integer;
begin
  total := 0;
  for i := 1 to 3 do
    total := total + i * 2;
  if total > 4 then
    writeln(total)
  else
    writeln(-total)
end.
