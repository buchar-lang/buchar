// =============================================
// File: tests\pascalli\cases\compile\ai025_pointer_nil_allocation_and_dereference\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
program Guide;
// snippet-doc:begin declarations
var p: ^integer;
// snippet-doc:end declarations
begin
// snippet-doc:begin statements
new(p);
p^ := 42;
writeln(p^);
dispose(p);
p := nil
// snippet-doc:end statements
end.
