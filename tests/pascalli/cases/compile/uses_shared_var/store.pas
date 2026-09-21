// =============================================
// File: tests\pascalli\cases\compile\uses_shared_var\store.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

unit store;

interface
  type TPoint = record
    x: integer;
    y: integer;
  end;
  type TVec = array[1..3] of integer;
  type TDigit = 0..9;
  type TColor = (Red, Green, Blue);
  type TColorSet = set of TColor;
  var origin: TPoint;
  var vec: TVec;
  var d: TDigit;
  var c: TColor;
  var flags: TColorSet;

implementation

end.
