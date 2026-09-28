<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS AI Guide

Self-contained syntax guide for the implemented BUBAS language. Examples marked
**executable** are derived from compile cases; examples marked **parser-only**
are accepted by the frontend but are not executable.

## Principles and rules

- Keywords and identifiers are case-insensitive.
- Every nonblank program line starts with an integer line number.
- Newline ends a program line; `:` separates statements on the same line.
- Numeric variables are floating-point and need no suffix.
- String variables and arrays use a `$` suffix; strings use double quotes.
- `LET` is required for assignment.
- `IF ... THEN` controls the remainder of the line; there is no `ELSE` form.
- Array indices and substring positions use parentheses.
- Blank lines are accepted; indentation has no meaning.

## Control flow

### If-then

```basic
10 LET X = 5
20 IF X > 3 THEN PRINT X
30 IF X = 5 THEN PRINT "five": PRINT "yes"
40 IF NOT X > 10 THEN PRINT "not big"
```

### For-next

```basic
10 FOR I = 1 TO 4
20 PRINT I
30 NEXT I
```

### For-next with step

```basic
10 FOR I = 10 TO 1 STEP -1
20 PRINT I
30 NEXT I
40 FOR J = 1 TO 2 STEP 0.5
50 PRINT J
60 NEXT J
```

### Goto

```basic
10 GOTO 30
20 PRINT "skipped"
30 PRINT "target"
40 STOP
```

### Gosub-return

```basic
10 GOSUB 100
20 STOP
100 PRINT "subroutine": RETURN
```

### Stop

```basic
10 PRINT "done"
20 STOP
```

## Procedures

### DEF FN with parameters

```basic
10 DEF FN SQ(X) = X * X
20 DEF FN AVG(A, B) = (A + B) / 2
30 PRINT FN SQ(4)
40 PRINT FN AVG(3, 7)
```

### DEF FN without parameters

```basic
10 DEF FN ANSWER() = 42
20 PRINT FN ANSWER()
```

## Data types

### Numeric variable

```basic
10 LET X = 5
20 LET Y = 3.14
```

### String variable

```basic
10 LET A$ = "hello"
20 LET B$ = A$ + " world"
```

### One-dimensional numeric array

```basic
10 DIM A(5)
20 LET A(1) = 10
30 PRINT A(1)
```

### Multidimensional numeric array

```basic
10 DIM M(3, 4)
20 LET M(2, 3) = 300
30 PRINT M(2, 3)
```

### String array — parser-only

```basic
10 DIM A$(5)
20 LET A$(1) = "one"
```

### String slice — parser-only

```basic
10 LET A$ = "abcdef"
20 PRINT A$(2 TO 4)
30 PRINT A$(TO 3)
40 PRINT A$(5 TO)
50 PRINT "hello world"(1 TO 5)
```

Parentheses and square brackets are accepted by the slice/subscript grammar.

### String-array element followed by slice — parser-only

```basic
10 DIM A$(3)
20 LET A$(1) = "abcdef"
30 LET ELEMENT$ = A$(1)
40 PRINT ELEMENT$(2 TO 4)
```

## Operators

### Arithmetic and precedence

```basic
10 LET A = 2 + 3 * 4
20 LET B = (2 + 3) * 4
30 LET C = 2 ^ 3
40 LET D = -A
```

Precedence, highest first: parentheses/functions, power `^`, unary `+ -`,
`* /`, `+ -`, comparisons, `NOT`, `AND`, `OR`.

### Comparison

```basic
10 IF A = B THEN PRINT "equal"
20 IF A <> B THEN PRINT "different"
30 IF A <= B THEN PRINT "ordered"
40 IF B >= A THEN PRINT "ordered"
```

Comparison operators: `=`, `<>`, `<`, `<=`, `>`, `>=`.

### Boolean

```basic
10 IF A > 0 AND B > 0 THEN PRINT "both"
20 IF A > 0 OR B > 0 THEN PRINT "either"
30 IF NOT A < 5 THEN PRINT "not small"
```

### String concatenation

```basic
10 LET S$ = "a" + "b" + "c"
20 PRINT "greeting: " + S$
```

## Keywords

`LET`, `PRINT`, `INPUT`, `DIM`, `IF`, `THEN`, `FOR`, `TO`, `STEP`, `NEXT`,
`GOTO`, `GOSUB`, `RETURN`, `DEF`, `FN`, `STOP`, `NOT`, `AND`, `OR`, `RND`,
`TIMER`, `TICKS`, `MSEC`, `COMMANDCOUNT`.

## Built-ins

### Print values and separators

```basic
10 PRINT "value"; X
20 PRINT A, B
30 PRINT
```

`PRINT` accepts numeric/string expressions. `;` concatenates print fields and
`,` uses the runtime tab separator.

### Input

```basic
10 INPUT N
20 INPUT NAME$
```

### Numeric functions

```basic
10 LET A = ABS(-5)
20 LET B = SQR(16)
30 LET C = INT(3.7)
40 LET D = SIN(0)
50 LET E = COS(0) + TAN(0)
60 LET F = ASN(0) + ACS(1) + ATN(1)
70 LET G = EXP(1) + LN(1)
80 LET H = SGN(-5)
90 LET P = PI
100 LET R = RND
```

### Clocks

```basic
10 LET STARTED = TIMER
20 LET CYCLES = TICKS
30 LET STAMP = MSEC
```

`TIMER` is monotonic seconds with no specified zero point, so differences are
meaningful. `TICKS` is the processor cycle count, not a fixed duration. `MSEC`
is Unix time in milliseconds and can move when the machine clock changes. All
three are numeric values.

A computation between two clock reads can be removed when its result is never
used. Print or otherwise use the measured result to keep the work observable.

### Running another program

```basic
10 LET C = SHELL("C:\Windows\System32\cmd.exe", "/c", "echo hello")
20 PRINT C
30 LET D = SHELL("no_such_program.exe")
40 PRINT D
```

`SHELL(path$, arg$, ...)` runs the program at `path$` and answers its exit code.
`path$` names the file; the system path is not searched. Its output goes where
this program's output goes and cannot be captured. A program that could not be
started answers `-1`.

```basic
10 LET P$ = "C:\Windows\System32\cmd.exe"
20 LET C = SHELL(P$, "/c", "echo one two")
30 PRINT C
40 LET D = SHELL(P$, "/c", "echo", "with spaces kept whole")
50 PRINT D
```

Arguments are written one per value and reach the program exactly as written.

### Command-line arguments

```basic
10 PRINT COMMANDCOUNT
20 PRINT COMMAND$(1)
30 LET A$ = COMMAND$(2)
40 PRINT A$
```

```text
2
alpha
two words
```

For `program.exe alpha "two words"`: `COMMANDCOUNT` counts the arguments;
`COMMAND$(N)` returns argument `N`, `0` being the program path. Other numbers
give `""`.

### String-producing functions

```basic
10 LET LETTER$ = CHR$(65)
20 LET TEXT$ = STR$(42)
```

### String-consuming numeric functions

```basic
10 LET CODEPOINT = CODE("A")
20 LET NUMBER = VAL("3.14")
```

## Complete executable program

```basic
10 LET X = 5
20 FOR I = 1 TO 3
30 PRINT X + I
40 NEXT I
50 STOP
```
