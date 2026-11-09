// =============================================
// File: tests\pascalli\cases\compile\forward_pointer_target_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/LOWER-FIX-8: only a pointer type's target may be declared after it,
// and only in the same type section. An array element, a parameter of a
// procedure type, a pointer whose target is in a later section and a
// variable's pointer type still report the use before the declaration.
// `PLate = ^TLate` reports nothing. A target whose own type failed was
// reported where it failed, so `PBad = ^TBad` reports nothing more.
program ForwardPointerTargetError;
type
  TArr = array[1..2] of TLate;
  TProc = procedure(p: TLate);
  PLate = ^TLate;
  PBad = ^TBad;
  POther = ^TOther;
  TLate = integer;
  TBad = nosuch;
type
  TOther = integer;
var
  q: ^TAfter;
type
  TAfter = integer;
begin
end.
