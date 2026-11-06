// =============================================
// File: tests\pascalli\cases\compile\func_value_param_assign_balanced\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// BUCLE/LOWER-4: a function assigned to a parameter of a function or
// procedure type stores the routine's address. A `var` parameter writes the
// caller's variable, which is then called back; a value parameter changes only
// its own copy. Before, `f := Other` called Other and stored its string result
// where the address belongs, and the next call through it crashed.
program FuncValueParamAssignBalanced;
type
  TStrFn = function: string;
  TProc = procedure;
var
  g: TStrFn;
  p: TProc;

function Greeting: string; begin Greeting := 'hi' end;
function Other: string; begin Other := 'yo' end;
procedure Ping; begin writeln('ping') end;
procedure Pong; begin writeln('pong') end;

procedure Swap(var f: TStrFn); begin f := Other end;
procedure SwapProc(var q: TProc); begin q := Pong end;

procedure Local(f: TStrFn);
begin
  writeln(f);
  f := Other;
  writeln(f);
end;

begin
  g := Greeting;
  writeln(g);
  Swap(g);
  writeln(g);
  g := Greeting;
  Local(g);
  writeln(g);
  p := Ping;
  p;
  SwapProc(p);
  p;
end.
