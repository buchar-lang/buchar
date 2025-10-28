# BUCHAR + BUCLE

**BUCLE** — **B**UCLE’s **U**nified **C**hassis for **L**anguage **E**ngineering  
**BUCHAR** — **B**UCHAR’s **U**niversal **C**omputational **H**ammer for **A**nalysis and **R**esearch — a compact, physics-friendly **programming language** built on BUCLE

> 🔨 **Buchar is the hammer** that cracks your problems.  
> 🛞 **BUCLE is the wheel** (the unified chassis) that keeps everything moving.

BUCLE is a grammar-first toolkit that turns `.bgsyn` rules into dynamic parsers, ASTs, and generated C++ front-ends (LLVM-ready).  
Buchar is a real language living on that chassis—your reference implementation and demo of what BUCLE can do in practice.

## What each piece does

### BUCLE — the unified chassis

- **Grammar → Parser on rails:** write `.bgsyn`, run, iterate, then generate optimized C++ parsers.
- **AST Assembler + Computer:** register-style scripts (RA/RB/RC) to build/wire ASTs deterministically.
- **Dual-mode workflow:** fast dynamic parsing during design; hard-coded builds for shipping.
- **LLVM-friendly:** clean CMake/Clang integration and IR/AST hooks.
- **Observability:** structured logging of lexer feed, registers, and stack while you develop.

### Buchar — the hammer

- **A focused language** (numerical/physical modeling first) that ships on BUCLE.
- **Dogfooding ground:** exercises the full toolchain—grammar authoring, AST assembly, codegen.
- **Reference patterns:** idiomatic `.bgsyn` files, AST node sets, and end-to-end pipelines to copy for new DSLs.

## Why both—together

- **Clarity:** BUCLE is the reusable engine; Buchar is the concrete car you can drive today.  
- **Velocity:** prototype your next DSL the way Buchar does—swap grammar and node sets, keep the chassis.  
- **Confidence:** if it runs in Buchar, the chassis is sound.

## Monorepo layout (suggested)
