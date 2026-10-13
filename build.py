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

# ---- verbatim screen-reader transcripts, read from devicetests/*/transcripts ----------------------
import re as _re
TR = ROOT / "devicetests"
# activation targets -> entry slug, per platform
WEB_TARGETS = {"Show details": "aria-expanded", "Agree to terms": "aria-checked", "Bold": "aria-pressed", "Load results": "aria-busy", "Add item": "aria-live",
    "Delete item": "aria-modal", "Options": "aria-haspopup", "Send me updates": "checkbox", "Notifications": "switch", "Items": "tablist", "Open dialog": "dialog",
    "Open alert dialog": "dialog", "Save draft": "alert", "Break connection": "alert", "Toggle filters": "aria-controls"}
IOS_TARGETS = dict(WEB_TARGETS, **{"Show details (UIKit)": "aria-expanded", "Agree to terms (UIKit)": "aria-checked", "Agree to terms (UIKit, before iOS 17)": "aria-checked",
    "Bold (UIKit)": "aria-pressed", "Validate": "aria-invalid", "Add item (UIKit)": "aria-live", "Delete item (UIKit)": "aria-modal", "Options (UIKit)": "aria-haspopup",
    "Announce (UIKit)": "aria-live", "Send me updates (Toggle)": "checkbox", "Send me updates (UIKit)": "checkbox", "Edit": "menu", "Edit (UIKit)": "menu",
    "Options (system Menu)": "aria-haspopup", "Open alert dialog (UIKit)": "dialog", "Break connection (UIKit)": "alert", "Summary": "tablist", "Sent": "aria-selected", "Express": "radio"})
AND_TARGETS = dict(WEB_TARGETS, **{"Show details (announces the change)": "aria-expanded", "Show details (Views)": "aria-expanded", "Show details (Views, announces the change)": "aria-expanded",
    "Agree to terms (Views, custom)": "aria-checked", "Validate": "aria-invalid", "Add item (Views)": "aria-live", "Delete item (Views)": "aria-modal", "Options (Views)": "aria-haspopup",
    "Send me updates (Views)": "checkbox", "Edit": "menu", "Edit (Views)": "menu", "Open dialog (Views)": "dialog", "Save draft (Views)": "alert", "Break connection (Views)": "alert",
    "Inbox (Views)": "aria-selected", "B": "aria-pressed"})
SOURCES = {"web": "Safari on macOS, VoiceOver, 13 Oct 2026", "ios": "iPhone 16e, iOS 26.0, VoiceOver, 13 Oct 2026",
    "android": "Pixel 9a, Android 17, TalkBack 17.0.1, 13 Oct 2026"}


def _slugfile(t):
    return _re.sub(r"-+", "-", _re.sub(r"[^A-Za-z0-9\n]", "-", t)).strip("-")


def _dedupe(lines):
    out = []
    for l in lines:
        if l and (not out or out[-1] != l):
            out.append(l)
    return out


def _split_sections(lines, is_heading):
    """lines -> {section_number: [lines]} using a predicate that returns the number for a heading line."""
    sections, cur = {}, None
    for l in lines:
        n = is_heading(l)
        if n is not None:
            cur = n
            sections.setdefault(cur, [])
        if cur is not None:
            sections[cur].append(l)
    return sections


def load_web():
    d = TR / "web" / "transcripts"
    walk = {}
    f = d / "safari-macos-voiceover-walk.txt"
    if f.exists():
        def head(l):
            m = _re.match(r"heading level 2 (\d+)\. ", l)
            return int(m.group(1)) if m else None
        walk = {k: _dedupe(v) for k, v in _split_sections(f.read_text().splitlines(), head).items()}
        for k, v in walk.items():   # the next section's "N. ... region" line precedes its heading; drop it from this block
            if v and _re.match(r"\d+\. .* region$", v[-1]) and not v[-1].startswith(f"{k}. "):
                v.pop()
    acts = {}
    for t, slug in WEB_TARGETS.items():
        g = d / f"safari-macos-voiceover-activate-{_slugfile(t)}.txt"
        if not g.exists():
            continue
        lines = []
        for l in g.read_text().splitlines():
            m = _re.match(r"(focused|after press \d+|refocus): ?(.*)", l)
            if m:
                tag = {"focused": "[focused]", "refocus": "[moved away and back]"}.get(m.group(1), "[activated]")
                lines.append(f"{tag} {m.group(2)}".rstrip())
        if lines:
            acts.setdefault(slug, []).append((t, lines))
    return walk, acts


def load_ios():
    d = TR / "ios" / "transcripts"
    walk = {}
    f = d / "iphone16e-ios26-voiceover-walk.txt"
    if f.exists():
        raw = []
        for l in f.read_text().splitlines():
            if l.startswith("MARK section "):
                raw.append(l)
            elif l.startswith("    VoiceOver: "):
                raw.append(l[len("    VoiceOver: "):])
        def head(l):
            return int(l[len("MARK section "):]) if l.startswith("MARK section ") else None
        walk = {k: _dedupe([x for x in v if not x.startswith("MARK ")]) for k, v in _split_sections(raw, head).items()}
    acts = {}
    for t, slug in IOS_TARGETS.items():
        g = d / f"iphone16e-ios26-voiceover-activate-{_slugfile(t)}.txt"
        if not g.exists():
            continue
        lines, pending = [], "[focused]"
        for l in g.read_text().splitlines():
            if l.startswith("    VoiceOver: "):
                lines.append(f"{pending} {l[len('    VoiceOver: '):]}".rstrip()); pending = None
            elif l.startswith("MARK press"):
                pending = "[activated]"
            elif l.startswith("MARK refocus"):
                pending = "[moved away and back]"
            elif l.startswith("MARK activate end, not found"):
                lines.append("[target not found]")
        if lines and lines != ["[target not found]"]:
            acts.setdefault(slug, []).append((t, lines))
    return walk, acts


def _android_text(l):
    m = _re.match(r"(TYPE_[A-Z_]+|EVENT_SPEAK_HINT):  ttsOutput= (.*)", l)
    if not m:
        return None
    text = m.group(2).strip()
    return f"(hint) {text}" if m.group(1) == "EVENT_SPEAK_HINT" else text


def load_android():
    d = TR / "android-compose" / "transcripts"
    walk = {}
    for name in ["pixel9a-talkback17-walk-01-21.txt", "pixel9a-talkback17-walk-04-21.txt", "pixel9a-talkback17-walk-22-44.txt"]:
        f = d / name
        if not f.exists():
            continue
        raw = []
        for l in f.read_text().splitlines():
            if l.startswith("MARK section "):
                raw.append(l)
            else:
                t = _android_text(l)
                if t:
                    raw.append(t)
        def head(l):
            return int(l[len("MARK section "):]) if l.startswith("MARK section ") else None
        lo = 1 if "01-21" in name else (4 if "04-21" in name else 22)
        for k, v in sorted(_split_sections(raw, head).items()):
            if k >= lo and k not in walk:
                walk[k] = _dedupe([x for x in v if not x.startswith("MARK ")])
    # TalkBack re-announces the focused item when the page scrolls, so a line can recur under a later section; keep its first home.
    seen = set()
    for k in sorted(walk):
        kept = []
        for x in walk[k]:
            if x.startswith("(hint)") or x not in seen:
                kept.append(x)
            else:
                while kept and kept[-1].startswith("(hint)"):   # the dropped line's own hints precede it
                    kept.pop()
            seen.add(x)
        walk[k] = kept
    acts = {}
    for t, slug in AND_TARGETS.items():
        g = d / f"pixel9a-talkback17-click-{_slugfile(t)}.txt"
        if not g.exists():
            continue
        src = g.read_text().splitlines()
        idx = next((i for i, l in enumerate(src) if l.startswith("MARK click \"")), None)
        if idx is None:
            continue
        before = [_android_text(l) for l in src[:idx]]
        before = [x for x in before if x and not x.startswith("(hint)")]
        lines = [f"[focused] {before[-1]}"] if before else []
        pending = "[activated]"
        for l in src[idx + 1:]:
            if l.startswith("MARK refocus elsewhere"):
                pending = "[moved away]"
            elif l.startswith("MARK refocus target"):
                pending = "[back]"
            elif l.startswith("MARK click end"):
                break
            else:
                x = _android_text(l)
                if x:
                    lines.append(f"{pending} {x}" if pending else x); pending = None
        acts.setdefault(slug, []).append((t, _dedupe(lines)))
    return walk, acts


_TRANSCRIPTS = None


def transcripts():
    global _TRANSCRIPTS
    if _TRANSCRIPTS is None:
        _TRANSCRIPTS = {"web": load_web(), "ios": load_ios(), "android": load_android()}
    return _TRANSCRIPTS


def render_readouts(e, number):
    out = ["## Screen reader output", "",
           "Verbatim from the saved runs, section " + str(number) + " of the probe apps. A line in brackets is the step taken; (hint) marks TalkBack's hint. Captions on iOS come from VoiceOver's Caption Panel by OCR, so a stray character is possible, and iOS activations were made by the app rather than by a double tap, so a control that did not change shows it.", ""]
    labels = {"web": "Web reference", "ios": "iOS (SwiftUI and UIKit)", "android": "Android (Compose and Views)"}
    any_ = False
    for key in ["web", "ios", "android"]:
        walk, acts = transcripts()[key]
        lines = list(walk.get(number, []))
        for target, al in acts.get(e["slug"], []):
            lines += [f"[activation run on \"{target}\"]"] + al
        if not lines:
            continue
        any_ = True
        out += [f"**{labels[key]}** ({SOURCES[key]})", "", "```"] + lines + ["```", ""]
    return out if any_ else []

# ---- developer documentation links for the APIs an option names ---------------------------------
DOCS = yaml.safe_load((ROOT / "data" / "docs.yaml").read_text())
_PREFIXES = {"uikit": ["UIAccessibilityTraits.", "UIAccessibility.Notification.", "NSAttributedString.Key.", "UIControl."],
             "swiftui": ["AccessibilityTraits."],
             "android_views": ["View.", "ViewCompat.", "AccessibilityNodeInfoCompat.", "AccessibilityActionCompat."],
             "jetpack_compose": [], "react_native": [], "flutter": ["SemanticsProperties."]}
_IDENT = _re.compile(r"[A-Za-z_][A-Za-z0-9_\-]*(?:\.[A-Za-z_][A-Za-z0-9_]*)*")


def doc_links(platform, text):
    """Links for the backticked identifiers in an option paragraph, in order of first mention."""
    table = DOCS.get(platform, {})
    found = []
    for token in _re.findall(r"`([^`]+)`", text):
        for word in _IDENT.findall(token):
            cands = [word] + [pre + word for pre in _PREFIXES[platform]]
            if "." in word:
                cands.append(word.split(".")[-1])
                cands += [pre + word.split(".")[-1] for pre in _PREFIXES[platform]]
                cands.append(word.split(".")[0])
            for c in cands:
                if c in table and table[c]["url"] not in [u for _, u in found]:
                    found.append((table[c]["title"], table[c]["url"]))
                    break
    if not found and _re.search(r"\b(label|content description)\b", text):
        fb = {"uikit": "accessibilityLabel", "swiftui": "accessibilityLabel", "android_views": "View.setContentDescription",
              "jetpack_compose": "contentDescription", "react_native": "accessibilityLabel", "flutter": "SemanticsProperties.label"}[platform]
        found.append((table[fb]["title"], table[fb]["url"]))
    return found[:6]


def render(doc):
    """The index page for a data file: one line per entry, linking to its page under entries/."""
    out = [f"# {doc['title']}", "", doc["intro"].rstrip("\n"), "",
           "| ARIA | What it does on the web | In short |", "| --- | --- | --- |"]
    for e in doc["entries"]:
        out.append(f"| [{e['name']}](entries/{e['slug']}.md) | {e.get('web', '')} | {e.get('summary', '')} |")
    return "\n".join(out) + "\n"


FEAS = {"Exact": "Works like the web.", "Partial": "Works like the web, with differences.", "Weak": "Possible only as a workaround.", "None": "No equivalent."}
FEAS_MEANS = {
    "Exact": "There is a dedicated API, and the user hears what a web screen reader user would hear.",
    "Partial": "It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.",
    "Weak": "There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.",
    "None": "Nothing carries this. Ask for the meaning to be in the visible text or the label instead.",
}
FEAS_SHORT = {"Exact": "Yes", "Partial": "Yes, differently", "Weak": "Workaround", "None": "No"}
OS_GROUPS = [("iOS", [("uikit", "UIKit"), ("swiftui", "SwiftUI")], "ios", "VoiceOver"),
             ("Android", [("android_views", "Android Views"), ("jetpack_compose", "Jetpack Compose")], "android", "TalkBack"),
             ("React Native", [("react_native", "React Native")], None, None),
             ("Flutter", [("flutter", "Flutter")], None, None)]


def render_entry(e, doc):
    """One page per entry, written for someone who knows the web and is advising a mobile team."""
    out = [f"# {e['name']}", ""]
    if e.get("web"):
        out += [f"**On the web:** {e['web']}", ""]
    if e.get("hears", {}).get("web"):
        out += [f"A web screen reader said: \"{e['hears']['web']}\"", ""]
    if e.get("summary"):
        out += [f"**In short:** {e['summary']}", ""]
    out += ["## What to ask for", "",
            "Each option below is written to be pasted into a ticket for the developer. Where there is more than one option, they are alternatives unless the text says otherwise.", ""]
    for os_name, frameworks, hear_key, reader in OS_GROUPS:
        out += [f"### {os_name}", ""]
        for key, label in frameworks:
            p = e["platforms"][key]
            out += [f"#### {label}", "", f"**{FEAS[p['fidelity']]}** {FEAS_MEANS[p['fidelity']]}", ""]
            options = p.get("options") or ([{"name": "Ask", "text": p["recommend"]}] if p.get("recommend") else [])
            for o in options:
                out += [f"**{o['name']}.** {o['text'].strip()}", ""]
                links = doc_links(key, o["text"])
                if links:
                    out += ["Docs: " + ", ".join(f"[{t}]({u})" for t, u in links), ""]
        if hear_key and e.get("hears", {}).get(hear_key):
            out += [f"What the user hears with {reader}: \"{e['hears'][hear_key]}\"", ""]
    if e.get("findings"):
        out += ["## Why", "", e["findings"].rstrip("\n"), ""]
    out += ["## Evidence", "",
            "How well each platform carries the web behaviour, rated from the recordings below. Exact: works like the web. Partial: works with differences. Weak: possible only as a workaround. None: no equivalent.", "",
            "| " + " | ".join(l for _, l in PLATFORMS) + " | Overall |", "|" + " --- |" * (len(PLATFORMS) + 1),
            "| " + " | ".join(e["platforms"][k]["fidelity"] for k, _ in PLATFORMS) + f" | **{entry_fidelity(e)}** |", ""]
    out += render_readouts(e, e["number"])
    notes = []
    for key, label in PLATFORMS:
        for h in e["platforms"][key].get("heard", []):
            notes.append(f"- **{label}:** {h}")
    for h in e.get("web_heard", []):
        notes.append(f"- **Web:** {h}")
    if notes:
        out += ["### Notes from listening", "", "Earlier results by ear and from the emulator, with the device and date.", ""] + notes + [""]
    src = [f"[Appt {e['appt']}]({APPT}{e['appt']})"] if e.get("appt") else []
    src.append(f"[{doc['title']}](../{doc['file']})")
    out += ["---", "", "Sources and index: " + ", ".join(src), ""]
    return "\n".join(out)


def render_quick(docs):
    out = ["# Quick reference", "",
           "Can the web behaviour be asked for on each platform? Yes: works like the web. Yes, differently: works with differences. Workaround: possible only as a workaround. No: no equivalent. Each row links to the page with the ticket text.", ""]
    for doc in docs:
        out += [f"## {doc['title']}", "", "| ARIA | What it does on the web | iOS (UIKit / SwiftUI) | Android (Views / Compose) | React Native | Flutter |", "| --- | --- | --- | --- | --- | --- |"]
        for e in doc["entries"]:
            p = e["platforms"]
            f = lambda k: FEAS_SHORT[p[k]["fidelity"]]
            out.append(f"| [{e['name']}](entries/{e['slug']}.md) | {e.get('web', '')} | {f('uikit')} / {f('swiftui')} | {f('android_views')} / {f('jetpack_compose')} | {f('react_native')} | {f('flutter')} |")
        out.append("")
    return "\n".join(out).rstrip("\n") + "\n"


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


def render_heard(docs):
    out = ["# Heard on devices", "",
           "Every screen-reader announcement logged against an entry, generated from the `heard` and `web_heard` fields in `data/`. Quotes are as transcribed at the time; the device, OS, screen reader and date are given with each.", ""]
    for doc in docs:
        out += [f"## {doc['title']}", ""]
        for e in doc["entries"]:
            rows = [("Web", h) for h in e.get("web_heard", [])]
            for key, label in PLATFORMS:
                rows += [(label, h) for h in e["platforms"][key].get("heard", [])]
            if not rows:
                continue
            out += [f"### {e['name']}", ""]
            out += [f"- **{label}:** {h}" for label, h in rows]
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
    next_number = [1]
    for stem, md in FILES:
        doc = yaml.safe_load((ROOT / "data" / f"{stem}.yaml").read_text())
        doc["file"] = md
        docs.append(doc)
        text = render(doc)
        target = ROOT / md
        if check:
            if not target.exists() or target.read_text() != text:
                stale.append(md)
        else:
            target.write_text(text)
            print(f"wrote {md} ({len(doc['entries'])} entries)")
        (ROOT / "entries").mkdir(exist_ok=True)
        for e in doc["entries"]:
            e["number"] = next_number[0]; next_number[0] += 1
            page = ROOT / "entries" / f"{e['slug']}.md"
            text = render_entry(e, doc)
            if check:
                if not page.exists() or page.read_text() != text:
                    stale.append(f"entries/{e['slug']}.md")
            else:
                page.write_text(text)
    (ROOT / "platforms").mkdir(exist_ok=True)
    for key, label in PLATFORMS:
        text = render_platform(key, label, docs)
        target = ROOT / "platforms" / f"{key.replace('_', '-')}.md"
        if check:
            if not target.exists() or target.read_text() != text:
                stale.append(str(target.relative_to(ROOT)))
        else:
            target.write_text(text)
    for name, fn in [("matrix.md", render_matrix), ("heard.md", render_heard), ("../quick-reference.md", render_quick)]:
        text = fn(docs)
        target = ROOT / "platforms" / name
        if check:
            if not target.exists() or target.read_text() != text:
                stale.append(f"platforms/{name}".replace("platforms/../", ""))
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
