// =============================================
// File: tests\pascalli\cases\compile\uses_func_value\funcs.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

unit funcs;

interface
  procedure Say;
  function GetAnswer: integer;
  var handler: procedure;
  procedure Run(q: procedure);

implementation

  procedure Say;
  begin
    writeln(7)
  end;

  function GetAnswer: integer;
  begin
    GetAnswer := 42
  end;

  procedure Run(q: procedure);
  begin
    q()
  end;

end.
