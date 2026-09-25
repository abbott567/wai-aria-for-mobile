#!/usr/bin/env python3
"""Regenerate states-and-properties.md and roles.md from the YAML files in data/.

Usage: python3 build.py          write the markdown files and the per-platform views
       python3 build.py --check  exit 1 if the markdown files are out of date

The YAML files are the source of truth. Each platform cell carries its own fidelity rating; the
entry rating is derived as the worst case across the six platforms. Needs PyYAML (pip3 install --user pyyaml).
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
SCALE = ["Exact", "Partial", "Weak", "None"]  # best to worst


def entry_fidelity(e):
    """Worst case across the platforms."""
    return max((p["fidelity"] for p in e["platforms"].values()), key=SCALE.index)


def render(doc):
    out = [f"# {doc['title']}", "", doc["intro"].rstrip("\n")]
    for e in doc["entries"]:
        out += ["", f"## {e['name']}", ""]
        line = f"**Fidelity: {entry_fidelity(e)}**"
        if e.get("notes"):
            line += " - " + e["notes"]
        out += [line, ""]
        if e.get("appt"):
            out.append(f"- **Appt:** [{e['appt']}]({APPT}{e['appt']})")
        for key, label in PLATFORMS:
            p = e["platforms"][key]
            out.append(f"- **{label}** ({p['fidelity']}): {p['api']} ({p['mechanism']})")
    return "\n".join(out) + "\n"


def render_platform(key, label, docs):
    out = [f"# {label}", "",
           f"Every entry's {label} line, generated from `data/`. See `README.md` for the tags and the fidelity scale.", ""]
    for doc in docs:
        out += [f"## {doc['title']}", "", "| ARIA | Fidelity | {label} |".replace("{label}", label), "| --- | --- | --- |"]
        for e in doc["entries"]:
            p = e["platforms"][key]
            out.append(f"| {e['name']} | {p['fidelity']} | {p['api']} ({p['mechanism']}) |")
        out.append("")
    return "\n".join(out).rstrip("\n") + "\n"


def render_matrix(docs):
    out = ["# Ratings matrix", "",
           "Every per-platform fidelity rating on one page, generated from `data/`. The last column is the derived entry rating. For review: a cell that looks wrong is edited in the YAML under that platform's `fidelity` key, then `python3 build.py`.", ""]
    for doc in docs:
        out += [f"## {doc['title']}", "", "| ARIA | " + " | ".join(l for _, l in PLATFORMS) + " | Entry |",
                "| --- |" + " --- |" * (len(PLATFORMS) + 1)]
        for e in doc["entries"]:
            cells = [e["platforms"][k]["fidelity"] for k, _ in PLATFORMS]
            out.append(f"| {e['name']} | " + " | ".join(cells) + f" | **{entry_fidelity(e)}** |")
        out.append("")
    return "\n".join(out).rstrip("\n") + "\n"


def main():
    check = "--check" in sys.argv
    stale = []
    docs = []
    for stem, md in FILES:
        doc = yaml.safe_load((ROOT / "data" / f"{stem}.yaml").read_text())
        docs.append(doc)
        text = render(doc)
        target = ROOT / md
        if check:
            if not target.exists() or target.read_text() != text:
                stale.append(md)
        else:
            target.write_text(text)
            print(f"wrote {md} ({len(doc['entries'])} entries)")
    (ROOT / "platforms").mkdir(exist_ok=True)
    for key, label in PLATFORMS:
        text = render_platform(key, label, docs)
        target = ROOT / "platforms" / f"{key.replace('_', '-')}.md"
        if check:
            if not target.exists() or target.read_text() != text:
                stale.append(str(target.relative_to(ROOT)))
        else:
            target.write_text(text)
    text = render_matrix(docs)
    target = ROOT / "platforms" / "matrix.md"
    if check:
        if not target.exists() or target.read_text() != text:
            stale.append("platforms/matrix.md")
    else:
        target.write_text(text)
    if not check:
        print(f"wrote platforms/ ({len(PLATFORMS)} views and matrix.md)")
    if check:
        if stale:
            print("out of date: " + ", ".join(stale))
            sys.exit(1)
        print("markdown matches data")


if __name__ == "__main__":
    main()
