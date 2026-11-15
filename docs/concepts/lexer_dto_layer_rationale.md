<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Lexer DTO Layer – Rationale & Design

**Scope:** Lexer Specs import/export and persistence boundary
**Audience:** contributors
**Status:** stable

## What is a DTO here?

A **DTO (Data Transfer Object)** is a small, schema‑shaped struct we use only for **moving data across boundaries** (files → program, program → files). For Lexer Specs, the DTO mirrors our INI schema exactly and nothing more.

* File‑facing shape: `LexerSpecsDTO`, `TerminalDTO`, `DelimiterDTO`
* Code‑facing shape: `LexerSpec`, `TerminalDef`, `DelimiterDef` (rich internal types)
* Adapters: `dtoFromLexerSpec(...)` and `dtoToLexerSpec(...)`

## Why a DTO layer

1. **Decouple persistence from internals**
   Internal structs evolve (new fields, caches, enums) without breaking the file format. Only the adapters change.

2. **Stable on‑disk contract**
   The INI schema is simple and explicit (1‑based sections, explicit `*Count`). The DTO keeps a strict 1↔1 mapping to it.

3. **Back/forward compatibility**
   We can accept newer files (ignore unknown keys) and still write our current, canonical shape.

4. **Testability**
   You can unit‑test INI ↔ DTO round‑trips without touching the lexer engine. Example: `example_lexer_specs_ini_roundtrip`.

5. **Security & safety**
   Only whitelisted fields cross the boundary. No accidental serialization of internal members.

## The types (abridged)

```cpp
// include/buchar/lexer/lexer_specs_ini.hpp
struct TerminalDTO { std::string spelling; int id; std::string name; bool caseSensitive; bool isKeyword; };
struct DelimiterDTO { std::string open, close; int id; bool allowNesting, allowEscapes, includeDelims, isComment, singleLine; };
struct LexerSpecsDTO {
  std::optional<std::string> name, description;
  bool identifiersCaseSensitive, skipCommentsToWhitespace, handleDirectives;
  std::vector<TerminalDTO>  terminals;
  std::vector<DelimiterDTO> delimiters;
  std::vector<std::string>  includePaths;
};
```

## Boundary adapters

```cpp
// DTO <-> internal
bool dtoFromLexerSpec(const LexerSpec& in, LexerSpecsDTO& out);
bool dtoToLexerSpec  (const LexerSpecsDTO& in, LexerSpec& out);
```

Adapters normalize, validate, and can provide defaults. If we add a new internal field later, the adapters decide how (or if) it maps to the file.

## INI I/O

```cpp
bool readLexerSpecsIni (const std::string& filename, LexerSpecsDTO& out, std::string* err=nullptr);
bool writeLexerSpecsIni(const std::string& filename, const LexerSpecsDTO& spec, std::string* err=nullptr);
```

* Writer quotes only when needed; reader unquotes & trims correctly.
* Counts drive how many numbered sections are read/written.

## Evolution strategy

* Add new keys as **optional** in the DTO; default them in adapters.
* Never silently change meaning of an existing key.
* If necessary, introduce a `SchemaVersion` and support multiple versions in adapters.

## Common pitfalls

* **Lifetime:** DTO strings are owned by the DTO (safe). `TokenNameIndex` uses `string_view` into **internal** `LexerSpec` strings (cache lifetime must not outlive the spec).
* **IDs:** Ensure `TokenId` uniqueness. Adapters should detect conflicting IDs.
* **Either/or fields:** e.g., literal vs regex (if introduced later) — validate in `dtoToLexerSpec`.

## Minimal example

```cpp
LexerSpec spec = makeSyntaxSpec();
LexerSpecsDTO dto;
dtoFromLexerSpec(spec, dto);
writeLexerSpecsIni("syntax_export.ini", dto);

LexerSpecsDTO dto2;
readLexerSpecsIni("syntax_export.ini", dto2);
LexerSpec spec2; dtoToLexerSpec(dto2, spec2);
```

## When **not** to use DTOs

* In‑memory flows inside the lexer/parser pipeline.
* Performance‑critical paths (DTOs are for I/O boundaries, not hot loops).

## Summary

The DTO layer gives us a **stable, testable, and evolvable** persistence seam. It lets the on‑disk format remain simple and predictable while the compiler internals stay free to grow.
