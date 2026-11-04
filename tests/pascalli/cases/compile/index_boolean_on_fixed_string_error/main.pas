// =============================================
// File: tests\pascalli\cases\compile\index_boolean_on_fixed_string_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program IndexBooleanOnFixedStringError;
var
  name: string[8];
  c: char;
begin
  name := 'ab';
  c := name[true]
end.
