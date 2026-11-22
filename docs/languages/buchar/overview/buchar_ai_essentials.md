<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR essentials

What most programs need, in one read. Every program here compiles and prints
the output shown under it; a line whose comment says `error:` is refused with
that message. For anything else, search `buchar_ai_index.md`.

## Rules every line obeys

- `:` opens a block and `::` closes it. Indentation is conventional only.
- `;` ends each simple statement and declaration. A newline ends nothing, so
  a statement may continue on the next line.
- `let` is immutable, `var` is mutable, `expr` is a formula. A declaration
  either annotates its type, `let x: int = 1;`, or infers it, `let x := 1;`.
- `2.` is a `float` and `2` is an `int`. An `int` widens to `float` by itself;
  narrowing is written, `int(x)`.
- `//` is integer division, `%` the remainder, `^` the power.
- `range(a, b)` runs from `a` to `b - 1`, and `range(a, b, step)` steps by
  `step`, downward when it is negative. Indices start at 0.
- A `def` is declared at the top level of a file, and a top-level `let` or
  `var` is visible inside it. There are no closures.
- `#` starts a comment. A string decodes no escapes: `chr(10)` is a newline.
- There are no exceptions. A file or solver call returns a status the program
  must use, and `int(s)` on text that is not a number stops the program.

## A program

```buchar
# The smallest complete program: one statement, and nothing around it.
print("Hello, world!");

# print takes any number of values and puts one space between them.
print("BUCHAR", 1, 2.5, true);
```
```text
Hello, world!
BUCHAR 1 2.5 true
```

## Decisions and loops

```buchar
if x >= 0:
    print(x);
else:
    print(-x);
::
```
```buchar
while i < 5:
    i += 1;
::
```
```buchar
# range(a, b) counts from a up to b - 1; range(b) starts at 0.
var total: int = 0;
for k in range(1, 11):
    total += k;
::
print("1 + ... + 10 =", total);

# A loop over a collection visits its elements in order; `at` names the index.
let primes: array[int, 6] = [2, 3, 5, 7, 11, 13];
for p at i in primes:
    print(i, p);
::

# `where` keeps only the elements its condition accepts.
var odd_sum: int = 0;
for p in primes where p % 2 == 1:
    odd_sum += p;
::
print("sum of the odd primes:", odd_sum);

# `continue` skips to the next element and `break` leaves the loop.
for n in range(20):
    if n % 3 != 0:
        continue;
    ::
    if n > 10:
        break;
    ::
    print("multiple of 3:", n);
::
```
```text
1 + ... + 10 = 55
0 2
1 3
2 5
3 7
4 11
5 13
sum of the odd primes: 39
multiple of 3: 0
multiple of 3: 3
multiple of 3: 6
multiple of 3: 9
```
```buchar
match value:
    case 1:
        print(10);
    case 2:
        print(20);
    else:
        print(99);
::
```

- An `if` chain is `if ...: ... else: if ...: ... :: ::`; there is no `elif`.
- `for ref x in xs:` changes the elements; without `ref` they are read only.

## Functions

```buchar
# A function names its parameter types and, after `->`, its result type.
def hypotenuse(a: float, b: float) -> float:
    return sqrt(a * a + b * b);
::

# A function that returns nothing has the result type `void`.
def report(label: string, value: float) -> void:
    print(label, value);
::

# Several results travel together as a tuple.
def divide(a: int, b: int) -> tuple[int, int]:
    return a // b, a % b;
::

# A function may call itself.
def gcd(a: int, b: int) -> int:
    if b == 0:
        return a;
    ::
    return gcd(b, a % b);
::

report("hypotenuse:", hypotenuse(3., 4.));

let (quotient, remainder) := divide(17, 5);
print("17 = 5 *", quotient, "+", remainder);

print("gcd(84, 36) =", gcd(84, 36));
```
```text
hypotenuse: 5
17 = 5 * 3 + 2
gcd(84, 36) = 12
```
```buchar
# `ref` lets a function write the caller's variable. The caller writes
# `ref` at the call too, so a change to its value is never hidden.
def scale_all(ref values: list[float], factor: float) -> void:
    for ref v in values:
        v *= factor;
    ::
::

def exchange(ref a: int, ref b: int) -> void:
    let kept: int = a;
    a = b;
    b = kept;
::

# `own` hands the function a copy of its own, which it may change freely.
def shout(own text: string) -> string:
    text += "!";
    insert(">> ", ref text, 1);
    return text;
::

var readings: list[float] = [1.5, 2., 4.25];
scale_all(ref readings, 2.);
print(readings[0], readings[1], readings[2]);

var x: int = 1;
var y: int = 2;
exchange(ref x, ref y);
print(x, y);

var word: string = "hello";
print(shout(word));
print(word);
```
```text
3 4 8.5
2 1
>> hello!
hello
```
```buchar
def my_sin(x: float) -> float:
    return sin(x);
::
type FloatFn = def(float) -> float;
let f: FloatFn = my_sin;
print(f(0.0));
```

- A plain parameter is read only. `ref` writes the caller's variable and is
  written at the call too; `own` gives the function a copy to change.
- A function body may call a function defined below it; top-level code calls
  only functions defined above it.

## Numbers and operators

```buchar
var x: float = 5;                      # widening is implicit
var z: complex = 2.5;                  # float widens to complex
var m: matrix[float, 2, 3] = [1, 2, 3, 4, 5, 6];
var lst: list[float] = [];
lst.append(3);
print(x);                   # 5

var samples: dynarray[complex, 3] = [1, 2., complex(3., 4.)];
var roots: list[complex] = [5, complex(0., 1.)];
print(samples[0]);          # 1+0i
print(roots[1]);            # 0+1i

var y: int = int(5.7);      # narrowing is written
print(y);                   # 5
```
```buchar
var flags: int = 12;
print(flags and 10, flags or 3, flags xor 5, not flags);  # 8 15 9 -13
print(flags nand 4, true xor false, true nand true);      # -5 true false
var bits: uint8 = 200;
print(not bits, bits shl 1);                              # 55 144
print(1 shl 10, 1 << 10, 1024 shr 3, 1024 >> 3);          # 1024 1024 128 128
print(-8 shr 1, -7 shr 1, -7 // 2);                       # -4 -4 -3
var n: int = 64;
print(1 shl n, -1 shr n);                                 # 0 -1
var x: int = 5;
print(x > 0 and x < 10, not x > 10);                      # true true
print((x and 1) == 1, 1 shl x + 1);                       # true 64
```

- `and`, `or`, `xor`, `not` are logical on `bool` and bitwise on integers.
  On `bool`, the right operand runs only when the left one leaves the answer
  open: `i < n and s[i] == c` never reads past the end.
- `pi`, `e` and `I` are constants, and no name may redeclare them.
- `sqrt`, `sin`, `exp`, `ln`, `abs`, `round`, `floor` and `ceil` are built
  in; `min` and `max` take exactly two arguments.

## Text

```buchar
# str turns a number, a bool or a char into text.
let count: int = 42;
let ratio: float = 1. / 3.;
print(str(count) + " | " + str(ratio) + " | " + str(true) + " | " + str('c'));
print(str(count).len, str(2.5e6));

# + joins a string and a number without an explicit str.
let label: string = "count = " + count;
print(label);

# int and float read a number from text, such as a program argument.
let steps: int = int(argv(1));
let width: float = float(argv(2));
print(steps, width, float(steps) * width);

# A char converts to its byte value with ord, and back with chr.
var value: int = 0;
for digit in "2026":
    value = value * 10 + (ord(digit) - ord('0'));
::
print(value + 1, chr(ord('a') + 25));
```
```powershell
buchar run main.bu -- 12 0.25
```
```text
42 | 0.333333 | true | c
2 2.5e+06
count = 42
12 0.25 3
2027 z
```
```buchar
let reading: string = "T=293.15;P=101325";

# s[i] reads one byte as a char; indices start at 0.
print(reading[0], reading[reading.len - 1]);

# pos finds the first occurrence and counts from 1; 0 means not found.
let split: int = pos(";", reading);
print("';' at", split, "and 'Q' at", pos("Q", reading));

# string[a..b](s) copies bytes a to b, both included, into a new string.
let first: string = string[..split - 2](reading);
let second: string = string[split..](reading);
print(first, "|", second);
print(string[2..](first));

# Strings compare with == and != only; chars are ordered.
print(first == "T=293.15", first != second);
print(first[0] < second[0]);

# There is no case conversion: ord and chr do it one char at a time.
var upper: string = "";
for c in "kelvin":
    if c >= 'a' and c <= 'z':
        upper += chr(ord(c) - 32);
    else:
        upper += c;
    ::
::
print(upper);
```
```text
T 5
';' at 9 and 'Q' at 0
T=293.15 | P=101325
293.15
true true
false
KELVIN
```
```buchar
var text: string = "cat";
var saved: string = text;
var names: list[string] = [];
names.append(text);
insert("s", ref text, 4);
delete(ref text, 1, 1);
print(text, saved, names[0]);    # ats cat cat
```

- `print` shows a `float` to six significant digits; `str` does the same.
- `pos`, `insert` and `delete` count from 1; `s[i]` and `string[a..b](s)`
  count from 0, and `b` is included.
- `argc()` counts the arguments and `argv(1)` is the first; `input()` reads
  one line of standard input.

## Formatted output

```buchar
import io.text.format;

let ratio: float = 355. / 113.;
print(ratio);                          # str's six significant digits
print(fmt_fixed(ratio, 10));           # ten digits after the point
print(fmt_sci(6.02214076e23, 4));      # scientific, four after the point

# A table lines up when every cell is one shape padded to one width.
print(fmt_left("n", 4) + fmt_right("n^2", 6) + fmt_right("sqrt(n)", 10));
print(fmt_repeat("-", 20));
for n in range(1, 6):
    let root: float = sqrt(float(n));
    print(fmt_left(str(n), 4) + fmt_right(str(n * n), 6)
          + fmt_right(fmt_fixed(root, 4), 10));
::
```
```text
3.14159
3.1415929204
6.0221e+23
n      n^2   sqrt(n)
--------------------
1        1    1.0000
2        4    1.4142
3        9    1.7321
4       16    2.0000
5       25    2.2361
```

## Collections

```buchar
# A `list` grows and shrinks while the program runs, and keeps its order.
var queue: list[string] = ["mesh", "solve"];
queue.append("plot");
queue.insert(0, "read");
print(queue.len, queue[0], queue[3]);

let last: string = queue.pop();
print("popped", last, "- left", queue.len);

var more: list[string] = ["save"];
queue.extend(more);
queue.reverse();
for step at i in queue:
    print(i, step);
::

# A `set` holds each value once; adding a value it holds changes nothing.
var seen: set[int] = [];
for n in [3, 1, 4, 1, 5, 9, 2, 6, 5, 3, 5]:
    seen.add(n);
::
print("distinct digits:", seen.len);
print(seen.contains(4), seen.contains(7));

seen.remove(4);
print(seen.contains(4), seen.len);
```
```text
4 read plot
popped plot - left 3
0 save
1 solve
2 mesh
3 read
distinct digits: 7
true false
false 6
```
```buchar
# An `assoc` keeps one value for each key.
var symbols: assoc[string, int] = [("H", 1), ("He", 2), ("Li", 3)];
print(symbols.len, symbols["He"]);

# `put` inserts or replaces, and answers true only when it inserted.
print(symbols.put("Be", 4));
print(symbols.put("H", 1));
print(symbols.contains("Be"), symbols.contains("B"));

# Counting: look a key up before reading it.
var counts: assoc[string, int];
for word in ["red", "blue", "red", "green", "red", "blue"]:
    if counts.contains(word):
        counts[word] += 1;
    else:
        counts.insert(word, 1);
    ::
::
print("red", counts["red"], "blue", counts["blue"], "green", counts["green"]);

# A loop visits every key once, in no particular order, so this one adds.
var total: int = 0;
for n at word in counts:
    total += n;
::
print("words counted:", total);

counts.remove("green");
print(counts.len);
```
```text
3 2
true
false
true false
red 3 blue 2 green 1
words counted: 6
2
```
```buchar
var values: array[int, 4] = [10, 20, 30, 40];
var cube: array[float, 2, 3, 4];
values[1] = 99;
let n: int = 3;
var wide: array[int, n + 1];       # extent folds to 4
```
```buchar
var n: int = 3;
var data: dynarray[int, n];
data.resize(5);
var grid: dynarray[int, 2, 4];
grid.resize(3, 2);
var wide: dynarray[int, n + 1];    # extent read at run time
```
```buchar
var v: vector[float, 3] = [1., 2., 3.];
var w: vector[float, 3] = [4., 5., 6.];
var a: matrix[float, 2, 3] = [1., 2., 3., 4., 5., 6.];
var b: matrix[float, 3, 2] = [1., 0., 0., 1., 1., 1.];

let inner := v * w;                       # 32 — two vectors give a scalar
var mv: vector[float, 2] = a * v;         # [14, 32]
var vm: vector[float, 2] = v * b;         # [4, 5]
var mm: matrix[float, 2, 2] = a * b;      # [4, 5, 10, 11]
var scaled: vector[float, 3] = 2. * v;    # [2, 4, 6]
var halved: vector[float, 3] = v / 2.;    # [0.5, 1, 1.5]
var summed: vector[float, 3] = v + w;     # [5, 7, 9]
var diffed: vector[float, 3] = w - v;     # [3, 3, 3]
```

- `array` has a fixed extent, `dynarray` a run-time one, `list` grows; an
  `assoc` maps keys to values and a `set` holds each value once.
- A parameter that takes an array of any size states the rank alone:
  `vector[float]`, `matrix[float]`, `sparsematrix[float]`,
  `dynarray[float, .., .., ..]`.
- A collection converts only through a constructor call: `list[int](table)`.
- There is no sort builtin; a program sorts with its own loop.
- `print` takes scalars, strings and quantities, not a whole collection.

## Records and enumerations

```buchar
# A record groups named fields, and each field may have a default.
type point = record:
    x: float = 0.;
    y: float = 0.;
::

type particle = record:
    name: string = "unnamed";
    position: point = point();
    mass: float = 1.;
::

# The constructor takes fields by name; an omitted field keeps its default.
let origin: point = point();
let target: point = point(x = 3., y = 4.);
print(origin.x, origin.y, target.x, target.y);

def distance(a: point, b: point) -> float:
    return sqrt((a.x - b.x) ^ 2 + (a.y - b.y) ^ 2);
::
print(distance(origin, target));

# A record may hold another record; fields chain with dots.
var probe: particle = particle(name = "probe", mass = 2.5);
probe.position.y = 7.;
print(probe.name, probe.mass, probe.position.x, probe.position.y);

# A ref parameter lets a def change the caller's record.
def move_by(ref p: point, dx: float, dy: float) -> void:
    p.x += dx;
    p.y += dy;
::
var walker: point = point(x = 1.);
move_by(ref walker, 0.5, 2.);

# Assignment copies the whole record.
var shadow: point = walker;
shadow.x = 100.;
print(walker.x, walker.y, shadow.x);
```
```text
0 0 3 4
5
probe 2.5 0 7
1.5 2 100
```
```buchar
type Direction = enum[North, East, South, West];
type Heading = Direction;

var heading: Heading = East;
print(ord(heading));                 # 1
print(pred(heading) == North);       # true
print(succ(heading) == South);       # true
print(North < West);                 # true
```

## Quantities and units

```buchar
import physics.units.si_units;

# A unit of your own is one line, built from the ones the module defines.
unit kilometer_per_hour = kilometer / hour;

# A quantity lives inside a `using` block, which names the system of units
# its numbers are measured against.
using SI:
    let distance: quantity[meter] = 12.5 in kilometer;
    let duration: quantity[second] = 15. in minute;

    # Dividing a length by a time builds a new dimension, a speed.
    let speed: quantity[meter / second] = distance / duration;

    print(distance);
    print(duration);
    print(speed);
    print(speed.mag[kilometer_per_hour], "km/h");
::
```
```text
12500 [meter]
900 [second]
13.8889 [meter_per_second]
50 km/h
```

- A quantity is declared only inside a `using` block. A `def` may take and
  return quantities, and binds new ones inside its own `using` block.
- `sin`, `exp` and `ln` take a dimensionless argument; a ratio of two
  quantities of one dimension is one. `sqrt` halves the exponents.
- `.mag[unit]` is the plain number a quantity measures in that unit.

## Symbolic work while compiling

```buchar
import io.text.format;

# An `expr` is a formula the compiler keeps symbolic.
expr f(x) = x^3. - 2. * x - 5.;

# @d differentiates it while the program compiles.
expr df(x) = @d[x](f);

# @text shows a formula as the compiler holds it.
print("f(x)  =", @text(f(x)));
print("f'(x) =", @text(df(x)));

# Newton's method: the executable evaluates both as ordinary arithmetic.
var x: float = 2.;
for step in range(1, 6):
    x = x - f(x) / df(x);
    print(step, fmt_fixed(x, 15));
::
```
```text
f(x)  = x^3 - 2 * x - 5
f'(x) = 3 * x^2 - 2
1 2.100000000000000
2 2.094568121104185
3 2.094551481698199
4 2.094551481542327
5 2.094551481542327
```
```buchar
expr g(x) = 2. * x + 3.;

# An antiderivative, a definite integral, and the roots of an equation,
# each found while compiling.
print("integral of g    :", @text(@integrate[x](g(x))));
print("over [0, 2]      :", @text(@integrate[x = 0. .. 2.](g(x))));
print("roots of x^2 - 4 :", @text(@solve[x](x^2. - 4.)));

# A definite integral is a number, so it can initialise a float.
expr area = @integrate[x = 0. .. 2.](g(x));
let value: float = area;
print(value * 10.);
```
```text
integral of g    : 3 * x + x^2
over [0, 2]      : 10
roots of x^2 - 4 : {-2, 2}
100
```

- `@d[x, y](g)` differentiates by `x` and then by `y`, and `@d[x:2](g)` twice
  by `x`.
- `@solve` handles linear systems, one-variable equations of degree 1 and 2,
  and an unknown it can isolate; what it cannot solve is refused while
  compiling.
- The executable holds only the resulting arithmetic.

## Status values

```buchar
let w := savebin("u.bud", u);           # bind it, then check it
if w != io_success:
    print("output is incomplete");
::

let ignored := savebin("u.bud", u);     # or discard it deliberately
```

- A function of the program's own reports failure the same way: it returns
  an enumeration value, and its results travel back through `ref`
  parameters.

## Traps

```buchar
# A literal with a point is a float, and an int does not take a fraction.
let count: int = 2.5;   # error: type mismatch: cannot initialize 'int' from 'float'
print(count);
```
```buchar
var measured: int = 200;
# An int variable does not narrow by itself, even when its value would fit.
let byte: uint8 = measured;   # error: type mismatch: cannot initialize 'uint8' from 'int'
print(byte);
```
```buchar
var total: int = 0;
for value in range(3):
    # An inner declaration may not reuse the name of an outer one.
    var total: int = value;   # error: 'total' would hide the 'total' declared at line 9; an inner declaration may not reuse an outer name
    print(total);
::
```
```buchar
# Without `own` or `ref`, a parameter cannot be changed.
def shout(text: string) -> string:
    text += "!";   # error: assignment to immutable parameter 'text'; a parameter without 'ref' or 'own' is an immutable borrow - declare it 'ref' to change the caller's value or 'own' to work on a local copy
    return text;
::

print(shout("hello"));
```
```buchar
let direction: vector[float, 3] = [1., 2., 3.];
var position: vector[float, 3] = [10., 10., 10.];
axpy(0.5, direction, position);   # error: 'axpy' writes its destination, argument 3, and requires 'ref'
```
```buchar
let first: string = "apple";
let second: string = "banana";
print(first < second);   # error: no operator '<' between 'string' and 'string'
```
```buchar
let alternatives := x == 1 or 2;  # error: no operator 'or' between 'bool' and 'int'
```
```buchar
let r := range(3);                              # error: 'range' only feeds a 'for'
```
```buchar
let pair := (3, 4);
print(pair);          # error: 'print' cannot print a value of type 'tuple[int, int]'
```
```buchar
import physics.units.si_units;

using SI:
    let distance: quantity[meter] = 100.;
    let duration: quantity[second] = 9.58;
    let nonsense := distance + duration;   # error: cannot add/subtract quantity[meter] and quantity[second]: dimensions must be identical
::
```
```buchar
let d: length = 2.5;            # error: 'd' is a quantity, and a quantity is defined only inside a 'using <system>:' block
```
```buchar
var table: array[float, 2] = [1., 2.];
savetxt("ignored.txt", table);   # error: the io_status result of this call must be used - check it, or write 'let ignored := ...;' to discard it deliberately
```

## Finding the rest

- `buchar_ai_index.md` maps what you would search for - `dictionary`,
  `lambda`, `derivative` - onto BUCHAR's names, and lists every section of
  `buchar_ai_reference.md` with its lines. Search it; read the lines it names.
- *Current BUCHAR limits*, at the end of this file, is what does not exist. A
  construct in neither this file nor the reference is not in the language.
- `buchar explain B0023` prints the page of the code a refusal names.
