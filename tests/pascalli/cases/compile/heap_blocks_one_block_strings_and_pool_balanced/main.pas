// =============================================
// File: tests\pascalli\cases\compile\heap_blocks_one_block_strings_and_pool_balanced\main.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// BUCLE/ARC-UPGRADE-1 (DG-ARC-UPGRADE-1-A, -B): a heap string is one block, and
// a program's small blocks come from BUCLE's own size-class allocator. `new`
// and `dispose` are lowered in the program's own module, and every string
// operation runs in its runtime module, so both must reach the same allocator.
// Insert grows a string past the capacity its block was rounded up to, which
// moves its bytes out of the block; the copy taken before keeps its text.
program HeapBlocksOneBlockStringsAndPoolBalanced;
type
  TNode = record
    name: string;
    value: integer;
  end;
  PNode = ^TNode;
var
  s, saved, part, digits, held: string;
  p, q: PNode;
  i, round, total: integer;
begin
  s := 'abc';
  saved := s;
  for i := 1 to 40 do
    Insert('xy', s, 2);
  writeln(saved, ' ', Length(s), ' ', Copy(s, 1, 6));
  Delete(s, 2, 70);
  writeln(Length(s), ' ', s);

  digits := '0123456789';
  part := '';
  for i := 1 to 300 do
    part := Concat(part, Copy(digits, i mod 10 + 1, 1));
  writeln(Length(part), ' ', Copy(part, 1, 10), ' ', Copy(part, 296, 5));

  total := 0;
  for round := 1 to 3 do
  begin
    for i := 1 to 2000 do
    begin
      new(p);
      p^.name := Concat('node-', Copy(part, 1, i mod 40));
      p^.value := i;
      new(q);
      q^.name := p^.name;
      held := q^.name;
      q^.value := Length(held);
      total := total + p^.value + q^.value;
      dispose(p);
      dispose(q);
    end;
  end;
  writeln(total);
end.
