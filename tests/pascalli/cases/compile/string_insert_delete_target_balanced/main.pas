// =============================================
// File: tests\pascalli\cases\compile\string_insert_delete_target_balanced\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/SEM-FIX-11: every variable target of Insert and Delete is still
// accepted and the store reaches it: a variable, an element and a field of
// one, a `var` parameter and its field and element, a value parameter's own
// copy, and what a `const` parameter's pointer points at.
program StringInsertDeleteTargetBalanced;
type
  PStr = ^string;
  TArr = array[1..2] of string;
  THolder = record
    s: string;
    a: TArr;
    p: PStr;
  end;
  PHolder = ^THolder;
var
  s: string;
  h: THolder;
  q: PHolder;
  arr: TArr;

procedure ByVar(var t: string; var k: THolder);
begin
  Insert('V', t, 1);
  Delete(k.s, 1, 1);
  Insert('W', k.a[1], 1)
end;

procedure ByValue(t: string);
begin
  Insert('X', t, 1);
  WriteLn(t)
end;

procedure ByConstPointer(const q: PHolder; const k: THolder);
begin
  Insert('P', q^.s, 1);
  Delete(q^.a[2], 1, 1);
  Insert('Q', k.p^, 1)
end;

begin
  s := 'abc';
  h.s := 'record';
  h.a[1] := 'one';
  h.a[2] := 'two';
  new(h.p);
  h.p^ := 'ptr';
  arr[1] := 'x';
  arr[2] := 'yz';
  Insert('1', s, 1);
  Delete(arr[2], 1, 1);
  ByVar(s, h);
  ByValue(s);
  new(q);
  q^.s := 'qs';
  q^.a[2] := 'qa';
  ByConstPointer(q, h);
  WriteLn(s);
  WriteLn(h.s);
  WriteLn(h.a[1]);
  WriteLn(arr[2]);
  WriteLn(q^.s);
  WriteLn(q^.a[2]);
  WriteLn(h.p^);
  dispose(q);
  dispose(h.p)
end.
