# AST Assembler Engine — Concepts & Design

**Purpose.** The AST Assembler Engine is a tiny, assembler-like interpreter used to wire up AST nodes using a 3‑register, stack-based “AST Computer.” It parses a semicolon‑delimited script and dispatches well‑defined opcodes to the computer.

## Responsibilities

* Parse a script string into instructions (split by `;`, trim whitespace).
* Validate opcode syntax and arguments.
* Dispatch to `ASTComputer` primitives (`create`, `push`, `pop`, `setField`, `setNode`).
* Resolve **placeholders** for `SETA/SETB/SETC` (`#`, `$`) via user‑provided resolvers or static values.
* Produce clear runtime errors (unknown opcode, bad register, empty stack/register, unset placeholder, etc.).

## Non‑Responsibilities

* Owning AST nodes (that’s the computer’s job).
* Knowing node schemas (fields/types). Engine simply forwards field names and values.

## Instruction Set (v0.2)

* `CREATE R?, TypeName;`
* `PUSH R?;`
* `POP R?;`
* `SETA Field, Value;` / `SETB …;` / `SETC …;` (string assignment only)
* `SETNODEA Field, Rsrc;` / `SETNODEB …;` / `SETNODEC …;` (move child node into a field)

### Placeholders in `SETx`

* Unquoted `#`, `$`, and `@` are **placeholders**.

  * Engine resolves them via callbacks: `bindHashResolver`, `bindDollarResolver`, and , `bindAtResolver`.
  * If callbacks are absent/return empty, engine falls back to static values: `setPlaceholderHash`, `setPlaceholderDollar`, `setPlaceholderAt`.
  * If still unset → throws.
* Quoted `"#"` / `"$"` / `"@"` are **literals**, not placeholders.

## Grammar (informal)

``` bnf
Script  := { Stmt ';' }
Stmt    := Create | Push | Pop | SetStr | SetNode
Create  := 'CREATE' Reg ',' TypeName
Push    := 'PUSH' Reg
Pop     := 'POP' Reg
SetStr  := ('SETA'|'SETB'|'SETC') Field ',' (Quoted|Bare|'#'|'$')
SetNode := ('SETNODEA'|'SETNODEB'|'SETNODEC') Field ',' Reg
Reg     := 'RA'|'RB'|'RC'
```

## Error Handling

* All errors include the offending instruction text.
* Typical checks: bad/unknown opcode; malformed arg list; bad register; empty source/dest; unknown node type; placeholder unset.

## Extensibility

* Add new opcodes by expanding the dispatch in `executeInstruction`.
* Keep engine **stateless** beyond resolver/static placeholder bindings.
* Consider adding a prepass if you later need labels/jumps.

## Interop with Case‑Insensitive Fields

Field lookup is case‑insensitive (canonicalized to lowercase). The engine forwards whatever casing it receives; the kernel normalizes.
