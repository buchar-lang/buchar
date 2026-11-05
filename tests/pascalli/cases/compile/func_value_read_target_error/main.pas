// =============================================
// File: tests\pascalli\cases\compile\func_value_read_target_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/SEM-FIX-2: a function variable named as a value is its call, typed
// as its string result, so Read has no variable to store into.
program FuncValueReadTargetError;
var
  g: function: string;

function Greeting: string;
begin
  Greeting := 'hi'
end;

begin
  g := Greeting;
  Read(g)
end.
