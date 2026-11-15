// =============================================
// File: tests\pascalli\cases\frontend\errors\string_literal_not_closed\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// BUCHAR/1-94: a quoted string ends on its line; one left open is refused at
// its opener rather than at the next quote below.

program OpenString;
var s, t: string;
begin
  s := 'oops;
  t := 'fine';
end.
