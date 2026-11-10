# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Route a decision record to its home, and check the record against DR1-DR7.

DOCS/UPDATE-42, implementing `decision_record_contract.md`. The routing table is
the one between the contract's `decision-routes` markers; this module is its
one implementation, as `generate_phase_index.log_name` is for phase logs.

A record's home is the row whose prefix is the longest one matching its
governing path. A prefix ending in `/` is a folder and matches every path below
it; any other non-empty prefix is one file and matches only itself; the empty
prefix matches every path.

Run:

    python tests/docs/decision_routes.py <governing-path>   # print the home
    python tests/docs/decision_routes.py --check            # DR1-DR7, exit 1 on any
    python tests/docs/decision_routes.py --self-test
"""

from pathlib import Path
import argparse
import re
import sys


ROOT = Path(__file__).resolve().parents[2]
CONTRACT = ROOT / "docs" / "references" / "development" / "decision_record_contract.md"
DECISIONS = ROOT / "docs" / "decisions"
TODO = ROOT / "docs" / "todo.md"
PHASES = ROOT / "docs" / "references" / "phases"
LOGS = ROOT / "docs" / "references" / "development" / "logs"

ROUTES_RE = re.compile(
    r"<!-- decision-routes:begin -->(?P<table>.*?)<!-- decision-routes:end -->",
    re.DOTALL,
)
ROW_RE = re.compile(r"^\|\s*(?P<prefix>[^|]*?)\s*\|\s*`(?P<home>[^`]+)`\s*\|$")
HEADING_RE = re.compile(r"^(?P<marks>#{2,4}) (?P<title>.+)$")
CODE_RE = re.compile(r"\bDG-[A-Z0-9]+(?:-[A-Z0-9]+)*")
FIELD_RE = re.compile(r"\*\*(?P<name>Governs|Phase|Resolved|Status):\*\*\s*(?P<value>[^·]+)")
FENCE_RE = re.compile(r"^\s*(```|~~~)")


def load_routes(text: str | None = None) -> list[tuple[str, str]]:
    """The routing table as (prefix, home) rows, in the contract's order."""
    if text is None:
        text = CONTRACT.read_text(encoding="utf-8")
    match = ROUTES_RE.search(text)
    if not match:
        raise RuntimeError(f"{CONTRACT.relative_to(ROOT)} has no decision-routes table")
    rows = []
    for line in match.group("table").splitlines():
        row = ROW_RE.match(line.strip())
        if not row or row.group("prefix") in ("Prefix", "---"):
            continue
        prefix = row.group("prefix")
        prefix = "" if prefix.startswith("(empty") else prefix.strip("`")
        rows.append((prefix, row.group("home")))
    return rows


def route(path: str, routes: list[tuple[str, str]] | None = None) -> str:
    """The home of a governing path: the longest matching prefix's row."""
    if routes is None:
        routes = load_routes()
    path = path.strip().strip("`").replace("\\", "/").lstrip("./")
    best = None
    for prefix, home in routes:
        if prefix == "":
            hit = True
        elif prefix.endswith("/"):
            hit = path.startswith(prefix) or path + "/" == prefix
        else:
            hit = path == prefix
        if hit and (best is None or len(prefix) > len(best[0])):
            best = (prefix, home)
    if best is None:
        raise RuntimeError("the routing table has no empty-prefix row")
    return best[1]


def homes(routes: list[tuple[str, str]] | None = None) -> list[str]:
    if routes is None:
        routes = load_routes()
    return sorted({home for _, home in routes})


def _prose_lines(path: Path):
    """(line number, text) for every line outside a fenced block."""
    fenced = False
    for number, line in enumerate(path.read_text(encoding="utf-8").splitlines(), 1):
        if FENCE_RE.match(line):
            fenced = not fenced
            continue
        if not fenced:
            yield number, line


def records(home: str) -> list[dict]:
    """Each `##`/`###` heading of a home, with the fields that follow it."""
    path = ROOT / home
    found = []
    current = None
    for number, line in _prose_lines(path):
        heading = HEADING_RE.match(line)
        if heading:
            current = {"home": home, "line": number, "title": heading.group("title"),
                       "codes": CODE_RE.findall(heading.group("title"))}
            found.append(current)
            continue
        if current is not None:
            for field in FIELD_RE.finditer(line):
                current.setdefault(field.group("name").lower(),
                                   field.group("value").strip().strip("`").strip())
    return found


def check() -> list[str]:
    """Every DR1-DR7 violation, as `path:line: message` strings."""
    errors = []
    routes = load_routes()
    rel = lambda path: path.relative_to(ROOT).as_posix()

    # DR2 - the table itself: unique prefixes, existing homes, no orphan home.
    prefixes = [prefix for prefix, _ in routes]
    for prefix in sorted({p for p in prefixes if prefixes.count(p) > 1}):
        errors.append(f"{rel(CONTRACT)}: prefix {prefix!r} appears twice (DR2)")
    if "" not in prefixes:
        errors.append(f"{rel(CONTRACT)}: no empty-prefix row (DR2)")
    all_homes = homes(routes)
    for home in all_homes:
        if not (ROOT / home).is_file():
            errors.append(f"{rel(CONTRACT)}: home {home} does not exist (DR2)")
    for path in sorted(DECISIONS.glob("*.md")):
        if path.name != "readme.md" and rel(path) not in all_homes:
            errors.append(f"{rel(path)}: is not a home in the routing table (DR2)")

    # DR2, DR5, DR6, DR7 - every record in every home.
    defined: dict[str, str] = {}
    superseding = []
    for home in all_homes:
        if not (ROOT / home).is_file():
            continue
        for record in records(home):
            where = f"{home}:{record['line']}"
            if record["codes"]:
                code = record["codes"][0]
                if code in defined:
                    errors.append(f"{where}: {code} is already defined at "
                                  f"{defined[code]} (DR7)")
                else:
                    defined[code] = where
            if "governs" in record:
                target = route(record["governs"], routes)
                if target != home:
                    errors.append(f"{where}: Governs `{record['governs']}` routes to "
                                  f"{target}, not here (DR2)")
                if "status" not in record:
                    errors.append(f"{where}: carries Governs but no Status (DR5)")
            if "phase" in record:
                for name in ("resolved", "governs", "status"):
                    if name not in record:
                        errors.append(f"{where}: carries Phase but no "
                                      f"{name.capitalize()} (DR5)")
            status = record.get("status", "")
            if status.startswith("superseded by"):
                superseding.append((where, CODE_RE.findall(status)))
    for where, codes in superseding:
        if not codes or any(code not in defined for code in codes):
            errors.append(f"{where}: Status names a code no record defines (DR6)")

    # DR1 - no gate heading outside a home, the phase specifications, the logs
    # or the queue.
    allowed = {ROOT / home for home in all_homes} | {TODO}
    candidates = [*ROOT.glob("*.md"), *(ROOT / "docs").rglob("*.md")]
    for path in sorted(candidates):
        if path in allowed or PHASES in path.parents or LOGS in path.parents:
            continue
        for number, line in _prose_lines(path):
            heading = HEADING_RE.match(line)
            if heading and heading.group("title").startswith("DG-"):
                errors.append(f"{rel(path)}:{number}: a gate heading outside a "
                              "home (DR1)")

    # DR4 - every row of a todo.md gate table carries a Route that is a home.
    header = None
    for number, line in _prose_lines(TODO):
        cells = [cell.strip() for cell in line.strip().strip("|").split("|")]
        if not line.startswith("|"):
            header = None
            continue
        if header is None:
            header = cells if cells and cells[0] == "Gate" else []
            if header and "Route" not in header:
                errors.append(f"docs/todo.md:{number}: a gate table without a "
                              "Route column (DR4)")
            continue
        if not header or set(line) <= set("|-: "):
            continue
        if "Route" in header and len(cells) == len(header):
            value = cells[header.index("Route")].strip("`")
            if value not in all_homes:
                errors.append(f"docs/todo.md:{number}: Route {value!r} is not a "
                              "home (DR4)")
    return errors


def index_rows() -> list[dict]:
    """Every defined gate code with its home, for the decision index."""
    rows = []
    for home in homes():
        path = ROOT / home
        if not path.is_file():
            continue
        for record in records(home):
            for code in record["codes"][:1]:
                rows.append({"code": code, "home": home, "line": record["line"],
                             "title": record["title"],
                             "status": record.get("status", "in force"),
                             "phase": record.get("phase", "")})
    return rows


def self_test() -> None:
    routes = load_routes("""<!-- decision-routes:begin -->
| Prefix | Home |
| --- | --- |
| `src/compiler/` | `docs/decisions/core.md` |
| `src/compiler/sem/` | `docs/decisions/semantics.md` |
| `CMakeLists.txt` | `docs/decisions/build.md` |
| (empty: any other path) | `docs/decisions/repository.md` |
<!-- decision-routes:end -->""")
    cases = {
        "src/compiler/sem/execution.cpp": "docs/decisions/semantics.md",
        "src/compiler/sem/": "docs/decisions/semantics.md",
        "src/compiler/sem": "docs/decisions/semantics.md",
        "src/compiler/bir/module.cpp": "docs/decisions/core.md",
        "`src/compiler/`": "docs/decisions/core.md",
        "CMakeLists.txt": "docs/decisions/build.md",
        "CMakeLists.txt.in": "docs/decisions/repository.md",
        "README.md": "docs/decisions/repository.md",
    }
    for path, expected in cases.items():
        actual = route(path, routes)
        assert actual == expected, f"{path}: {actual} != {expected}"
    print(f"OK: {len(cases)} routing cases")


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__,
                                     formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("path", nargs="?", help="a governing path to route")
    parser.add_argument("--check", action="store_true", help="check DR1-DR7")
    parser.add_argument("--self-test", action="store_true")
    args = parser.parse_args()
    if args.self_test:
        self_test()
        return 0
    if args.check:
        errors = check()
        for error in errors:
            print(f"FAIL: {error}")
        if errors:
            return 1
        print(f"OK: {len(index_rows())} gate codes in {len(homes())} homes")
        return 0
    if not args.path:
        parser.error("name a governing path, or pass --check or --self-test")
    print(route(args.path))
    return 0


if __name__ == "__main__":
    sys.exit(main())
