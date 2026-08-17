# BUCHAR Complex Type Concept

## 1. Goal

Introduce first-class complex-number algebra into BUCHAR for scientific and numerical computing, while preserving the language's existing static type discipline, operator semantics, dense/sparse collection model, physical-dimension system, and symbolic layer.

The recommended direction is to make `complex` a compiler-defined numeric scalar type, semantically parallel to `float`, rather than a library record.

---

## 2. Considered implementation models

### 2.1 Library record only

```buchar
type Complex = record:
    re: float = 0.;
    im: float = 0.;
::
```

Arithmetic would require functions such as `cadd`, `cmul`, `cdiv`, etc.

**Pros**

- Minimal compiler changes.
- Useful for prototyping representation and runtime algorithms.

**Cons**

- No natural mathematical syntax such as `z * w + 2. * z`.
- Existing numeric operators and built-ins would not naturally accept the type.
- Poor fit for vectors, matrices, FFTs, linear algebra, and symbolic expressions.

**Conclusion:** unsuitable as BUCHAR's actual complex-number model.

### 2.2 Record plus general operator overloading

Complex numbers could remain a library-defined type if BUCHAR first gained user-defined operator overloading.

**Pros**

- General mechanism reusable for future numeric types.
- Keeps complex implementation largely in the library.

**Cons**

- Requires a much larger language feature: overload resolution, mixed-type dispatch, conversions, ambiguity diagnostics, generic built-ins, constant folding, and symbolic integration.
- Disproportionately large implementation cost if complex numbers are the immediate goal.

**Conclusion:** attractive only if BUCHAR independently decides to add general operator overloading.

### 2.3 Compiler-native `complex`

Add `complex` alongside the existing primitive numeric types.

```buchar
let z: complex = complex(1., 2.);
let w: complex = complex(3., -4.);
let q := z * w + 2. * z;
```

**Pros**

- Natural mathematical syntax.
- Straightforward static semantics.
- Integrates directly with arrays, vectors, matrices, sparse matrices, functions, and built-ins.
- Efficient lowering with no runtime type dispatch.
- Strong fit for BUCHAR's scientific-computing goals.

**Cons**

- Requires explicit compiler support in parsing/type resolution, semantic analysis, lowering, runtime built-ins, and symbolic handling.

**Conclusion:** recommended model.

### 2.4 Generalized numeric-domain architecture

Internally, BUCHAR may eventually model numeric domains explicitly:

```text
Integer
Real
Complex
```

and later perhaps rational, arbitrary precision, interval, dual numbers, etc.

This does not need to be exposed as user syntax now. It is mainly an implementation direction that can prevent arithmetic rules from becoming hard-coded around only `int` and `float`.

**Conclusion:** useful internal preparation, but not required as a user-visible feature in the first phase.

---

## 3. Recommended type surface

Add one new primitive scalar type:

```buchar
complex
```

Example:

```buchar
let z: complex = complex(1., 2.);
let w := complex(3., -4.);
```

Do **not** initially introduce `complex[T]`.

BUCHAR currently has one ordinary floating-point scalar type, `float`, so `complex[float]` would carry redundant type information. A generic complex type becomes useful only if BUCHAR later adds multiple floating-point domains such as `float32`, `float64`, `float128`, arbitrary precision, etc.

---

## 4. Runtime representation

At the language and semantic levels, `complex` should be a scalar type.

At BIR/LLVM level it may be represented as two floating-point values:

```text
complex = { real: float, imag: float }
```

or as two SSA values where lowering benefits from it.

The physical representation must not leak into the source-language type semantics.

---

## 5. Construction syntax

The baseline constructor should be:

```buchar
complex(real, imag)
```

Example:

```buchar
let z: complex = complex(3., 4.);
```

This form is explicit, unambiguous, and consistent with BUCHAR's existing constructor style.

An optional predefined imaginary unit may later be added:

```buchar
let z := 3. + 4. * I;
```

with:

```text
I : complex = complex(0., 1.)
```

A lexical imaginary suffix such as `2i` is not recommended because `i` is conventionally and heavily used as an index variable.

---

## 6. Numeric promotion

Recommended promotion hierarchy:

```text
integer -> float -> complex
```

Thus mixed expressions should work naturally:

```buchar
let z: complex = complex(1., 2.);
let a := z + 3;
let b := 2.5 * z;
let c := z / 4;
```

The result of an arithmetic operation involving a `complex` operand should normally be `complex`.

No implicit conversion in the opposite direction should occur:

```text
complex -> float     explicit only, if supported at all
```

A general complex value cannot be safely narrowed to a real number.

---

## 7. Arithmetic operators

For `z, w: complex`, `x: float`, and integral `n`, support:

```text
+z
-z

z + w
z - w
z * w
z / w

z + x
z - x
z * x
z / x

x + z
x - z
x * z
x / z

z ^ n
```

The implementation can lower directly to the standard real/imaginary formulas. No runtime dispatch is required.

Example multiplication:

```text
(a + bi)(c + di)
= (ac - bd) + (ad + bc)i
```

### Unsupported arithmetic

The following should remain invalid for complex operands:

```text
//
%
```

unless BUCHAR later defines a specific nonstandard meaning.

---

## 8. Comparison semantics

Support equality and inequality:

```buchar
z == w
z != w
```

Reject ordering comparisons:

```buchar
z <  w
z <= w
z >  w
z >= w
```

Complex numbers have no natural total order compatible with their field structure. BUCHAR should not invent a lexicographic ordering for a scientific numeric type.

These errors should be caught during semantic analysis before LLVM emission.

---

## 9. Built-in functions

Existing mathematical built-ins should be extended by argument type where mathematically defined.

Recommended complex-capable functions:

```buchar
abs(z)       # -> float, |z|
sqrt(z)      # -> complex
exp(z)       # -> complex
ln(z)        # -> complex
sin(z)       # -> complex
cos(z)       # -> complex
tan(z)       # -> complex
```

Add complex-specific operations:

```buchar
real(z)      # -> float
imag(z)      # -> float
conj(z)      # -> complex
arg(z)       # -> float
norm(z)      # -> float, |z|^2
polar(r, p)  # -> complex, optional
```

Recommended convention:

```text
abs(z)  = |z|
norm(z) = |z|^2
```

This distinction is useful in numerical algorithms because `norm(z)` avoids an unnecessary square root.

---

## 10. Collections and linear algebra

`complex` should work anywhere an ordinary scalar element type is accepted.

Examples:

```buchar
var signal: array[complex, 1024];
var spectrum: vector[complex, n];
var A: matrix[complex, n, n];
var rhs: vector[complex, n];
```

This should allow the existing collection and linear-algebra infrastructure to generalize naturally to complex elements.

Important target applications include:

- FFT and spectral methods;
- frequency-domain FEM/FDM;
- Helmholtz problems;
- impedance and admittance calculations;
- wave propagation;
- eigenvalue problems;
- quantum-mechanical calculations.

Dense and sparse linear algebra should ultimately admit complex-valued elements wherever the corresponding operation is mathematically valid.

---

## 11. Interaction with physical quantities

Complex numbers and physical dimensions should be orthogonal concepts.

Scientific applications frequently require complex-valued physical quantities:

- voltage;
- impedance;
- permittivity;
- pressure amplitude;
- displacement amplitude;
- wavevector and related phasor quantities.

The long-term type model should therefore separate:

```text
numeric domain: real / complex
physical dimension: volt / ohm / meter / ...
```

Do not introduce dedicated concepts such as `complex_voltage` or a completely separate complex-quantity system.

The eventual internal model may resemble:

```text
Quantity {
    scalarType
    dimension
    unit
}
```

The exact source syntax for complex-valued quantities should be deferred. Possible future forms include:

```buchar
quantity[complex, volt]
```

or another syntax consistent with the final quantity architecture.

**Recommendation:** implement ordinary `complex` first; generalize `quantity` from a real-valued magnitude to a generic numeric scalar in a later phase.

---

## 12. Interaction with the symbolic layer

A first-class complex scalar is also the best basis for later symbolic complex algebra.

Potential forms:

```buchar
expr z(x, y) = x + I * y;
expr q(x, y) = @expand(z(x, y)^2.);
```

However, runtime complex arithmetic and symbolic complex-domain reasoning should be treated as separate implementation phases.

Symbolic simplification depends on assumptions about whether symbols are real or complex. Expressions such as:

```text
sqrt(x^2)
conj(x)
ln(a*b)
sqrt(a*b)
```

cannot be simplified identically in real and complex domains.

**Recommendation:** first support runtime complex values and complex-aware numerical built-ins. Add symbolic domain assumptions only in a later dedicated design phase.

---

## 13. Suggested first-phase contract

```buchar
let z: complex = complex(1., 2.);
let w := complex(3., -4.);

let a := z + w;
let b := z * w;
let c := 2. * z;
let d := z / w;

print(real(z));
print(imag(z));
print(abs(z));
print(arg(z));
print(conj(z));

let e := exp(z);
let s := sqrt(z);
```

Optional predefined constant:

```buchar
let q := 1. + 2. * I;
```

Semantic summary:

```text
int/uint -> float -> complex

complex == complex    yes
complex != complex    yes
complex <  complex    error
complex >  complex    error
complex // complex    error
complex %  complex    error
```

---

## 14. Implementation priorities

A practical implementation order is:

1. Add `complex` to the semantic type system.
2. Define construction with `complex(real, imag)`.
3. Define implicit promotion from integer and `float` to `complex` in mixed arithmetic.
4. Implement unary `+`/`-` and binary `+`, `-`, `*`, `/`.
5. Implement equality/inequality and reject ordering.
6. Add `real`, `imag`, `conj`, `abs`, `arg`, and `norm`.
7. Extend `sqrt`, `exp`, `ln`, and trigonometric built-ins.
8. Add lowering/runtime support and constant folding.
9. Generalize arrays, vectors, matrices, and sparse matrices to accept complex elements where currently restricted.
10. Add complex-aware linear algebra.
11. Later: complex-valued physical quantities.
12. Later: symbolic complex-domain assumptions and transformations.

---

## 15. Final design recommendation

For the current BUCHAR architecture, the realistic design space collapses to a compiler-native scalar type.

A library record gives poor mathematical syntax. General operator overloading is a much broader language feature than complex arithmetic requires. A generic `complex[T]` is premature while BUCHAR exposes only one ordinary floating-point scalar type.

Therefore:

> **Implement `complex` as a first-class compiler-defined numeric scalar, semantically parallel to `float`, represented internally by two floating-point components, participating in the ordinary numeric promotion and operator system.**

Prepare the internal arithmetic/type machinery so that numeric domains can be generalized later, but keep the first user-visible contract deliberately small.
