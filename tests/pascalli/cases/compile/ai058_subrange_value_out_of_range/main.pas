// =============================================
// File: tests\pascalli\cases\compile\ai058_subrange_value_out_of_range\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
program Guide;
type Digit = 0..9;
var d: Digit; n: integer;
begin
  n := 12;
// snippet-doc:begin example
d := n;   (* runtime error: subrange value 12 out of range [0, 9] *)
// snippet-doc:end example
end.
