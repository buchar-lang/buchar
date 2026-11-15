<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE INI Utility & Lexer Specs INI – API & Format

**Status:** draft • **Audience:** contributors • **Stability:** stable surface, internals may evolve

## What this is

* A tiny INI module used across BUCLE for simple config I/O.
* A concrete INI schema for **lexer specs** (import/export) with 1↔1 round‑trip guarantees.

---

## 1) INI module (`bucle::util::Ini`)

**Header:** `include/bucle/util/ini_wrapper.hpp`
**Impl:** `src/util/ini_wrapper.cpp`

### File format rules

* Sections: `[SectionName]`. Empty section name allowed (top-level, rare).
* Keys: `key=value` pairs, one per line.
* Comments: `;` or `#`, ignored unless **inside** quotes.
* Whitespace around keys/values is trimmed (unless value is quoted).
* Quoted values: `"..."`; internal quotes escaped as `\"`.
* UTF‑8 with optional BOM (BOM is stripped if present on the first line).
* Section and key **insertion order is preserved** on write for deterministic diffs.

### API surface

```cpp
namespace bucle::util {
  class Ini {
  public:
    struct Entry { std::string key, value; };
    struct Section { std::string name; std::vector<Entry> items; };

    bool loadFromFile(const std::string& path, std::string* err=nullptr);
    bool saveToFile(const std::string& path, std::string* err=nullptr) const;

    bool hasSection(std::string_view sec) const;
    Section& addOrGetSection(std::string name);
    const Section* findSection(std::string_view sec) const;
    Section*       findSection(std::string_view sec);

    std::optional<std::string> get(std::string_view sec, std::string_view key) const;
    void set(std::string_view sec, std::string_view key, std::string value);

    // typed helpers
    bool   getBool (std::string_view sec, std::string_view key, bool def=false) const;
    int    getInt  (std::string_view sec, std::string_view key, int def=0) const;
    size_t getSize (std::string_view sec, std::string_view key, size_t def=0) const;
    void   setBool (std::string_view sec, std::string_view key, bool v);
    void   setInt  (std::string_view sec, std::string_view key, int v);
    void   setSize (std::string_view sec, std::string_view key, size_t v);

    const std::vector<Section>& sections() const;
    void clear();
  };
}
```

### Usage example

```cpp
Ini ini;
std::string err;
if (!ini.loadFromFile("spec.ini", &err)) throw std::runtime_error(err);

bool cs = ini.getBool("LexerSpecs", "IdentifiersCaseSensitive", false);
ini.setBool("LexerSpecs", "HandleDirectives", true);
ini.saveToFile("out.ini", &err);
```

---

## 2) Lexer Specs INI schema

**DTO header:** `include/bucle/compiler/frontend/lexer/lexer_specs_ini.hpp`
**DTO impl:** `src/compiler/frontend/lexer/lexer_specs_ini.cpp`

### High‑level structure

```ini
[LexerSpecs]
Name=<optional>
Description=<optional>
IdentifiersCaseSensitive=0|1
SkipCommentsToWhitespace=0|1
HandleDirectives=0|1
TerminalsCount=<N>
DelimitersCount=<M>
IncludePathsCount=<K>

[Terminal.1]
Spelling=
id=0
name=TK_INVALID
caseSensitive=1
isKeyword=0
...

[Delimiter.1]
open="
close="
id=1500
allowNesting=0
allowEscapes=0
includeDelims=0
isComment=0
singleLine=0
...

[IncludePath.1]
path=buchar/grammar/includes_shared
```

* Indexing is **1‑based** for `Terminal.i`, `Delimiter.i`, `IncludePath.i`.
* The `*Count` fields control how many numbered sections are read/written.
* Strings are quoted **only if necessary**; writer escapes `"`, reader unescapes.

### Code API for schema I/O

```cpp
namespace bucle::lex {
  struct LexerSpecsDTO { /* name/description + flags + vectors */ };

  // INI <-> DTO
  bool readLexerSpecsIni (const std::string& path, LexerSpecsDTO& out, std::string* err=nullptr);
  bool writeLexerSpecsIni(const std::string& path, const LexerSpecsDTO& spec, std::string* err=nullptr);

  // DTO <-> internal types (LexerSpec, TerminalDef, DelimiterDef)
  bool dtoFromLexerSpec(const LexerSpec& in, LexerSpecsDTO& out);
  bool dtoToLexerSpec  (const LexerSpecsDTO& in, LexerSpec& out);
}
```

### Round‑trip guarantees

* `read` → `write` → `read` preserves values and ordering produced by the writer.
* Counts govern presence of numbered sections; missing sections default to empty/false/0.
* Unknown keys are ignored (forward compatibility room).

### Example (minimal spec)

```ini
[LexerSpecs]
IdentifiersCaseSensitive=0
SkipCommentsToWhitespace=1
HandleDirectives=1
TerminalsCount=2
DelimitersCount=1
IncludePathsCount=1

[Terminal.1]
Spelling=+
id=2000
name=TK_PLUS
caseSensitive=1
isKeyword=0

[Terminal.2]
Spelling=mod
id=2001
name=TK_MOD
caseSensitive=0
isKeyword=1

[Delimiter.1]
open="
close="
id=2100
allowNesting=0
allowEscapes=0
includeDelims=0
isComment=0
singleLine=0

[IncludePath.1]
path=buchar/grammar/includes_shared
```

---

## 3) Testing & tips

* Use the example app: `example_lexer_specs_ini_roundtrip` to validate and normalize INIs.
* In CLI: `buchar lex --lexer ini:spec.ini --export-ini normalized.ini input.txt`.
* Prefer **TOML** for complex future configs, but INI is intentionally kept simple here.
