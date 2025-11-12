# Lowering from AST to Executable File

**BUCLE’s Unified Compilation Pipeline**  
*(as demonstrated on the Pascalli language implementation)*

---

## 1. Overview

Lowering is the stage that transforms a **language-specific Abstract Syntax Tree (AST)** into an **executable machine-level program**.  
In BUCLE, this transformation proceeds through **three conceptual layers**:

``` batch

AST (language-specific)
↓
BIR — BUCLE Intermediate Representation
↓
LLVM IR
↓
Executable (.exe, .out)

````

Each layer progressively reduces abstraction while preserving semantics:

- **AST** expresses program structure in the original language (e.g. Pascalli).
- **BIR** expresses control flow and data flow in a language-neutral, SSA-like IR.
- **LLVM IR** is a well-optimized, portable, backend-ready representation.
- **Executable** is native machine code, produced by LLVM’s code generator and linker.

---

## 2. Components of the Lowering Pipeline

| Stage | Component | Namespace | Responsibility |
|-------|------------|------------|----------------|
| **AST → BIR** | `BirLowererVisitor` | `bucle::langs::<lang>::lowering` | Walks the AST and emits BIR instructions. |
| **BIR Verification & Passes** | `bucle::bir::Verifier`, `bucle::passes::*` | `bucle::bir`, `bucle::passes` | Ensures correctness and performs IR-level optimizations. |
| **BIR → LLVM IR** | `bucle::lowering::BIRToLLVMEmitter` | `bucle::lowering` | Generates LLVM IR module and functions. |
| **LLVM CodeGen** | `bucle::llvmutil::Pipeline` | `bucle::llvmutil` | Compiles LLVM IR into object code and links to an executable. |

The **language-specific lowering** (AST → BIR) is implemented once per frontend language (Pascalli, Buchar, etc.), while the remaining stages are shared across all.

---

## 3. The AST → BIR Lowering Phase

### 3.1. Visitors and Double Dispatch

BUCLE employs a **visitor-based lowering mechanism** using double dispatch.

Each AST node implements:

```cpp
void accept(::bucle::ast::IAstVisitor& v) const override;
````

Pascalli nodes redefine it via a macro:

```cpp
PASCALLI_ACCEPT()
```

which routes the call to the typed visitor interface:

```cpp
struct IPascalliVisitor : ::bucle::ast::IAstVisitor {
    virtual void visit(const NumberASTNode&) = 0;
    virtual void visit(const BinaryOperatorASTNode&) = 0;
    ...
};
```

The **`BirLowererVisitor`** then derives from a default implementation (`DefaultPascalliVisitor`) and overrides only the relevant node handlers:

```cpp
class BirLowererVisitor final : public DefaultPascalliVisitor {
  Context& C;
public:
  explicit BirLowererVisitor(Context& c) : C(c) {}

  void visit(const NumberASTNode& n) override {
      C.val[&n] = C.B.const_i64(static_cast<long long>(n.get_value()));
  }

  void visit(const BinaryOperatorASTNode& n) override {
      auto L = C.val[n.get_LHS()];
      auto R = C.val[n.get_RHS()];
      C.val[&n] = C.B.add_i64(L, R);
  }

  void visit(const ProcedureCallStatementASTNode& n) override {
      if (n.get_CALLEE()->get_identifier() == "writeln") {
          auto* fn = C.hooks.ensure_writeln_i64(C.B);
          C.B.call(*fn, {C.val[n.firstArgument()]}, C.B.typeVoid());
      }
  }
};
```

Each `visit()` translates a node to equivalent BIR instructions using a helper **`Builder`** embedded in the lowering context.

---

## 4. Registration and Initialization

To keep modularity, **each language controls its own lowering registration** through a *control panel* translation unit.

Example (`pascalli_control_panel.cpp`):

```cpp
static void register_pascalli_language() {
  bucle::passes::register_basic_ast_passes();
  bucle::lowering::registerAstToBirLowerer("pascalli", &lower_pascalli_ast_to_bir);
  bucle::passes::registerDefaultAstPassPlan("pascalli", {"collect-decls", "wire-uses"});
}
BUCLE_REGISTER_LANGUAGE_INIT("pascalli", register_pascalli_language);
```

When the CLI (e.g. `bucle compile --language=pascalli`) runs:

1. It calls `initLanguage("pascalli")`.
2. The `pascalli_control_panel` function registers all passes and the lowering entrypoint.
3. The runtime registry then knows how to transform Pascalli ASTs into BIR.

---

## 5. From BIR to LLVM IR

Once BIR is produced, the common BUCLE backend takes over.

- **`bucle::lowering::emitLLVMFromBIR()`** walks the verified BIR module.
- Each `BIR::Instruction` type maps to an LLVM IR builder call.
- LLVM’s JIT or static code generator produces platform binaries.

Example:

```cpp
define i32 @main() {
entry:
  call void @writeln_i64(i64 42)
  ret i32 0
}
```

---

## 6. Emitting the Executable

BUCLE uses **LLVM’s LLD linker** via `bucle::llvmutil::Pipeline`:

```cpp
bucle::llvmutil::Pipeline P;
P.addModule(module);
P.linkToExecutable("out/ir/pascalli_test.exe");
```

This stage links standard libraries and emits a fully executable file.

---

## 7. Putting It All Together

| Stage             | Function / Class                                      | Role                          |
| ----------------- | ----------------------------------------------------- | ----------------------------- |
| AST creation      | `CodeParser`                                          | Parses source → AST.          |
| AST → BIR         | `lower_pascalli_ast_to_bir()` → `BirLowererVisitor`   | Language-specific lowering.   |
| Verify + optimize | `bucle::bir::Verifier` / `bucle::passes::PassManager` | Ensures semantic consistency. |
| BIR → LLVM IR     | `bucle::lowering::BIRToLLVMEmitter`                   | Shared lowering backend.      |
| Link & emit       | `bucle::llvmutil::Pipeline`                           | Generates `.exe` file.        |

---

## 8. Extending the Lowerer

To extend lowering for new AST nodes:

1. Declare the node in the typed visitor interface (`visitor_api.hpp`).
2. Add `PASCALLI_ACCEPT()` in the node class.
3. Implement a new `visit()` method in `BirLowererVisitor`.
4. Verify the generated BIR with `--verify` flag or by printing it.

Example — adding a new arithmetic node:

```cpp
void BirLowererVisitor::visit(const NegateASTNode& n) {
    auto val = C.val[n.get_OPERAND()];
    auto zero = C.B.const_i64(0);
    C.val[&n] = C.B.sub_i64(zero, val);
}
```

---

## 9. Debugging and Inspection

- **Print AST:**
  `bucle parse --language=pascalli file.pas --print-ast`
- **Print BIR:**
  `bucle compile --language=pascalli file.pas --print-bir`
- **Inspect LLVM IR:**
  `bucle compile --emit-llvm file.pas`
- **Verify Pass Execution:**
  `--verbose` flag logs each pass and lowering stage.

---

## 10. Key Design Advantages

- **Language modularity:** Each language registers its own lowering, passes, and hooks.
- **Runtime extensibility:** New frontends can plug into the same backend.
- **Visitor indirection:** No dependency between core AST and per-language lowerers.
- **LLVM compatibility:** Leverages mature optimization and code generation pipelines.

---
