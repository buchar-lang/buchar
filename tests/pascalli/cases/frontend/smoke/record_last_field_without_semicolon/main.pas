// =============================================
// File: tests\pascalli\cases\frontend\smoke\record_last_field_without_semicolon\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program RecordLastFieldWithoutSemicolon;
type
  One = record v: integer end;
  Two = record x: real; y: real end;
var value: Two;
begin
  value.x := 1.0;
  value.y := 2.0
end.
