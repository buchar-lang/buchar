# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Shared data model for language test execution."""

from dataclasses import dataclass, field
import pathlib


@dataclass(frozen=True)
class CaseSpec:
    language: str
    suite: str
    name: str
    path: pathlib.Path
    exclusive: bool = False
    exe_only: bool = False


@dataclass(frozen=True)
class CaseRun:
    case: CaseSpec
    modes: tuple[str, ...]
    deep: bool = False
    execution: str = "exe"
    # BUCLE/RUNTIME-14: "thin" or "full" builds and runs every program with
    # --lto; None is the default build.
    lto: str | None = None


@dataclass
class CaseResult:
    case: CaseSpec
    passed: bool
    summary: str
    details: list[str] = field(default_factory=list)
    timings: dict[str, float] = field(default_factory=dict)
    operations: dict[str, int] = field(default_factory=dict)
    skipped: bool = False


@dataclass
class RunSummary:
    results: list[CaseResult]
    elapsed: float
    stopped_early: bool = False

    @property
    def passed(self) -> bool:
        return bool(self.results) and all(
            result.passed or result.skipped for result in self.results
        )
