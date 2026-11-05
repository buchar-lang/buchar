// =============================================
// File: tests\pascalli\cases\compile\ai034_address_dereference_index_and_member_access\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
program Guide;
type GuideRecord = record field: integer; end;
     GuideRow = array[1..2] of integer;
var p: ^integer; x: integer; a: GuideRow; q: ^GuideRow; recordValue: GuideRecord;
begin
// snippet-doc:begin example
p := @x;
p^ := 7;
a[1] := p^;
recordValue.field := a[1];
q := @a;
q^[2] := q^[1]
// snippet-doc:end example
end.
