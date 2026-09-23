// =============================================
// File: tests\\pascalli\\cases\\compile\\procedure_value_argument\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program ProcedureValueArgument;
procedure SayValue;
begin
  writeln(3)
end;
procedure Run(action: procedure);
begin
  action()
end;
var selected: procedure;
begin
  selected := SayValue;
  Run(selected)
end.

