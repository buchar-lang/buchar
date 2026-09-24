// =============================================
// File: tests\pascalli\cases\compile\ai028_arithmetic_division_by_zero\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
program Guide;
var i: integer;
begin
// snippet-doc:begin example
i := 17 div 0;                  (* error: division by zero: the divisor of 'div' is zero *)
// snippet-doc:end example
end.
