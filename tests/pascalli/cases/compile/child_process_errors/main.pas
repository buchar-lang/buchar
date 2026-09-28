(* =============================================
   File: tests\pascalli\cases\compile\child_process_errors\main.pas
   =============================================
   This file is part of the Buchar and Bucle Project.
   SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
   SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
   PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language
   Implementation

   BUCHAR/1-43 - the refusals the child-process surface owes a located
   diagnostic for (SG1). The surface is variadic over strings, so what can be
   wrong is an operand's type, reported at the operand. *)
program ChildProcessErrors;
var
  n: integer;
begin
  n := 7;
  writeln(ExecuteProcess(n));
  writeln(ExecuteProcess('a.exe', n))
end.
