<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Live Repository Inventory

Do not publish copied test counts, highest test numbers, AST-node counts, pass
counts, hook counts, or opcode counts. Query the harness tree or canonical JSON.
Historical phase-log validation records may retain dated run totals; they
are evidence for that phase, not the live inventory.

## Harness cases

Set the suite root and main filename, then run:

```powershell
$caseRoot = (Resolve-Path -LiteralPath 'tests/buchar/cases/compile').Path
$mainFile = 'main.bu'
$allCases = @(Get-ChildItem -LiteralPath $caseRoot -Recurse -Filter $mainFile |
  Where-Object { $_.DirectoryName -notmatch '[\\/][^\\/]*_mismatch[^\\/]*($|[\\/])' })
$activeCases = @($allCases | Where-Object {
  -not (Test-Path -LiteralPath (Join-Path $_.DirectoryName 'harness.skip'))
})
[pscustomobject]@{
  total = $allCases.Count
  active = $activeCases.Count
  skipped = $allCases.Count - $activeCases.Count
}
```

Other suites:

| Suite | `$caseRoot` | `$mainFile` |
| --- | --- | --- |
| PASCALLI frontend | `tests/pascalli/cases/frontend` | `main.pas` |
| PASCALLI compile | `tests/pascalli/cases/compile` | `main.pas` |
| BUBAS frontend | `tests/bubas/cases/frontend` | `main.bas` |
| BUBAS compile | `tests/bubas/cases/compile` | `main.bas` |
| BUCHAR compile | `tests/buchar/cases/compile` | `main.bu` |
| BUCHAR frontend | `tests/buchar/cases/frontend` | `main.bu` |

Classify active cases with harness precedence:

```powershell
$classifiedCases = foreach ($case in $activeCases) {
  $casePath = $case.DirectoryName
  $className = if (
    (Test-Path -LiteralPath (Join-Path $casePath 'expect_error')) -or
    (Test-Path -LiteralPath (Join-Path $casePath 'expected.error.txt'))
  ) {
    'compile_error'
  } elseif (
    Test-Path -LiteralPath (Join-Path $casePath 'expect_runtime_error')
  ) {
    'runtime_error'
  } elseif (Test-Path -LiteralPath (Join-Path $casePath 'compile_only')) {
    'compile_only'
  } elseif (Test-Path -LiteralPath (
    Join-Path $casePath 'expected.stdout.txt'
  )) {
    'stdout'
  } else {
    'unclassified'
  }
  [pscustomobject]@{ case = $case.Directory.Name; class = $className }
}
$classifiedCases | Group-Object class | Sort-Object Name |
  Select-Object Name, Count
```

Harness code owns precedence. List every control marker:

```powershell
Get-ChildItem -LiteralPath $caseRoot -Recurse -File |
  Where-Object { $_.Name -in @(
    'harness.skip', 'compile_only', 'expect_error', 'expect_runtime_error',
    'expect_heap_balance'
  ) } |
  Select-Object Name, DirectoryName
```

For numbered suites, obtain the live high-water mark and next number:

```powershell
$numberedCases = @($allCases | ForEach-Object {
  if ($_.Directory.Name -match '^t(\d+)(?:_|$)') {
    [pscustomobject]@{ number = [int]$Matches[1]; name = $_.Directory.Name }
  }
})
$latestCase = $numberedCases | Sort-Object number, name -Descending |
  Select-Object -First 1
$latestCase
"next=t$($latestCase.number + 1)"
```

Discover feature coverage by content and case name, not by a copied numeric
range:

```powershell
rg -n -F -- '<source spelling or diagnostic>' tests/<lang> languages/<lang>
Get-ChildItem -LiteralPath 'tests/<lang>' -Recurse -Directory |
  Where-Object Name -Like '*<feature>*' |
  Select-Object -ExpandProperty FullName
```

Harness discovery code remains authoritative:

```powershell
rg -n "def discover_cases|harness.skip|compile_only|expected\\." `
  tests/harness/bucle_harness --glob '*.py'
```

## Canonical language JSON

Set `$language` and query the selected source files:

```powershell
$language = 'buchar'
$ast = Get-Content -Raw -LiteralPath "languages/$language/ast/${language}_ast.json" |
  ConvertFrom-Json
$sem = Get-Content -Raw -LiteralPath "languages/$language/sem/${language}_sem.json" |
  ConvertFrom-Json
$lower = Get-Content -Raw -LiteralPath "languages/$language/lowering/${language}_lower.json" |
  ConvertFrom-Json
[pscustomobject]@{
  astNodes = @($ast.batches.nodes).Count
  semanticPasses = @($sem.passes).Count
  loweringNodeHooks = @($lower.nodeHooks.PSObject.Properties).Count
  tierCEntries = @($lower.tierCOpcodes).Count
  tierCUniqueNames = @($lower.tierCOpcodes.name | Sort-Object -Unique).Count
}
```

List the live semantic passes, lowering hooks, Tier-C operations, and semantic
hook-call names:

```powershell
$sem.passes | Select-Object name, kind
$lower.nodeHooks.PSObject.Properties.Name | Sort-Object
$lower.tierCOpcodes | Sort-Object name, kind | Select-Object name, kind
$semText = Get-Content -Raw -LiteralPath `
  "languages/$language/sem/${language}_sem.json"
$semanticHookNames = @([regex]::Matches(
  $semText, '"fn"\s*:\s*"(hook_[^"]+)"'
) | ForEach-Object { $_.Groups[1].Value } | Sort-Object -Unique)
$semanticHookNames
"uniqueSemanticHookNames=$($semanticHookNames.Count)"
```

Use `manifest.json` and the generated index for enabled artifacts:

```powershell
$manifest = Get-Content -Raw -LiteralPath "languages/$language/manifest.json" |
  ConvertFrom-Json
$manifest.artifacts.PSObject.Properties |
  Select-Object Name, @{Name='enabled'; Expression={$_.Value.enabled}}
$generatedIndex = "out/generated/languages/$language/generated_files.json"
if (Test-Path -LiteralPath $generatedIndex) {
  Get-Content -Raw -LiteralPath $generatedIndex | ConvertFrom-Json
}
```

`out/generated/` is evidence only. Canonical grammar, AST/semantic/lowering
JSON, manifest data, handwritten source, and active harness discovery own the
facts.

## Presets and selected source modes

List current configure/build presets and selector definitions:

```powershell
cmake --list-presets
cmake --build --list-presets
rg -n "BUCLE_(ENABLED_LANGS|LANG_.*_SOURCE)" CMakeLists.txt CMakePresets.json
```

Inspect configured selector values without assuming one build directory:

```powershell
Get-ChildItem -LiteralPath out/build -Recurse -Filter CMakeCache.txt |
  ForEach-Object {
    Select-String -LiteralPath $_.FullName -Pattern '^BUCLE_LANG_.*_SOURCE:'
  }
```

## Working-tree ownership

```powershell
git status --short
git diff -- <path>
git diff --cached -- <path>
```

Treat pre-existing changes as user-owned. Do not derive current state from an
old session report.
