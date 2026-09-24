<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: MIT -->

# BUCHAR Language

Editing support for BUCHAR **`.bu`** source files and Symbolic VM **`.buex`**
expression modules: syntax highlighting, snippets, compiler tasks,
source-located diagnostics, run and formatting commands.

## Runtime and compile-time colour model

BUCHAR has two visibly different code systems, and this extension gives each a
different family of TextMate scopes:

| Source construct | Meaning | Primary TextMate scope |
| --- | --- | --- |
| `def f(...)` | Runtime function declaration | `entity.name.function.buchar` |
| `expr f(...) = ...;` | Compile-time symbolic declaration | `entity.name.function.preprocessor.symbolic.buchar` |
| `derive D(...) -> (...)` | Compile-time symbolic recipe | `entity.name.function.preprocessor.symbolic.buchar` |
| `@d[x](f)` | Compile-time Symbolic VM operator | `support.function.builtin.symbolic.buchar` |
| `{x, y}` | Compile-time symbolic listing | `punctuation.section.listing.*.symbolic.buchar` |
| `@` | Symbolic VM sigil | `punctuation.definition.function.symbolic.buchar` |
| `print(...)` | Runtime builtin call | `support.function.builtin.buchar` |

The distinction is structural. The grammar accepts one generic Symbolic VM
form, `@name[parameters](operands)`, so every operator keeps the symbolic colour
without duplicating the compiler's operator table in this extension. The
compiler remains responsible for deciding whether a name is a recognised
operator and whether its parameters and operands are valid.

Current Symbolic VM names include `d`, `integrate`, `limit`, `series`, `solve`,
`simplify`, `expand`, `factor`, `canonical`, `collect`, `coefficient`,
`numerator`, `denominator`, `together`, `substitute`, `replace`, `select`,
`table`, `sum`, `product`, `part`, `length`, `init`, `text`, `latex`,
`dimcheck`, `snapshot`, `save`, `load`, and `log`. The reserved `units` and
`dimension` names are recognised but not implemented.

Most VS Code themes already render the standard function, preprocessor, and
support-function scopes differently. For stronger and predictable contrast,
add this optional palette to user settings:

```json
"editor.tokenColorCustomizations": {
  "textMateRules": [
    {
      "scope": "keyword.control.directive.symbolic.buchar",
      "settings": { "foreground": "#C586C0", "fontStyle": "bold" }
    },
    {
      "scope": "entity.name.function.preprocessor.symbolic.buchar",
      "settings": { "foreground": "#DCDCAA", "fontStyle": "italic" }
    },
    {
      "scope": [
        "punctuation.definition.function.symbolic.buchar",
        "support.function.builtin.symbolic.buchar"
      ],
      "settings": { "foreground": "#4EC9B0", "fontStyle": "bold" }
    }
  ]
}
```

## Supported syntax

- Nested `/* ... */` block comments and `#` line comments
- Double-quoted strings, single-quoted character literals, numeric literals,
  booleans, and builtin constants, including `pi`, `e`, `I`, I/O statuses, and
  direct-solver policies
- Runtime declarations, function names, type names, dotted module/import paths,
  dimensions, and units
- Named `enum[...]` declarations, enum members, and `ord`/`pred`/`succ` calls
- Dedicated `expr` and `derive` names, formals, and grouped `expr {...}` targets
- Generic Symbolic VM `@name` operators, including future operator names
- Symbolic `{...}` listings, visibly distinct from runtime `[...]` array literals
- Primitive, collection, quantity, reference, function, and resource types,
  including `complex`, `char`, `variant`, `assoc`, `file`, `binwriter`,
  `binreader`, `textwriter`, and `textreader`
- Variant inspection through `is`, checked projection through `as`, and
  `case type T name:` match arms
- Runtime builtins, user calls, member calls, and properties, including
  keyword-shaped quantity specifiers such as `.dim` and `.view[unit]`
- Current operators, `;` statement terminators, and `::` block terminators
- The `><` infix outer product and its equivalent `outer(left, right)` builtin
- Snippets for fixed-width integer conversion, complex and variant values,
  associative containers, and binary or text record streams
- Parenthesis, bracket, and listing-brace pairing plus BUCHAR block indentation

## Compiler integration

Open a BUCHAR file and use **Tasks: Run Task** to choose:

- **BUCHAR: Compile active file (LLVM IR)**
- **BUCHAR: Build active file executable**
- **BUCHAR: Run active file**

Compile artifacts go under `out/buchar` in the workspace. Compiler diagnostics
appear in the Problems panel at their source line and column. The editor-title
play button and **Ctrl+F5** (**Cmd+F5** on macOS) run the active file and stream
its output to the **BUCHAR** output channel.

**Format Document** invokes `buchar fmt` on a temporary copy of the current
buffer, asks `buchar parse` to validate the result, and only then applies the
edit. The extension never implements BUCHAR syntax or semantics itself; every
compile, run, diagnostic and format decision comes from the compiler.

The extension finds the compiler in this order:

1. the `buchar.path` setting;
2. `buchar.exe` (`buchar` outside Windows) on `PATH`;
3. `%LOCALAPPDATA%\Programs\Buchar\buchar.exe`, the default Windows install.

If none exists, the error names the locations searched. Set an explicit path
in workspace or user settings when the compiler is elsewhere:

```json
"buchar.path": "C:\\tools\\Buchar\\buchar.exe"
```

The task provider removes the need for a workspace file. For a portable,
declarative `.vscode/tasks.json` instead, use the following template. It expects
`buchar` on `PATH`; replace each `command` with an absolute path otherwise.

```json
{
  "version": "2.0.0",
  "tasks": [
    {
      "label": "BUCHAR: Compile current file",
      "type": "process",
      "command": "buchar",
      "args": ["compile", "--emit", "ll", "-o", "${workspaceFolder}/out/buchar", "${file}"],
      "problemMatcher": "$buchar",
      "group": "build"
    },
    {
      "label": "BUCHAR: Build current executable",
      "type": "process",
      "command": "buchar",
      "args": ["compile", "--emit", "exe", "-o", "${workspaceFolder}/out/buchar", "${file}"],
      "problemMatcher": "$buchar",
      "group": "build"
    },
    {
      "label": "BUCHAR: Run current file",
      "type": "process",
      "command": "buchar",
      "args": ["run", "${file}"],
      "problemMatcher": "$buchar"
    }
  ]
}
```

Diagnostics are produced when a task or command invokes the compiler. This
version does not run a language server or diagnose while typing.

## Install

Install the prepared package from this directory:

```powershell
codium --install-extension buchar-language-bu-0.9.0.vsix --force
```

The repository-level
`src/scripts/windows/editors/vscode/install_to_vsc.ps1` performs that command
for VS Code or VSCodium and can keep validation in isolated profile and
extension directories.

## Develop and package

1. Open this folder in VS Code.
2. Press **F5** to launch the Extension Development Host.
3. Open `examples/example.bu`. Use **Developer: Inspect Editor Tokens and
   Scopes** for highlighting, and configure `buchar.path` to exercise the
   tasks, run command and formatter.

Create the installation package with:

```powershell
vsce package --allow-missing-repository --no-rewrite-relative-links --out buchar-language-bu-0.9.0.vsix
```
