// =============================================
// File: tests\pascalli\cases\compile\ai054_string_plus_type_error\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
program Guide;
var s: string;
begin
// snippet-doc:begin example
s := 'n = ' + 5   (* error: operator '+' is not defined for 'string' and 'integer' *)
// snippet-doc:end example
end.
