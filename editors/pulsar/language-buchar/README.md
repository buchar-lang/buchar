<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: MIT -->

# BUCHAR language package for Pulsar

This package gives Pulsar BUCHAR highlighting and automatic `.bu` / `.buex`
file detection. Its grammar is the existing BUCHAR TextMate JSON used by the
VS Code and VSCodium package; `grammars/buchar.json` is a copy of that
grammar, so the two consumers cannot diverge. It highlights the `char` type and
`chr` builtin, and assigns character literals a dedicated TextMate scope.

Link the package from its own directory - in a BUCHAR installation,
`editors\pulsar\language-buchar`:

```powershell
Push-Location <this directory>
pulsar -p link
Pop-Location
```

Reload Pulsar and open any `.bu` file. Remove the link by running
`pulsar -p unlink` from the same directory.

In the BUCHAR source this directory has no `grammars/` yet: the package is
assembled from it by the build that `docs/editors/buchar.md` describes there.

Pulsar 1.132 or newer is the validated baseline. The package contains no code,
dependencies, network access, snippets, or build integration.
