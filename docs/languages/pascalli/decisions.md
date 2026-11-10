<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI Decisions

PASCALLI's home in the [decision record](../../decisions/readme.md): every
resolved gate whose answer lives in PASCALLI's own tree. The routing that puts a
record here is in the
[Decision Record Contract](../../references/development/decision_record_contract.md).

This document owns the reasons behind settled PASCALLI design decisions. The
implemented surface is described by the language and semantic references;
open work belongs in `docs/todo.md`, and completed work belongs in phase logs.

## Function-result validation

Pascal spells a function return as an assignment to the function's own name.
That syntax is language policy rather than a generic assignment form, so its
return-type check remains in PASCALLI semantics. Validation runs after routine
signatures and expression types exist, reads the function's declared result
type directly, and reports incompatibility before lowering. Reordering the
generic resolver around one language's result syntax was rejected because it
would widen a local semantic contract into shared traversal behavior.

## Default heap strings

A zero-initialized PASCALLI heap-string slot denotes the empty string. Runtime
operations therefore accept a null payload wherever they accept a readable or
copyable string and preserve value behavior without allocating merely to
represent emptiness. Eagerly allocating empty values for every scalar, record,
array, and unit-global leaf was rejected because it would require recursive
initialization and teardown machinery while giving the source language no
observable benefit.

## Writing a shared heap string

Assignment shares a heap string's payload by retaining it, so `Insert` and
`Delete` first make the target's payload its own: a payload another variable
still holds is copied, and the copy is written and stored back into the target,
which may be a `var` parameter's referent. The other variable keeps its value,
as an AnsiString's does. The rule is BUCLE's `bucle_string_arc_unique`, shared
with BUCHAR, which records the decision as DG-1-57-A in its design document.
Keeping the write visible through every alias was rejected: it made assignment
mean something other than a value copy whenever a mutator followed it.

## Shift counts and `shr`

`shr` stays logical: it shifts in zeros, so `-8 shr 1` is
9223372036854775804, as Pascal's `shr` is. PASCALLI says so with
`logicalShiftRight` in its lowering contract; core otherwise shifts a signed
value arithmetically, as BUCHAR does. The count rule is BUCLE's and the same in
every language: a count of 64 or more gives 0, and a negative count is a
compile error when it is a literal or a `const` and a runtime error otherwise.
Before it, a count outside 0..63 reached LLVM as poison and printed whatever the
processor left. The decision is DG-1-60-F in `docs/decisions/lowering.md`.

## String `+`

`+` concatenates any two of `string`, `string[N]` and `char` into a `string`,
as Pascal's does, so `'a' + 'b'` and `c + d` are strings and `c := c + d` is a
type mismatch. A number is never converted: `'n = ' + 5` is refused. The rule
sits in PASCALLI's operator hook beside string `=` and `<>`, not in a typing
row, because a row matches a type by name and every capacity names its own
`string[N]`. Keeping `char + char` as ordinal arithmetic was rejected: it made
the same spelling a number beside two chars and a string beside one.

## Indexing a string - DG-STR-PLUS-B

`s[i]` is the `char` at position `i` of a `string` or `string[N]`, counted from
1, and it can be read and assigned. A position outside `1..Length(s)` is a
runtime error that names the index as written, as a runtime zero divisor is;
`s[0]` is outside it, because storage keeps a 32-bit length rather than
Pascal's length byte, and writing past the end of a `string[N]` does not
lengthen it. A write follows *Writing a shared heap string*: a payload another
variable holds is copied first. Turbo Pascal's `s[0]` length alias was rejected
as surface that fits only `string[N]`; read-only indexing, as BUCHAR has, was
rejected because Pascal programs build strings by writing positions.

## Checking a subscript - DG-STR-PLUS-C

Every subscript is checked before lowering: the index is an integer, a
subrange or another integer kind, and the base is an array or a string. A
violation is a located error - `an index must be an integer, not 'real'`, `a
value of type 'integer' cannot be indexed` - where before nothing was checked,
so `n[1]` of an integer compiled to a silent 0. Checking strings alone was
rejected as a half-applied rule. An array index is also checked against the
declared bounds; see *Array bounds*.

## Array bounds - DG-ARRAY-BOUNDS-B

Every array index is checked against the declared bounds of its own axis, so
`m[1][5]` of an `array[1..3] of array[1..4]` is out of range even though it
lands inside the buffer. An index semantics knows - a literal, a named
constant, a constant expression - is a located compile error outside them;
any other index is a runtime error that names the index and the half-open
range, `array index 7 out of range [1, 4)`, the wording BUCHAR's arrays
already used. An index whose subrange type lies inside the bounds needs no
check. Leaving a constant index to the runtime trap, as BUCHAR does, was
rejected: Pascal refuses it, and SG1 puts a provable error before lowering.

A bound is an integer literal, optionally negative: `array[-2..2]` and `-5..5`
are declared as Pascal writes them. A real bound is refused where it used to be
truncated, and so is an empty range such as `5..1`. A subscript may follow a
dereference, `p^[i]`, read or assigned, and a field or another subscript; see
*Selector chains*.

## Subrange values - DG-ARRAY-BOUNDS-D

A value stored into a subrange must lie in its range: by assignment, into an
element or field, as a value argument, as a function result, through `Read`,
and as a `for` control variable. A constant outside it is a located compile
error; any other value is a runtime error, `subrange value 12 out of range
[0, 9]`. A source whose own subrange lies inside the target's is not checked.
A subrange and an integer now pass to each other as value arguments, as they
already assigned; before, `Show(5)` could not call `Show(x: TDigit)`.

A `for` loop evaluates its initial and final values once, in that order,
before the control variable is assigned, as Pascal states it: a body that
changes what the bound reads does not change the count, and a bound that names
the control variable reads its value from before the loop. A subrange control
variable is checked at loop entry: when the loop runs at all, both values must
lie in its range, so the program stops before the first iteration, and an
empty loop is not checked (`PASCALLI/FOR-BOUND`).

## Parameterless function values - DG-SEM-FIX-2-A, -B, DG-SEM-FIX-7-A

A parameterless function named where a value is expected is a call of it,
whether it is a function or a variable or parameter of a parameterless function
type: `Concat(g, '?')`, `Show(h)` and `Pair[2]` read the result. Where a
function value is expected - assigned to a function variable, passed to a
function parameter - the name is the function itself. A subscript of a
function's name inside its own body still names an element of its result;
outside it, the function is called and its result indexed (DG-SEM-FIX-2-A).
Refusing `Pair[2]` was rejected: it would contradict the rule for every other
value position, leaving `p := Pair; s := p[2]` as the only spelling.

The rule is Pascal's, not a shared one: BUCHAR writes a call as `g()`, and its
bare `g` is the function value. So the shared semantic operations that type a
name and a subscript base apply it only when a language opts in through an
argument in its semantic JSON (DG-SEM-FIX-2-B). Changing them for every
language was rejected because it retypes BUCHAR's function values; a PASCALLI
hook was rejected because the subscript base is typed by a shared operation
that a hook could not reach without an unconditional core change; and checking
each consumer of a value separately was rejected because it never closes the
set of value positions, which is how the defect arose.

Where a routine is expected, the name is the routine itself only when its own
type is the one expected. A parameterless function, or a variable or parameter
of a parameterless function type, whose call returns the expected routine is
called: with `function PickVar: TFunc`, `other := PickVar` stores what PickVar
returns, and so does passing it to a `TFunc` parameter or assigning it to a
`TFunc` result (DG-SEM-FIX-7-A). This is the Delphi and Turbo Pascal reading.
It cannot be ambiguous, because a function whose type were its own result
would need a recursive type, which cannot be declared. Any other routine is
refused, and the message spells both signatures, since every routine type is
named `function` or `procedure`. Refusing the call with a clearer message was
rejected: `PickVar()` does not parse, so no spelling of the call would have
remained. Accepting that empty argument list as well was rejected as a grammar
change beyond the defect.

## Selector chains - DG-FIELD-INDEX-A, -B

A field and a subscript chain in either order, `r.name[1]`, `a[1].x`,
`p^[i].x`, read or assigned; in an assignment target only the outermost link is
the place assigned. A function's name as a field base follows DG-SEM-FIX-2-A:
inside its own body `F.x` names a field of its result, outside it F is called,
and neither a field nor an element of that call's result is an assignment
target, however the chain mixes them.

An array or a set held inside a record, an array or a pointee occupies its full
size (DG-FIELD-INDEX-A). Each used to take one 8-byte slot, which nothing
reached while an array field could not be subscripted. Both kinds were fixed
together because one rule decides them: a set element, a set field and a set
pointee publish their words' address as their value, as a set variable does.
Fixing arrays alone was rejected as a half-applied rule.

An aggregate read out of an element, a field or a pointee is borrowed, so its
strings are copied in rather than moved (DG-FIELD-INDEX-B). The shared
classifier knew only BUCHAR's member and subscript nodes. The access operations
that publish such an address now record it in the lowering context, which
names no language. Naming PASCALLI's nodes in core was rejected (LA1), and
passing them from the lowering JSON was rejected as plumbing every caller of
the classifier for a fact the access operation already knows.

## Reading input

`Read` and `ReadLn` store into any variable reference - a variable or
parameter, an element, a field, a string byte or `p^` - of an integer kind, a
subrange, `real`, `char` or a string, and anything else is a located error
rather than an argument skipped without consuming input. A `char` takes the
next character exactly, so the first one after a number on the same line is
the line end, as in Pascal. `ReadLn` then discards the rest of its line, which a
bare `ReadLn` does alone, unless its last target was a string: a string reads to
the end of its line and consumes the newline, so discarding again would lose
the next line. `Read(s)` consuming that newline differs from Pascal, where the
next `Read(s)` would find an empty line. It was left as it was: aligning it
changes what any program reading a string with `Read` sees.

## Writing output - DG-LOWER-FIX-4-A

`Write` and `WriteLn` take a value of a kind there is a writer for: an integer
kind or subrange, `real`, `boolean`, `char`, an enumeration and both string
kinds. Any other argument is a located error, as an unreadable `Read` argument
is. Lowering skipped an argument with no writer without a word, so a
procedure, a routine variable, a record, an array, a set, a pointer and `nil`
printed nothing. Refusing only a routine, the case first reported, was
rejected: every other kind with no writer failed the same way for the same
reason, and a half-applied rule would leave them silent.

## Function values in fields and elements - DG-LOWER-FIX-4-B

Only a name is a call of its function value. A field or an element of a
function type named where no function value is expected stays the function,
so `i := holder.g` is a type mismatch and `WriteLn(table[1])` has no writer.
To call one, copy it into a routine variable: `g := holder.g; i := g`.
Semantics typed it as its call's result but lowering never called it, so the
assignment stored the function's address and `WriteLn` failed IR verification.
Calling it implicitly, as a parameterless function variable is called, was
rejected: the grammar cannot call a field or an element with arguments either,
so implicit calls would serve only parameterless ones and need an indirect call
through a selector in both lowering modes.

## A one-character literal - DG-CHAR-LITERAL-A

A one-character quoted literal is the `char` it spells wherever a `char` or an
ordinal is expected, and a `string` everywhere else. The positions are an
assignment to a char - a variable, `s[i]`, an element, a field, a char
function's result - a char value or `const` parameter, a comparison with a
char, `in`, the argument of `Ord`, `Succ` and `Pred`, a case label, a `for`
bound and a set element. The literal is retyped, not converted, as BUCHAR's is
(DG-1-38-A): lowering already reads a string literal typed `char` as its byte,
so the rule is PASCALLI semantics alone. A longer or empty literal keeps its
string type, so the position that expected a char reports the mismatch.

Pascal's own rule, that every one-character literal is a `char` (ISO 7185
6.1.7) and Turbo Pascal and FPC's implicit `char`-to-`string` conversion, was
rejected. It needs that conversion at every string position: assignment,
arguments, `=`, the string built-ins, `string[N]`, constants, fields and
elements. There are more of those than char positions, and one that is
forgotten fails as wrong output or an IR failure, where a forgotten char
position fails as a located refusal. So `s := c` is still refused, and a named
constant `Q = 'q'` is still a string.

## Arithmetic on chars and enumerations - DG-CHAR-LITERAL-B

`+`, `-`, `*`, `div` and `mod` refuse a `char` or an enumeration operand, as
Pascal does; `Ord`, `Chr`, `Succ` and `Pred` are the conversions. `char +
char` and `char + string` still concatenate (*String `+`*). The shared
`ordinal` typing rows admit both kinds because byte, word and subrange
arithmetic need the same rows, so the refusal is made in PASCALLI's operator
hook rather than by removing a row. Keeping char arithmetic as an extension was
rejected, and so was refusing it for `char` alone: an enumeration reached
integer arithmetic through the same rows, and leaving it would have half-applied
the rule.

## Narrow integers and subranges as numbers - DG-SEM-FIX-6-A

A `byte`, `shortint`, `word`, `longword` and an integer subrange are numbers
wherever an `integer` is. They combine with a `real` under `+`, `-`, `*` and the
comparisons, give a `real` under `/`, and take a sign, `not` and the bitwise
operators. A sign, `not` and every bitwise operator give an `integer`, as the
arithmetic rows already did, so `-b` of a `byte` is negative. Before, each of
these was refused as an operator not defined for the type, because the shared
`numeric`, `scalar` and `integer` categories match only the `integer` and
`real` kinds and the ordinal rows covered only `+`, `-`, `*`, `div`, `mod` and
the comparisons between ordinals. The rule extends DG-CHAR-LITERAL-B: the
missing operators gain `ordinal` rows, and PASCALLI's operator hooks refuse a
`char` or an enumeration under them and beside a `real`. A new core category
for the integer kinds was rejected: it would put a second mechanism beside the
ordinal rows, or reopen DG-CHAR-LITERAL-B to replace them. Widening `numeric`
and `scalar` was rejected because BUCHAR shares them and its unsigned types
take the same kind as `longword`.

## Ordinal positions - DG-CHAR-LITERAL-C

A case selector and a `for` control variable are ordinals, and every case
label, every `for` bound and every element of one set constructor has their
type; `in` takes an element of the set's base, a set assigns to a set of a
compatible base, and `+`, `-` and `*` combine sets of one base. Every integer
kind and subrange are one family; a `char`, a `boolean` and an enumeration
match only themselves. `Ord`, `Succ` and `Pred` take an ordinal and `Chr` an
integer. Nothing was checked before: `case c of 1:` never matched,
`set of char := [1, 2]` compiled, and a string label, bound or element reached
lowering as its address, which printed a pointer or failed IR verification.
Fixing the char literal alone in those positions was rejected, because the
integer label under a char selector is the same defect.

## The operand of `@` - DG-LOWER-FIX-3-A

`@` takes the address of a variable, and of nothing else: a function, a
procedure, a constant, an enumeration value or a type name under `@` is refused
where it is written. A routine is a value by its bare name where a function
value is expected (*Parameterless function values*), so `g := Half` is the one
spelling of a routine value. Before, semantics typed `@Name` as a pointer to the
symbol's declared type whatever the symbol was; an assignment refused it with a
misleading `cannot assign 'pointer' to 'function'`, and a comparison or a
pointer argument let it reach lowering, which can take only a variable's
address and failed BIR or LLVM verification. Making `@F` the routine value, as
Free Pascal's `objfpc` mode does, was rejected: it adds a second spelling of
`g := F` and needs routine-value comparison PASCALLI has never had, and it can
still be added later without breaking a program the refusal accepts. Making
`@F` an untyped pointer, as Turbo Pascal and Delphi do, was rejected because it
needs an untyped `pointer` type the language does not have.

## A string's character as a `var` argument - DG-LOWER-FIX-7-A

A string's character is a variable when its string is one, so `SetC(s[1])`,
`SetC(r.s[1])`, `SetC(sa[2][3])` and `SetC(ps^[4])` pass it to a `var` or `out`
parameter; a character of a call's result, of a `const` parameter or of a
function's own name is refused, as the string alone is. A `char` is a 64-bit
value and the character one byte, so there is no storage of the parameter's
width to point at. The character is copied into a temporary, the temporary's
address is passed, and the character is stored back once the call returns, as
`s[i] := c` stores it: a shared payload is copied first, a fixed string is
written where it lives, and the index is the one evaluated before the call.

The cost is that the callee does not alias the string. Reaching the same string
by another path during the call, as `P(s[1], s)` can, sees the old character
until the call returns, and a string shortened that way fails the stored-back
index's range check. Passing the byte's own address, as Free Pascal does, was
rejected: a `var char` parameter would have to be a byte pointer, or take a
second convention, at every routine and every caller, for a case only this
argument reaches. Keeping the refusal with a clearer message was rejected
because Pascal accepts the argument and the copy-in/copy-out reuses a store
`s[i] := c` and `Read(s[i])` already rely on.

## Appending to a string

### Which PASCALLI spelling appends - DG-STR-APPEND-1-B

**Governs:** `languages/pascalli/lowering/` · **Status:** in force

PASCALLI has no string `+`. Its operator typing is scalar-only, and two strings
concatenate only as `Concat(a, b)`, so its quadratic loop is
`s := Concat(s, t)`.

**Resolved (BUCLE/STR-APPEND-1): `s := Concat(s, t)` appends, with the target
the first of `Concat`'s two arguments.** The recogniser identifies the call by
the `Concat` builtin that semantics bound it to, so it reads no call-node
spelling and no callee name; a language names only the argument field. Every
other `Concat` keeps its concatenation, including `Concat(Concat(s, a), s)`, for
DG-6-9-B's reason. PASCALLI keeps its opt-in for `+` as well, ready for
`PASCALLI/STR-PLUS`. The options were:

- **(A) The `Concat` shape, chosen.** It reaches the loop PASCALLI programs
  write, with no change to the language.
- **(B) Give PASCALLI string `+`.** It is Pascal's spelling, but it is a language
  feature, not an append. It runs separately as `PASCALLI/STR-PLUS`.
- **(C) Promote only.** Core would have gained a facility with one caller.

The append writes in place only at a reference count of 1, so every borrow it
can write through must retain (DG-1-58-A). A PASCALLI `const` string parameter
borrowed without retaining, so a callee that appended to the global it was
passed changed the parameter's value as well. It now retains on entry and
releases at scope exit, as a value parameter does.

## The legacy test tree

### DG-UPDATE-6-A — the legacy PASCALLI test tree

**Governs:** `tests/pascalli/` · **Status:** in force

Resolved: **delete the tree.** `tests/pascalli/legacy/` duplicated lexer and
parser coverage now owned by the unified harness, but retained obsolete source
formats, Windows scripts, and captured logs. Keeping it frozen would continue
to make repository-wide command surveys rediscover non-runnable instructions;
maintaining it would create a second validation contract without adding
coverage. Removal makes the active harness the sole PASCALLI test authority.
