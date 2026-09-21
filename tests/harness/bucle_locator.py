# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Single source of truth for choosing which bucle executable a test runs.

Both release presets install into their own tree, and building one says nothing
about which one a test should use. Every caller used to carry its own candidate
list that tried the Dev tree first, so on a machine holding both trees a freshly
built Stable compiler was unreachable: a stale Dev binary answered in its place
and its failures read as a language regression rather than a selection mistake.

Selection order:

1. an explicit build name, from ``--build`` - the most specific intent there is;
2. ``BUCLE`` / ``BUCLE_EXE`` / ``BUCHARDK`` / ``BUCHARDK_EXE``, an explicit path
   used verbatim, which is also how a parent process pins its children;
3. ``BUCLE_BUILD``, for the tools that take no ``--build`` flag;
4. the only preset tree present, when exactly one is built;
5. otherwise refuse. With both trees built there is no defensible guess, and
   guessing is the defect this module exists to remove.
"""

import datetime
import os
import pathlib
import sys


PRESETS = ("dev", "stable")
BUILD_ENV = "BUCLE_BUILD"
PATH_ENV = ("BUCLE", "BUCLE_EXE", "BUCHARDK", "BUCHARDK_EXE")

_TREE = {
    "dev": "llvm-mingw-release-dev-win",
    "stable": "llvm-mingw-release-stable-win",
}
_EXE_NAMES = (("bucle.exe", "buchle.exe")
              if sys.platform.startswith("win") else ("bucle", "buchle"))


class BuildSelectionError(RuntimeError):
    """No single executable could be chosen without guessing."""


def repo_root() -> pathlib.Path:
    return pathlib.Path(__file__).resolve().parents[2]


def preset_dir(build: str, root: pathlib.Path | None = None) -> pathlib.Path:
    return (root or repo_root()) / "out" / "build" / _TREE[build] / "bin" / "Release"


def _executable_in(directory: pathlib.Path) -> pathlib.Path | None:
    for name in _EXE_NAMES:
        candidate = directory / name
        if candidate.exists():
            return candidate
    return None


def built_trees(root: pathlib.Path | None = None) -> dict[str, pathlib.Path]:
    """Every preset name that holds an executable, mapped to that executable."""
    root = root or repo_root()
    found = {}
    for build in PRESETS:
        executable = _executable_in(preset_dir(build, root))
        if executable is not None:
            found[build] = executable
    return found


def _legacy_executable(root: pathlib.Path) -> pathlib.Path | None:
    for directory in (root / "build" / "Release", root / "build"):
        executable = _executable_in(directory)
        if executable is not None:
            return executable
    return None


def _linked_at(path: pathlib.Path) -> str:
    stamp = datetime.datetime.fromtimestamp(path.stat().st_mtime)
    return stamp.strftime("%Y-%m-%d %H:%M")


def _ambiguity_error(found: dict[str, pathlib.Path]) -> BuildSelectionError:
    lines = ["two build trees are present; select one explicitly.", ""]
    for build in PRESETS:
        if build in found:
            lines.append(f"  --build {build:<6} {found[build]}"
                         f"  (linked {_linked_at(found[build])})")
    lines += [
        "",
        f"Building a preset does not select it. Set {BUILD_ENV}=dev|stable for a",
        "tool that takes no --build flag, or BUCLE=<path> to name an executable.",
    ]
    return BuildSelectionError("\n".join(lines))


def resolve(build: str | None = None,
            root: pathlib.Path | None = None) -> str:
    """Return the executable to run, or raise ``BuildSelectionError``."""
    root = root or repo_root()

    selection = build
    if selection is None:
        for name in PATH_ENV:
            configured = os.environ.get(name)
            if configured:
                return str(configured)
        selection = os.environ.get(BUILD_ENV) or None

    if selection is not None:
        selection = selection.strip().lower()
        if selection not in PRESETS:
            raise BuildSelectionError(
                f"unknown build {selection!r}; expected one of "
                f"{' or '.join(PRESETS)}")
        executable = _executable_in(preset_dir(selection, root))
        if executable is None:
            raise BuildSelectionError(
                f"the {selection} tree holds no bucle executable:\n"
                f"  {preset_dir(selection, root)}\n"
                f"Build it with: cmake --build --preset "
                f"build-llvm-mingw-release-{selection}")
        return str(executable)

    found = built_trees(root)
    if len(found) == 1:
        return str(next(iter(found.values())))
    if found:
        raise _ambiguity_error(found)

    legacy = _legacy_executable(root)
    if legacy is not None:
        return str(legacy)
    raise BuildSelectionError(
        "no bucle executable found; build a release preset first:\n"
        "  cmake --build --preset build-llvm-mingw-release-stable")


def resolve_or_exit(build: str | None = None,
                    root: pathlib.Path | None = None,
                    announce: bool = False) -> str:
    """Resolve, or print the reason and exit 2 rather than guess."""
    try:
        executable = resolve(build, root)
    except BuildSelectionError as exc:
        print(f"error: {exc}", file=sys.stderr)
        raise SystemExit(2)
    if announce:
        print(f"bucle: {executable}", flush=True)
    return executable


def resolve_dir(build: str | None = None,
                root: pathlib.Path | None = None) -> pathlib.Path:
    """The directory of the resolved executable.

    Sibling tools - the language cut CLIs - must come from the same tree as the
    fused CLI, never from whichever tree happens to hold each.
    """
    return pathlib.Path(resolve_or_exit(build, root)).parent
