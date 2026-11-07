// =============================================
// File: tests\pascalli\cases\compile$1\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/SEM-FIX-3: a name declared twice in one scope is reported at the
// second declaration. Pascal names are case-insensitive, so `r` and `R` are one
// name. Before, the second declaration reused the first one's symbol: `r` was
// the type, `k` the constant and `run` the procedure. A heading followed by
// its definition declares a routine once; two definitions do not. A
// predeclared name shares the program's scope, so `ProcOk` is taken as well.
program DuplicateIdentifierError;
type
  R = record x: integer; end;
  Color = (Red, Green);
const
  K = 3;
var
  amount: integer;
  r: R;
  k: integer;
  green: integer;
  ProcOk: integer;

procedure Run; begin writeln('run') end;
procedure Twice; forward;
procedure Twice; begin writeln('twice') end;
procedure Twice; begin writeln('again') end;
procedure Scale(factor: integer);
var Factor: integer;
begin
  writeln(factor)
end;

var run: integer;
type amount = integer;

begin
  Run
end.
