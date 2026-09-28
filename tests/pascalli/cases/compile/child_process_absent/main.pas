(* =============================================
   File: tests\pascalli\cases\compile\child_process_absent\main.pas
   =============================================
   This file is part of the Buchar and Bucle Project.
   SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
   SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
   PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language
   Implementation

   BUCHAR/1-43 - what ExecuteProcess and CaptureProcess answer when there is no
   child. The path names a file that cannot exist, so every observation here is
   machine-independent; a case that actually starts something lives in
   tests/runtime/check_language_process.py, which builds its own child. *)
program ChildProcessAbsent;
var
  missing: string;
  r: TProcessResult;
  copy: TProcessResult;
begin
  missing := 'no_such_program_pascalli.exe';

  writeln(ExecuteProcess(missing));
  writeln(ExecuteProcess(missing, 'one', 'two'));

  r := CaptureProcess(missing);
  writeln(r.status = ProcOk);
  writeln(r.status = ProcNotFound);
  writeln(r.code);
  writeln(length(r.output));
  writeln(length(r.error));

  copy := r;
  writeln(copy.status = ProcNotFound);
  writeln(copy.code)
end.
