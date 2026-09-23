// =============================================
// File: tests\pascalli\cases\compile\record_field_type_mismatch_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program RecordFieldTypeMismatchError;
type Entry = record
  count: integer;
end;
var item: Entry;
begin
  item.count := 'invalid'
end.
