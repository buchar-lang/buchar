<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Getting started with bglab

`bglab`, the BUCLE Grammar Lab, reads a grammar and a program written in the
language the grammar describes. It says whether the program is well formed,
and when the grammar says which nodes to build, it draws the program's syntax
tree - as text, as data, or as a picture for a slide or a handout. It also
reports where a grammar is not LL(1), and checks a tree against a schema of
what the tree may hold.

It is for writing a grammar and watching it work: in a course on compilers or
formal languages, or before a grammar becomes the front end of a compiler. It
is one small program that needs nothing else installed.

---

## Install it

`bglab` is a download of its own:

* `bglab-<version>-win-x64-setup.exe`, an installer that needs no
  administrator rights. It installs to `%LOCALAPPDATA%\Programs\BUCLE\bglab`,
  and offers to put `bglab` on your `PATH` and, when Visual Studio Code is
  installed, to add the grammar extension to it.
* `bglab-<version>-win-x64.zip`, the same folder to unpack anywhere.

Either way the folder holds:

| Path | What it is |
| --- | --- |
| `bglab.exe` | the tool |
| `docs\` | this documentation: open `docs\index.html` |
| `examples\bglab\` | ten starter grammars, each with a program and what `bglab` draws from them |
| `editors\` | the VS Code extension for `.bg` grammars, when it was installed |
| `licenses\` | the licences and notices that cover `bglab` |

Check that it runs:

```text
bglab version
```

It prints its version and build. Without the `PATH` entry, run it by its full
path, or from the installation folder.

---

## A first tree

Save these two files in an empty folder:

`greet.bg`:

```text
<start> = <greeting> ;

<greeting> =
    'hello' $ : {
        CREATE RA Greeting;
        SETA NAME $;
        PUSH RA
    }
    ';'
    ;
```

`greet.txt`:

```text
hello world;
```

and run `bglab` in that folder:

```text
$ bglab parse greet.bg greet.txt
Greeting  TK_IDENTIFIER  1:7
└─ name = "world"
```

The grammar describes a greeting - the word `hello`, a name, a semicolon - and
its instructions build one `Greeting` node holding the name. To see it as a
picture, write the `html` view to a file and open it in a browser:

```text
bglab parse greet.bg greet.txt --tree html -o greet.html
```

[Learn grammars with `bglab`](../../howto/learn_grammars_with_bglab.md)
explains every line of this grammar, and goes on to precedence, lists and
LL(1).

---

## The starters

The starters are grammars to read, run and change, from arithmetic to a small
whole language; [their pages](../starters/01_arithmetic.md) walk through each.
The installed copy is for reading. To change one, copy the folder somewhere
you can write first; in PowerShell:

```powershell
Copy-Item -Recurse "$env:LOCALAPPDATA\Programs\BUCLE\bglab\examples\bglab" "$HOME\bglab-starters"
cd "$HOME\bglab-starters\01_arithmetic"
bglab parse arithmetic.bg input.txt
```

Everything in a starter's `results` folder may be reused under CC-BY-4.0, so a
tree picture can go into a slide with attribution.

---

## The VS Code extension

The *BUCLE Grammar (BG)* extension highlights `.bg` grammars and shows the
tree of the grammar you are editing beside it, drawn again each time you save.
The installer adds it when you tick its box. To add it yourself, or from the
zip:

```powershell
code --install-extension "$env:LOCALAPPDATA\Programs\BUCLE\bglab\editors\bucle-grammar-bg-<version>.vsix"
```

with the folder you installed or unpacked to, and the version the `editors`
folder holds. Then open a starter's grammar and press *Show Parse Tree* above
it. Each starter names its program in a comment the extension reads:

```text
// bglab-sample: input.txt
```

The extension finds `bglab` on your `PATH` or in the installer's folder; the
`bglab.path` setting names any other copy.

---

## Where next

* [Learn grammars with `bglab`](../../howto/learn_grammars_with_bglab.md) - a first grammar, building a tree, reading it, LL(1)
* [Grammar patterns](grammar_patterns.md) - the shapes a grammar takes again and again
* [When bglab refuses](when_bglab_refuses.md) - every message and its repair
* [`bglab` command reference](../../cli/bglab.md) - every command, option and exit code
