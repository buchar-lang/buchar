// =============================================
// File: tests\pascalli\cases\compile\ai013_procedure_value\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
program Guide;
procedure Say; begin end;
// snippet-doc:begin declarations
procedure Run(p: procedure);
begin
  p()
end;
var callback: procedure;
// snippet-doc:end declarations
begin
// snippet-doc:begin statements
callback := Say;
Run(callback)
// snippet-doc:end statements
end.
