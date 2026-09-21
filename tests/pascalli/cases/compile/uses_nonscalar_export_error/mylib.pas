// =============================================
// File: tests\pascalli\cases\compile\uses_nonscalar_export_error\mylib.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

unit mylib;

interface
  function GetVal: Integer;
  var Data: array[1..3] of Integer;

implementation

  function GetVal: Integer;
  begin
    GetVal := 42
  end;

end.
