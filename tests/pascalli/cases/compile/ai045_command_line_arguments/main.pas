// =============================================
// File: tests\pascalli\cases\compile\ai045_command_line_arguments\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
program Guide;
var s: string;
begin
// snippet-doc:begin example
s := ParamStr(1.5)   (* error: ParamStr requires an integer argument *)
// snippet-doc:end example
end.
