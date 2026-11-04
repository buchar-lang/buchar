// =============================================
// File: tests\pascalli\cases\compile\ai039_string_mutation\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
program Guide;
var s: string;
begin
// snippet-doc:begin example
Insert('x', s, 2);
Delete(s, 2, 1);
s[1] := Chr(72)
// snippet-doc:end example
end.
