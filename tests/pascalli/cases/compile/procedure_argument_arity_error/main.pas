// =============================================
// File: tests\pascalli\cases\compile\procedure_argument_arity_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program ProcedureArgumentArityError;
procedure Touch;
begin
  writeln(1)
end;
begin
  Touch(1)
end.
