// =============================================
// File: tests\pascalli\cases\compile\ai029_arithmetic_runtime_zero_divisor\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
program Guide;
var i, value, divisor: integer;
begin
  value := 17;
  divisor := 0;
// snippet-doc:begin example
i := value div divisor;         (* runtime error: 'div' divisor is zero *)
// snippet-doc:end example
end.
