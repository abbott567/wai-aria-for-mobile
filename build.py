#!/usr/bin/env python3
"""Regenerate states-and-properties.md and roles.md from the YAML files in data/.

Usage: python3 build.py          write the markdown files
       python3 build.py --check  exit 1 if the markdown files are out of date

The YAML files are the source of truth. Needs PyYAML (pip3 install --user pyyaml).
"""
import re
import sys
from pathlib import Path

import yaml

ROOT = Path(__file__).parent
APPT = "https://github.com/appt-org/accessibility-code-examples/tree/main/"
PLATFORMS = [
    ("uikit", "UIKit"),
    ("swiftui", "SwiftUI"),
    ("android_views", "Android Views"),
    ("jetpack_compose", "Jetpack Compose"),
    ("react_native", "React Native"),
    ("flutter", "Flutter"),
]
FILES = [("states-and-properties", "states-and-properties.md"), ("roles", "roles.md")]


def render(doc):
    out = [f"# {doc['title']}", "", doc["intro"].rstrip("\n")]
    for e in doc["entries"]:
        out += ["", f"## {e['name']}", ""]
        line = f"**Fidelity: {e['fidelity']}**"
        if e.get("notes"):
            line += " - " + e["notes"]
        out += [line, ""]
        if e.get("appt"):
            out.append(f"- **Appt:** [{e['appt']}]({APPT}{e['appt']})")
        for key, label in PLATFORMS:
            p = e["platforms"][key]
            out.append(f"- **{label}:** {p['api']} ({p['mechanism']})")
    return "\n".join(out) + "\n"


def main():
    check = "--check" in sys.argv
    stale = []
    for stem, md in FILES:
        doc = yaml.safe_load((ROOT / "data" / f"{stem}.yaml").read_text())
        text = render(doc)
        target = ROOT / md
        if check:
            if not target.exists() or target.read_text() != text:
                stale.append(md)
        else:
            target.write_text(text)
            print(f"wrote {md} ({len(doc['entries'])} entries)")
    if check:
        if stale:
            print("out of date: " + ", ".join(stale))
            sys.exit(1)
        print("markdown matches data")


if __name__ == "__main__":
    main()
