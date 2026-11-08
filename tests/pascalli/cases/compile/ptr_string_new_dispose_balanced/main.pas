// =============================================
// File: tests\pascalli\cases\compile\ptr_string_new_dispose_balanced\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// PASCALLI/ARC-FIX-1: `new` of a `^string` starts the pointee null and
// `dispose` releases it. Before, the first `p^ := ...` released whatever the
// heap held as the old value, and `dispose` freed the block without the
// string it held. A pointee disposed unassigned, and one that shares its
// string with a variable, are released once each.
program PtrStringNewDisposeBalanced;
var
  p, q: ^string;
  s: string;
begin
  new(p);
  p^ := 'abc';
  p^ := p^ + 'def';
  writeln(p^);
  dispose(p);

  new(q);
  dispose(q);

  s := 'keep';
  new(p);
  p^ := s;
  s := s + '!';
  writeln(p^, ' ', s);
  dispose(p)
end.
