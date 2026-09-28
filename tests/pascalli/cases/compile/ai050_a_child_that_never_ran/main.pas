// =============================================
// File: tests\pascalli\cases\compile\ai050_a_child_that_never_ran\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
program Guide;
var
  r: TProcessResult;
begin
// snippet-doc:begin example
writeln(ExecuteProcess('no_such_program.exe'));   (* -1 *)

r := CaptureProcess('no_such_program.exe');
writeln(r.status = ProcNotFound);                 (* true *)
writeln(r.code);                                  (* -1 *)
writeln(length(r.output))                         (* 0 *)
// snippet-doc:end example
end.
