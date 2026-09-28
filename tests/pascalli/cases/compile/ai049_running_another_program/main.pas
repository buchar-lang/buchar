// =============================================
// File: tests\pascalli\cases\compile\ai049_running_another_program\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
program Guide;
var
  code: integer;
  r: TProcessResult;
begin
// snippet-doc:begin example
code := ExecuteProcess('C:\Windows\System32\cmd.exe', '/c', 'echo hello');
writeln(code);                        (* 0 - the child's own exit code *)

r := CaptureProcess('C:\Windows\System32\cmd.exe', '/c', 'echo hello');
writeln(r.status = ProcOk);           (* true *)
writeln(r.code);                      (* 0 *)
write(r.output);                      (* hello *)
writeln(length(r.error))              (* 0 *)
// snippet-doc:end example
end.
