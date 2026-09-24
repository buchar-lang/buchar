// =============================================
// File: tests\pascalli\cases\frontend\guide\ai047_unit_exports_and_lifecycle\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
unit mylib;
interface
  procedure Greet;
  function GetValue: integer;
  const MAGIC = 7;
  type Mode = (Fast, Slow);
  var RunCount: integer;
implementation
  procedure Greet;
  begin
    writeln('hello')
  end;
  function GetValue: integer;
  begin
    GetValue := 42
  end;
initialization
  begin RunCount := 0 end
finalization
  begin writeln('final') end
end.
