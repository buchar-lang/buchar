// =============================================
// File: tests\\pascalli\\cases\\compile\\procedure_value_reassignment\\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program ProcedureValueReassignment;
procedure PrintOne;
begin
  writeln(1)
end;
procedure PrintTwo;
begin
  writeln(2)
end;
var action: procedure;
begin
  action := PrintOne;
  action();
  action := PrintTwo;
  action()
end.

