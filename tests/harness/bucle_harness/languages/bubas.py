"""BUBAS language test configuration."""

from ..process import ROOT
from .behavior import BehaviorAdapter, BehaviorConfig


ADAPTER = BehaviorAdapter(BehaviorConfig(
    language="bubas",
    extension="bas",
    cases_root=ROOT / "tests" / "bubas" / "cases" / "compile",
    grammar=ROOT / "languages" / "bubas" / "grammar" / "bubas.bgsyn",
))
