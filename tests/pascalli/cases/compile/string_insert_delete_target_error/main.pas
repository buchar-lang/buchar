// =============================================
// File: tests\pascalli\cases\compile\string_insert_delete_target_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/SEM-FIX-11: Insert stores into its second argument and Delete into
// its first, so each target must be a variable, as Read's argument must. A
// `const` parameter is refused, bare or through a field or an element, at its
// name, as an assignment to it is. A literal, a constant, a function's result
// and an expression are refused at the argument. Each target is reported once.
program StringInsertDeleteTargetError;
type
  TArr = array[1..2] of string;
  THolder = record
    s: string;
    a: TArr;
  end;
const
  c = 'const';
var
  s: string;

function F: string;
begin
  F := 'fun'
end;

procedure Params(const t: string; const k: THolder; const a: TArr);
begin
  Insert('a', t, 1);
  Delete(t, 1, 1);
  Insert('a', k.s, 1);
  Delete(k.a[1], 1, 1);
  Insert('a', a[2], 1)
end;

begin
  s := 'abc';
  Insert('a', 'lit', 1);
  Delete('lit', 1, 1);
  Insert('a', c, 1);
  Delete(c, 1, 1);
  Insert('a', F, 1);
  Delete(s + s, 1, 1)
end.
