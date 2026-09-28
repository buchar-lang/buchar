// =============================================
// File: tests\pascalli\cases\compile\source_name_runtime_collision\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// BUCHAR/1-42: the collision was core's, so PASCALLI had it too, and PASCALLI's
// case-insensitive identifiers make its surface wider than BUCHAR's - every
// spelling of a name folds to one canonical form, so `Strlen`, `STRLEN` and
// `strlen` all used to reach the symbol table as the C runtime's `strlen`.
//
// Two layers were reachable here. A level `var` became an LLVM global under its
// canonical name, so `var printf: integer` merged with the CRT declaration that
// `writeln` needs and the program segfaulted. And a routine reached BIR under
// that name, so `function Strlen` beside a fixed string - whose runtime asks
// core for a bare-named `strlen` stub - became ONE `bir::Function` with the
// user's body, and the program died with `runtime error 8` before printing
// anything.
//
// `IsDigit` is the case that was already a live landmine: it canonicalizes to
// `isdigit`, which is a CRT function, and `character_scalar_leaves` has carried
// that name since long before this phase.
program SourceNameRuntimeCollision;
var
  printf: integer;
  value: string[12];

function Strlen(n: integer): integer;
begin
  Strlen := n + 1
end;

function IsDigit(n: integer): boolean;
begin
  IsDigit := n > 0
end;

begin
  printf := 5;
  writeln(printf);
  value := 'hi';
  writeln(value);
  writeln(Strlen(41));
  writeln(IsDigit(1))
end.
