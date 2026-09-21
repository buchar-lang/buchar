// =============================================
// File: tests\pascalli\cases\compile\uses_func_return\calc.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

unit calc;

interface
  function GetVal: Integer;
  function Add(a, b: Integer): Integer;

implementation

  function GetVal: Integer;
  begin
    GetVal := 42
  end;

  function Add(a, b: Integer): Integer;
  begin
    Add := a + b
  end;

end.
