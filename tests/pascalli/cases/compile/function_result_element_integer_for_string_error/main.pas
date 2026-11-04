// =============================================
// File: tests\pascalli\cases\compile\function_result_element_integer_for_string_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// BUCLE/ARC-FIX-2: an element of a function's result, written inside its own
// body, has the element type, so an integer is not a string.
program FunctionResultElementIntegerForStringError;
type
  TPair = array[1..2] of string;
var
  p: TPair;
function InvalidElement: TPair;
begin
  InvalidElement[1] := 42
end;
begin
  p := InvalidElement
end.
