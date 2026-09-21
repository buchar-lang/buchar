// =============================================
// File: tests\pascalli\cases\frontend\smoke\fixed_string_type\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program FixedStringType;
type LabelText = string[4 + 4];
var labelValue: LabelText;
begin
  labelValue := 'ready'
end.
