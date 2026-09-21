// =============================================
// File: tests\pascalli\cases\frontend\errors\proc_call_missing_parentheses\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program BadCall;
procedure P;
begin
end;
begin
  P(  // missing ) -- not allowed by grammar
end.