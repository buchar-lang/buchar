<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI AI Guide

Self-contained syntax guide for the implemented PASCALLI language. The snippets
are distilled from semantic, lowering, LLVM, and executable harness cases.

## Principles and rules

- Keywords and identifiers are case-insensitive.
- A program is `program Name;` followed by declarations and `begin ... end.`.
- The final `.` is required for programs and units.
- `;` separates declarations and statements; omit it immediately before
  `else`, and it may be omitted before a closing `end`.
- Blocks use `begin ... end`; whitespace and newlines are not significant.
- Assignment is `:=`; equality is `=`; inequality is `<>`.
- Literals are quoted, `'text'` or `"text"`; `'q'` is a `char` where a char
  or ordinal is expected. Chars take no arithmetic: use `Ord`, `Chr`.
- Array, subrange, and string operations use Pascal-style one-based positions
  where shown; declared array bounds are preserved, and every index is checked
  against them.

## Control flow

### If-then
```pascal
if x > 3 then writeln(x)
```

### If-then-else
```pascal
if x > 3 then writeln(x) else writeln(0)
```

### While loop
```pascal
while n > 0 do
begin
  writeln(n);
  n := n - 1
end
```

### Repeat-until
```pascal
repeat
  n := n + 1
until n > 3
```

### For-to and for-down-to
```pascal
for i := 1 to 4 do writeln(i);
for i := 4 down to 1 do writeln(i)
```

### Break and continue
```pascal
while i < 10 do
begin
  i := i + 1;
  if i = 3 then continue;
  if i = 6 then break;
  writeln(i)
end
```

### Case
```pascal
case x of
  1: writeln(1);
  2: writeln(2);
otherwise
  writeln(0)
end
```

### Goto and label entry
```pascal
goto skip;
writeln(0);
skip: writeln(42)
```

## Procedures

### Procedure
```pascal
procedure SayHello;
begin
  writeln('hello')
end;
```

No-argument procedures accept both `SayHello` and `SayHello()`.

### Function and result assignment
```pascal
function Add(a: integer; b: integer): integer;
begin
  Add := a + b
end;
```

No-argument functions may be called as a bare identifier.

### Parameter modes
```pascal
procedure Update(value: integer; const limit: integer;
                 var target: integer; out result: integer);
begin
  target := value;
  result := limit
end;
```

### Forward declaration
```pascal
function Foo: integer; forward;
function Foo: integer;
begin
  Foo := 42
end;
```

### Procedure value
```pascal
procedure Run(p: procedure);
begin
  p()
end;
var callback: procedure;
callback := Say;
Run(callback)
```

### Function value
```pascal
function GetAnswer: integer;
begin
  GetAnswer := 42
end;
var f: function: integer;
f := GetAnswer;
writeln(f)
```

### External declaration — syntax surface
```pascal
procedure HostProcedure; external;
function HostValue: integer; external;
```

## Data types

### Scalars
```pascal
var
  i: integer; r: real; b: boolean; c: char; s: string;
  u8: byte; i8: shortint; u16: word; u32: longword; card: cardinal;
```

### Fixed-capacity strings

`string[N]` stores at most `N` characters. It supports assignment and
conversion with `string`, parameters and function results, record and array
fields, comparison, `+`, `s[i]`, `length`, `concat`, `copy`, `pos`,
`insert`, `delete`, and text I/O.

```pascal
program FixedText;
var
  short: string[5];
  text: string;
begin
  short := 'hello';
  text := short;
  delete(short, 2, 2);
  insert('i', short, 2);
  writeln(text);
  writeln(short)
end.
(* Output:
hello
hilo
*)
```

### Constants and aliases
```pascal
const Base = 41; Answer = Base + 1; Greeting = 'hello';
type Count = integer;
var n: Count;
begin
  n := Answer;
  writeln(n)
end.
(* Output:
42
*)
```

Constant expressions accept earlier constants, unary `+` and `-`, and numeric
`+`, `-`, and `*` operations.

### Label declaration
```pascal
label retry, finished;
```

### Enumeration
```pascal
type Direction = (North, East, South, West);
var d: Direction;
d := South
```

### Subrange
```pascal
type Digit = 0..9;
     Temperature = -5..5;
var d: Digit; t: Temperature;
d := 5;
t := -3
```

A value stored into a subrange outside its range is an error: at compile time
for a constant, otherwise at runtime.

```pascal
d := n;   (* runtime error: subrange value 12 out of range [0, 9] *)
```

### Arrays
```pascal
var
  a: array[1..3] of integer;
  matrix: array[1..2] of array[0..2] of integer;
  offsets: array[-2..2] of integer;
a[1] := 10;
matrix[2][1] := 7;
offsets[-2] := 4
```

An index outside the declared bounds is an error: at compile time for a
constant, otherwise at runtime.

```pascal
a[0] := 1   (* error: array index 0 out of range [1, 4) *)
```
```pascal
a[i] := 0;   (* runtime error: array index 4 out of range [1, 4) *)
```

### Array alias and nested array
```pascal
type
  Row = array[1..3] of integer;
  Grid = array[1..2] of Row;
var g: Grid;
g[1][2] := 9
```

### Record
```pascal
type Point = record
  x: integer;
  y: integer;
end;
var p: Point;
p.x := 42
```

### Pointer, nil, allocation, and dereference
```pascal
var p: ^integer;
new(p);
p^ := 42;
writeln(p^);
dispose(p);
p := nil
```

### Set
```pascal
var digits: set of 0..15;
digits := [1, 2, 5..8]
```

## Operators

### Arithmetic
```pascal
i := (a + b) * c - d;
r := i / 2;
i := i div 2;
i := i mod 3
```

`/` always yields a real; `div` and `mod` are the integer pair. A `div` or `mod`
divisor the compiler can prove is zero — a literal, or a `const` — is rejected;
the rest is a runtime error.

```pascal
i := 17 div 0;                  (* error: division by zero: the divisor of 'div' is zero *)
```
```pascal
i := value div divisor;         (* runtime error: 'div' divisor is zero *)
```

### Unary
```pascal
i := -i;
i := +i;
b := not b
```

### Comparison
```pascal
eq := a = b; ne := a <> b;
lt := a < b; le := a <= b; gt := a > b; ge := a >= b
```

### Boolean, bitwise, and shifts
```pascal
flag := left and right;
flag := left or right;
flag := left xor right;
bits := bits shl 2;
bits := bits shr 1;
bits := bits << 2;
bits := bits >> 1
```

`and`, `or`, and `xor` accept boolean and integer operands.

`shr` is a logical shift: it shifts in zeros, so a negative value becomes a
large positive one. Use `div` to halve a signed value. A shift count of 64 or
more gives 0.

```pascal
writeln(a shr 1);        (* 9223372036854775804: shr shifts in zeros *)
writeln(a div 2);        (* -4 *)
writeln(1 shl n);        (* 0: a count of 64 or more gives 0 *)
writeln(a shr n)         (* 0 *)
```

A negative count is rejected when it is a literal or a `const`, and is a
runtime error otherwise.

```pascal
writeln(1 shl -1)        (* error: negative shift count: the count of 'shl' is -1 *)
```
```pascal
writeln(1 shl n)         (* runtime error: 'shl' shift count is negative *)
```

### Set operations and membership
```pascal
unionSet := a + b;
intersection := a * b;
difference := a - b;
if 3 in unionSet then writeln(1)
```

### Address, dereference, index, and member access
```pascal
p := @x;
p^ := 7;
a[1] := p^;
recordValue.field := a[1];
q := @a;
q^[2] := q^[1]
```

## Keywords

`program`, `unit`, `interface`, `implementation`, `initialization`,
`finalization`, `uses`, `const`, `type`, `var`, `out`, `label`,
`begin`, `end`, `procedure`, `function`, `forward`, `external`,
`if`, `then`, `else`, `while`, `do`, `repeat`, `until`, `for`,
`down`, `to`, `case`, `of`, `otherwise`, `goto`, `break`,
`continue`, `array`, `record`, `set`, `in`, `new`, `dispose`,
`nil`, `true`, `false`, `not`, `and`, `or`, `xor`, `div`,
`mod`, `shl`, `shr`.

## Built-ins

### Output
```pascal
write('x=', x);
writeln(' value ', x, ' flag ', flag);
writeln
```

### Input
```pascal
read(x);
readln(x);
read(a[2], c);   (* any variable, element, field or p^; c is the next character, line end included *)
readln;          (* discards the rest of the line, as readln(x) does after x *)
readln(s);
s := InputLn
```

### Numeric and ordinal functions
```pascal
i := Abs(-5); r := Abs(-3.5); i := Sqr(4);
i := Trunc(3.7); i := Round(3.7); r := Sqrt(9.0);
e := Pred(e); e := Succ(e); i := Ord(e); c := Chr(65)
```

### String queries and construction
```pascal
n := Length(s);
s := Concat('Hello', ', world');
s := 'Hello' + ', world';
c := s[1];
c := Chr(33);
s := s + c + c;
s := Copy('Hello, world', 1, 5);
n := Pos('world', 'Hello, world')
```

`+` joins any two of `string`, `string[N]` and `char` into a `string`, so two
chars make a two-character string. A number is not converted.

```pascal
s := 'n = ' + 5   (* error: operator '+' is not defined for 'string' and 'integer' *)
```

`s[i]` is the `char` at position `i`, counted from 1, of a `string` or
`string[N]`; it can be read and assigned. A position outside `1..Length(s)` is
a runtime error.

```pascal
c := s[Length(s) + 1];   (* runtime error: string index 4 out of range for a string of length 3 *)
```

### String mutation
```pascal
Insert('x', s, 2);
Delete(s, 2, 1);
s[1] := Chr(72)
```

### Clocks
```pascal
t := Now;
c := Ticks;
m := MSecNow
```

`Now`, `Ticks` and `MSecNow` take no argument list, so they are written as bare
names in the way `InputLn` is.

`Now` is a `real`: seconds on a clock that never runs backwards. Its zero point
is not specified, so a difference is meaningful and the value on its own is not.

```pascal
t0 := Now;
for i := 1 to 100000 do
  total := total + i;
writeln(Now - t0 >= 0.0)   (* true *)
```

`Ticks` is the processor's cycle counter. It advances across work, but it is not
time: on a machine whose clock rate varies, a cycle is not a fixed duration.

`MSecNow` is the calendar, in milliseconds since 1970-01-01 UTC. It is the only
one of the three that can jump, because setting the machine's clock moves it in
either direction — so it answers what time it is, never how long something took.

```pascal
writeln(MSecNow > 1700000000000)   (* true *)
```

Two reads of `Now` around a computation whose result nobody uses may measure
nothing, because the computation itself can be removed. Write the result out, or
store it somewhere that is read, and the work stays.

### Running another program
```pascal
code := ExecuteProcess('C:\Windows\System32\cmd.exe', '/c', 'echo hello');
writeln(code);                        (* 0 - the child's own exit code *)

r := CaptureProcess('C:\Windows\System32\cmd.exe', '/c', 'echo hello');
writeln(r.status = ProcOk);           (* true *)
writeln(r.code);                      (* 0 *)
write(r.output);                      (* hello *)
writeln(length(r.error))              (* 0 *)
```

`ExecuteProcess(path, arg...)` starts the executable at `path`, lets it share
this program's console, waits for it, and returns its exit code.
`CaptureProcess(path, arg...)` captures both output directions instead and
returns a `TProcessResult` with `status`, `code`, `output` and `error`.

Nothing searches for the program: `path` names the file, so the system path is
not consulted. A program that wants a shell names one and passes the line as an
argument. The arguments are written at the call, one per operand, and reach the
child exactly as written — a space, a quote or a trailing backslash inside one
neither splits it nor swallows the next.

```pascal
writeln(ExecuteProcess('no_such_program.exe'));   (* -1 *)

r := CaptureProcess('no_such_program.exe');
writeln(r.status = ProcNotFound);                 (* true *)
writeln(r.code);                                  (* -1 *)
writeln(length(r.output))                         (* 0 *)
```

`ExecuteProcess` returns `-1` for a child that could not be STARTED, which is
also a code a real program can return — so a caller that must tell the two apart
uses `CaptureProcess` and reads `status`. `TProcStatus` has eight values:
`ProcOk`, `ProcInvalid`, `ProcNotFound`, `ProcNotExecutable`, `ProcDenied`,
`ProcUnavailable`, `ProcCapture` and `ProcPlatform`. `ProcCapture` is the only
failure that still carries a real exit code: the child ran and finished, and
only its text was lost. On any failure `output` and `error` are empty strings
rather than absent.

Nothing streams: the result is complete when the call returns, so a child's whole
output is held in memory. There is no background child and no way to stop one.

### Command-line arguments
```pascal
(* started as:  program.exe alpha "two words" *)
writeln(ParamCount);            (* 2 *)
writeln(ParamStr(1));           (* alpha *)
writeln(ParamStr(2));           (* two words *)
writeln(Length(ParamStr(3)))    (* 0 *)
```

`ParamCount` is the number of arguments after the program name, written as a
bare name like `Now`. `ParamStr(i)` returns argument `i` as a `string`: `1` to
`ParamCount` are the arguments, `0` is the program's own path, and any other
index gives an empty string. Quotes group words into one argument, and non-ASCII
text arrives as UTF-8.

```pascal
for i := 1 to ParamCount do
  writeln(ParamStr(i))
```

`ParamStr` takes exactly one integer.

```pascal
s := ParamStr(1.5)   (* error: ParamStr requires an integer argument *)
```

## Modules

### Program import
```pascal
program Main;
uses mylib;
begin
  Greet;
  writeln(MAGIC)
end.
```

### Unit, exports, and lifecycle
```pascal
unit mylib;
interface
  procedure Greet;
  function GetValue: integer;
  const MAGIC = 7;
  type Mode = (Fast, Slow);
  var RunCount: integer;
implementation
  procedure Greet;
  begin
    writeln('hello')
  end;
  function GetValue: integer;
  begin
    GetValue := 42
  end;
initialization
  begin RunCount := 0 end
finalization
  begin writeln('final') end
end.
```

## Complete executable program

```pascal
program Probe;
var i, total: integer;
begin
  total := 0;
  for i := 1 to 4 do total := total + i;
  writeln(total)
end.
```
