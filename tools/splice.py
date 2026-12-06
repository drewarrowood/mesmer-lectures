#!/usr/bin/env python3
"""Splice compiled Lean regions into the lecture sources.

lecture-src/*.md contain lines like  @@lean Lecture1 trial@@  which are replaced by the text
between  -- BEGIN trial  and  -- END trial  in MesmerLectures/Lecture1.lean.  Output: lectures/*.md
"""
import re, sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]
def region(mod, name):
    src = (ROOT / "MesmerLectures" / f"{mod}.lean").read_text(encoding="utf-8")
    m = re.search(rf"^-- BEGIN {re.escape(name)}\n(.*?)^-- END {re.escape(name)}\n", src, re.S | re.M)
    if not m: sys.exit(f"missing region {mod}:{name}")
    return m.group(1).rstrip("\n")
def splice(text):
    return re.sub(r"^@@lean (\w+) (\w+)@@$", lambda m: "```lean\n" + region(m.group(1), m.group(2)) + "\n```", text, flags=re.M)
out = ROOT / "lectures"; out.mkdir(exist_ok=True)
for f in sorted((ROOT / "lecture-src").glob("*.md")):
    (out / f.name).write_text(splice(f.read_text(encoding="utf-8")), encoding="utf-8")
    print("spliced", f.name)
