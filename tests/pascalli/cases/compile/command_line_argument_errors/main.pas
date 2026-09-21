// =============================================
// File: tests\pascalli\cases\compile\command_line_argument_errors\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

program CommandLineArgumentErrors;
(* BUCLE/CMDLN-ARGS-1: ParamStr takes exactly one integer, refused otherwise
   before lowering. *)
var
  s: string;
begin
  s := ParamStr(1.5);
  s := ParamStr('x');
  s := ParamStr(1, 2)
end.
