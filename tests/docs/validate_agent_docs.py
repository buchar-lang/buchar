from pathlib import Path
import re
import sys


ROOT = Path(__file__).resolve().parents[2]


def fail(message: str) -> None:
    print(f"ERROR: {message}")
    raise SystemExit(1)


agents = (ROOT / "AGENTS.md").read_bytes()
claude = (ROOT / "CLAUDE.md").read_bytes()
if agents != claude:
    fail("AGENTS.md and CLAUDE.md are not byte-identical")

required_policy = (
    "Fast session bootstrap",
    "Decision-gate protocol",
    "Educational guidance",
    "Work tracking and completion",
    "Safety and scope",
)
policy_text = agents.decode("utf-8")
for heading in required_policy:
    if f"## {heading}" not in policy_text:
        fail(f"agent policy is missing section: {heading}")

critical_rules = (
    "**P1 —",
    "**P2 —",
    "**P3 —",
    "**P4 —",
    "**P5 —",
    "**P6 —",
    "**LA1 —",
    "**LA2 —",
    "**LA3 —",
    "**LA4 —",
    "**LA5 —",
    "**LA6 —",
    "**SG1 —",
    "src/compiler/dyn-lower/validator.cpp",
    "src/compiler/dyn-lower/interpreter.cpp",
    "src/gen/emit_lower_package.cpp",
    "registerLanguageRuntime",
    "registerLanguageOpcodes",
    "registerLangOpcodeDispatcher",
    "generated_files.json",
    "F.blocks.empty()",
)
for rule in critical_rules:
    if rule not in policy_text:
        fail(f"agent policy is missing critical rule marker: {rule}")

guide_sections = (
    "Principles and rules",
    "Control flow",
    "Procedures",
    "Data types",
    "Operators",
    "Keywords",
    "Built-ins",
)
for language in ("pascalli", "bubas", "buchar"):
    guide = ROOT / "docs" / "languages" / language / "overview" / "language_ai_guide.md"
    if not guide.is_file():
        fail(f"missing {guide.relative_to(ROOT)}")
    text = guide.read_text(encoding="utf-8")
    for heading in guide_sections:
        if f"## {heading}" not in text:
            fail(f"{guide.relative_to(ROOT)} is missing section: {heading}")
    headings = re.findall(r"^(#+) ", text, flags=re.MULTILINE)
    if any(len(markers) > 3 for markers in headings):
        fail(f"{guide.relative_to(ROOT)} exceeds one subsection level")
    forbidden_offline_dependencies = (
        "tests/",
        "languages/",
        "local/playground",
        "```powershell",
        "rg -",
        "python ",
    )
    for dependency in forbidden_offline_dependencies:
        if dependency.lower() in text.lower():
            fail(
                f"{guide.relative_to(ROOT)} contains repository-dependent "
                f"guidance: {dependency}"
            )

    lexspecs = list((ROOT / "languages" / language / "lexer" / "src").glob("*lexspec.cpp"))
    spellings = set()
    for lexspec in lexspecs:
        source = lexspec.read_text(encoding="utf-8")
        spellings.update(re.findall(r'\.spelling="([^"]+)"', source))
    keyword_spellings = {
        spelling
        for spelling in spellings
        if re.fullmatch(r"@?[A-Za-z][A-Za-z0-9_$]*", spelling)
    }
    missing_spellings = sorted(
        spelling for spelling in keyword_spellings if spelling.lower() not in text.lower()
    )
    if missing_spellings:
        fail(
            f"{guide.relative_to(ROOT)} omits lexer spellings: "
            + ", ".join(missing_spellings)
        )

router = ROOT / "docs" / "references" / "development" / "agent_session_bootstrap_router.md"
if not router.is_file():
    fail("missing agent session bootstrap router")
router_text = router.read_text(encoding="utf-8")
required_routes = (
    "Semantic pipeline or bridge pass",
    "Symbolic VM",
    "Modules, units, or providers",
    "Documentation or agent policy",
    "Live Repository Inventory",
)
for route in required_routes:
    if route not in router_text:
        fail(f"agent session bootstrap router is missing route: {route}")
if "sem/src/symbolic_*.cpp" in router_text:
    fail("agent session bootstrap router contains a PowerShell-incompatible path glob")

inventory = (
    ROOT
    / "docs"
    / "references"
    / "development"
    / "live_repository_inventory.md"
)
if not inventory.is_file():
    fail("missing live repository inventory")

volatile_snapshot_patterns = (
    re.compile(r"\bcurrent (?:tree|inventory)[^\n]*\b\d+\b", re.IGNORECASE),
    re.compile(r"\bcurrently t\d+\b", re.IGNORECASE),
    re.compile(r"\bcontains \d+ (?:case|test) directories\b", re.IGNORECASE),
    re.compile(r"\b\d+ active (?:[A-Za-z-]+ )?cases\b", re.IGNORECASE),
)
for document in (ROOT / "docs").rglob("*.md"):
    if document.name == "done.md":
        continue
    text = document.read_text(encoding="utf-8")
    for pattern in volatile_snapshot_patterns:
        match = pattern.search(text)
        if match:
            fail(
                f"{document.relative_to(ROOT)} contains a volatile inventory "
                f"snapshot: {match.group(0)}"
            )

print(
    "OK: synchronized agent policy, router, live inventory, "
    "language guides, and freshness rules"
)
