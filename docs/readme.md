# 🧩 BUCHAR + BUCLE

**BUCLE** — **B**UCLE’s **U**nified **C**hassis for **L**anguage **E**ngineering
**BUCHAR** — **B**UCHAR’s **U**niversal **C**omputational **H**ammer for **A**nalysis and **R**esearch — a compact, physics-friendly **programming language** built on BUCLE.

> 🔨 **Buchar is the hammer** that cracks your problems.
> 🛞 **BUCLE is the wheel** that keeps everything moving.

---

## 🚀 What this ecosystem is

**BUCLE** is a *grammar-driven compiler construction framework* — a reusable chassis for creating new programming languages.
**BUCHAR** is a *scientific programming language* implemented on that chassis, serving both as a **reference compiler** and a **living laboratory** for physical modeling, symbolic computation, and LLVM-based optimization.

Together they demonstrate a continuous pipeline:

> **From grammar → to executable mathematics → to optimized machine code**, automatically.

---

## ⚙️ Architecture at a glance

### 🧩 A) Dynamic compiling mode

``` pgsql
Grammar (BUCLE NBF in .bgsyn)
     ↓
SyntaxLexer / SyntaxParser  (grammar-driven)
     ↓
Grammar IR
     ↓
Dynamic Code Parser  <---------- Program source code (e.g. .pas)
     ↓
AST – Abstract Syntax Tree of the parsed program
     ↓
BIR – BUCLE Intermediate Representation
     ↓
LLVM IR → Executable Code
```

#### How it works

The syntax and semantics of the language are defined in a **BUCLE Grammar** (`.bgsyn`) file.

* The **syntax** is described in **BUCLE BNF (BBNF)** rules.
* The **semantics** are encoded as **AST Assembler instructions** that run on the **AST Computer** embedded in the Code Parser.

The Grammar file is parsed by the **SyntaxParser**, producing a **Grammar IR**, which feeds into the **Dynamic Code Parser**.
The Code Parser reads the program source (for example `.pas`) and, using the semantics encoded in the Grammar, builds the **AST tree** of the program via the **AST Computer**.
The AST is then verified, optionally transformed, and finally **lowered to BIR**, which in turn is translated **straightforwardly to LLVM IR** and compiled into executable code.

---

### 🧩 B) Hard-coded Code Parser generation

``` pgsql
Grammar (.bgsyn)
     ↓
SyntaxLexer / SyntaxParser (grammar-driven)
     ↓
Grammar IR
     ↓
Code Parser Generator
     ↓
C++ Code of the language Code Parser
```

The Grammar file again describes both syntax (BBNF) and semantics (AST Assembler code).
The **SyntaxParser** parses it into **Grammar IR**, which is processed by the **Code Parser Generator**.
This generator emits complete **C++ source code** for a hard-coded Code Parser that already contains all AST Assembler instructions defining the semantics of the language.
The generated parser follows the **recursive-descent** paradigm and becomes a fully compiled front end for that language.

---

### 🧩 C) Hard-coded compiling mode

``` pgsql
Hard-coded language Code Parser  <---------- Program source code (e.g. .pas)
     ↓
AST – Abstract Syntax Tree of the parsed program
     ↓
BIR – BUCLE Intermediate Representation
     ↓
LLVM IR → Executable Code
```

The hard-coded Code Parser processes the program source exactly as in dynamic mode, using the built-in **AST Computer** and the compiled-in **AST Assembler instructions** to construct the AST.
After verification and optional transformations, the AST is **lowered to BIR**, and then to **LLVM IR** for native compilation.

---

### 🧩 D) Code Parser architecture

``` pgsql
Code Parser
   |
   +---- AST Computer
   |
   +---- AST Assembler <----- Grammar semantics (AST Assembler code in .bgsyn)
```

The **heart** of every Code Parser — whether dynamic or hard-coded — is the **AST Computer**.
It is a **stack-based computer with three registers (RA, RB, RC)**, driven by **AST Assembler instructions**.
This tiny machine performs the controlled construction and wiring of the **AST tree** according to the semantics encoded in the Grammar file.

---

## 🧱 BUCLE — the unified chassis

* **Grammar-first workflow:** define `.bgsyn` grammar files to generate lexers, parsers, and AST builders automatically.
* **AST Assembler + AST Computer:** deterministic, register-based execution model for semantics.
* **Dynamic vs Hard-coded modes:** rapid iteration in dynamic mode, optimized distribution in hard-coded builds.
* **LLVM-ready backend:** native integration with LLVM 22 via **BIR**.
* **Observability:** detailed logging of lexical streams, registers, and AST construction steps.

---

## ⚡ BUCHAR — the hammer

* **Physics-aware language:** built for numerical and symbolic modeling of physical systems.
* **Symbolic + numeric duality:** the same expressions can be simplified or differentiated symbolically, or executed numerically.
* **Scientific semantics:** type system supports physical units and dimensions.
* **LLVM-based codegen:** efficient native output via BIR → LLVM IR.
* **Reference implementation:** a complete example of how to design and deploy a new DSL on BUCLE.

---

## 🧠 Why BUCLE + BUCHAR stand out

1. **Grammar-driven compiler synthesis** — entire front-ends are generated from declarative grammars and assembler recipes.
2. **Unified symbolic ↔ numeric computation** — analytic and numerical reasoning share the same compilation pipeline.
3. **Physics-aware IR** — BIR carries units, dimensions, and semantic metadata.
4. **Executable AST semantics** — ASTs can be interpreted or partially executed before compilation.
5. **Multi-language chassis** — any grammar can become a full language on the same framework.

---

## 🧭 Vision

> **BUCLE** — the language-creation platform for computational science.
> **BUCHAR** — its flagship language for modeling the physical world.

Together they unite

* declarative language design,
* symbolic algebra,
* high-performance computation, and
* LLVM’s industrial-grade backend

into one coherent, reproducible toolchain.

---

## 💬 Tagline

> **BUCLE** — Build languages declaratively.
> **BUCHAR** — Model the world analytically.
> *Together, they turn mathematical structure into executable code.*

---

Would you like me to add a short **“How to build and run”** section next (with example `cmake` / `clang++` commands and expected output), or keep the README purely conceptual?
