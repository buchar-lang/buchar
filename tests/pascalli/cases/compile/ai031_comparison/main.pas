// =============================================
// File: tests\pascalli\cases\compile\ai031_comparison\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
program Guide;
var a, b: integer; eq, ne, lt, le, gt, ge: boolean;
begin
// snippet-doc:begin example
eq := a = b; ne := a <> b;
lt := a < b; le := a <= b; gt := a > b; ge := a >= b
// snippet-doc:end example
end.
