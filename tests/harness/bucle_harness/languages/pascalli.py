"""PASCALLI language test configuration."""

from ..process import ROOT
from .behavior import BehaviorAdapter, BehaviorConfig


ADAPTER = BehaviorAdapter(BehaviorConfig(
    language="pascalli",
    extension="pas",
    cases_root=ROOT / "tests" / "pascalli" / "cases" / "compile",
    grammar=ROOT / "languages" / "pascalli" / "grammar" / "pascalli.bgsyn",
))
