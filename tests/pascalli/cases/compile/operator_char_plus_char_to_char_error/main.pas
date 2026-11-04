// =============================================
// File: tests\pascalli\cases\compile\operator_char_plus_char_to_char_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// Two chars joined by `+` are a two-character string, which a char cannot hold.
program OperatorCharPlusCharToCharError;
var first, second: char;
begin
  first := Chr(97);
  second := Chr(98);
  first := first + second
end.
