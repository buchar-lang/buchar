<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: MIT -->

# BUCHAR language package for Pulsar

This package gives Pulsar BUCHAR highlighting and automatic `.bu` / `.buex`
file detection. Its grammar is the existing BUCHAR TextMate JSON used by the
VS Code and VSCodium package; the build script copies that grammar into the
native Pulsar `grammars/` directory so the two consumers cannot diverge.
It highlights the `char` type and `chr` builtin, and assigns character literals
a dedicated TextMate scope.

Build and link the assembled package from the repository root:

```powershell
powershell -ExecutionPolicy Bypass -File src/scripts/windows/editors/pulsar/build_package.ps1
Push-Location out/editors/pulsar/language-buchar
pulsar -p link
Pop-Location
```

Reload Pulsar and open `editors/buchar/fixtures/lexical.bu`. Remove the link by
running `pulsar -p unlink` from the assembled package directory.

Pulsar 1.132 or newer is the validated baseline. The package contains no code,
dependencies, network access, snippets, or build integration.
