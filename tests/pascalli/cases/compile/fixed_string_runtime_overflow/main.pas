// =============================================
// File: tests\pascalli\cases\compile\fixed_string_runtime_overflow\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program FixedStringRuntimeOverflow;
var
  heap: string;
  fixed: string[3];
begin
  heap := 'four';
  fixed := heap;
  writeln(fixed)
end.
