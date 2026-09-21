// =============================================
// File: tests\pascalli\cases\compile\uses_basic\mylib.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

unit mylib;

interface
  procedure Greet;
  function GetVal: Integer;
  const MAGIC = 7;
  type TMode = (Fast, Slow);
  var RunCount: Integer;

implementation

  procedure Greet;
  begin
    writeln('hello from mylib')
  end;

  function GetVal: Integer;
  begin
    GetVal := 42
  end;

initialization
  begin
    RunCount := 0;
    writeln('mylib init')
  end

finalization
  begin
    writeln('mylib final')
  end

end.
