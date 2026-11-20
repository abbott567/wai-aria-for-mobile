#!/usr/bin/env python3
"""Record what a screen reader says for one entry, and save it in that entry's evidence folder for the framework.

Runs the platform's raw recorder, tidies its output into the lines the evidence page prints, and writes
auto-walk.txt or auto-press-<label>.txt, with a header giving the device, the date and the method, into the
entry's own folder: src/attributes/<name>/<framework>/evidence/, or under src/roles/ for a role. For React Native and Flutter, which run on both phones, the
file goes one folder further in: evidence/ios/ or evidence/android/. A test by hand, manual.txt, lives in the same
folder and is never touched by this script. Then run `python3 src/build.py` to rebuild the pages.
The entry is given by its name, the same as its folder under src/attributes or src/roles.

  python3 src/apps/record.py web walk aria-live
  python3 src/apps/record.py compose walk aria-live
  python3 src/apps/record.py views press aria-live "Add item" [presses] [nth]
  python3 src/apps/record.py uikit walk aria-live --tunnel HOST PORT
  python3 src/apps/record.py swiftui press aria-live "Add item" [presses] [nth] --tunnel HOST PORT

The platforms, one per app and phone:
  web                              the web reference in Safari on this Mac
  swiftui, uikit                   the two iPhone-only apps
  compose, views                   the two Pixel-only apps
  rn-ios, rn-android               the React Native app on each phone
  flutter-ios, flutter-android     the Flutter app on each phone

A walk focuses every element of the entry in turn. A recording is of what the entry's own components announce: it
leaves out the test app's scaffolding, which is the title, Back and Guidance in the bar at the top of an app's screen,
and the section's heading on the web. A caption an app draws above an example, or the sentence that opens a section
of the web page, is kept as a comment, a line that starts with #, to name the example below it. A press focuses one
control, activates it `presses` times, moves away and comes back. `nth` picks between controls that share a label.

To record a lot at once, give `all` in place of the entry's name, and leave the label off a press:
  python3 src/apps/record.py compose walk all            every entry's screen, about half a minute each
  python3 src/apps/record.py compose press all           every control named on a `press:` line in an entry.yaml
  python3 src/apps/record.py compose press aria-checked  that one entry's `press:` controls
Add --missing to leave alone whatever has been recorded already, which is how to carry on after a stop.

Before recording: the phone or Mac needs its screen reader's captions on (see reviewing.md), and the
phones should be turned down, because the screen reader speaks. The web recorder takes over Safari and
VoiceOver for about a minute. The iPhone recorders need VoiceOver on, and a tunnel left running in another
terminal: `~/Library/Python/3.9/bin/pymobiledevice3 remote start-tunnel --native` prints the HOST and PORT
and needs no root. Run this script with the Python that has pymobiledevice3, which is /usr/bin/python3.
The iPhone holds three of the four apps at a time, so the one being recorded is installed first.
"""
import datetime
import os
import re
import subprocess
import sys
from pathlib import Path

HERE = Path(__file__).parent
SRC = HERE.parent
sys.path.insert(0, str(HERE))
from captions import captions      # the apps' own labels above their examples, which a walk keeps only as comments
ENTRY_FOLDERS = ("attributes", "roles")      # the aria- states and properties, and the roles


def entry_dirs():
    """Every entry's folder, from both of the folders they are kept in."""
    return [d for folder in ENTRY_FOLDERS for d in sorted((SRC / folder).iterdir()) if (d / "entry.yaml").exists()]


def entry_dir(entry):
    """The folder of the entry with this name, or None."""
    return next((SRC / folder / entry for folder in ENTRY_FOLDERS if (SRC / folder / entry / "entry.yaml").exists()), None)

ADB = str(Path.home() / "Library/Android/sdk/platform-tools/adb")
IPHONE = "B672D7B9-BC06-58A4-994D-00837D5FA865"
# platform -> (which phone's recorder, which probe app)
PLATFORMS = {"web": ("web", None), "swiftui": ("ios", "swiftui"), "uikit": ("ios", "uikit"), "compose": ("android", "compose"), "views": ("android", "views"),
             "rn-ios": ("ios", "rn"), "rn-android": ("android", "rn"), "flutter-ios": ("ios", "flutter"), "flutter-android": ("android", "flutter")}
# platform -> where its recordings are kept inside an entry's folder: the framework's folder, and for the two
# frameworks that run on both phones, the operating system's folder inside that framework's evidence folder
FOLDERS = {"web": ("web", None), "swiftui": ("swiftui", None), "uikit": ("uikit", None), "compose": ("compose", None), "views": ("views", None),
           "rn-ios": ("react-native", "ios"), "rn-android": ("react-native", "android"),
           "flutter-ios": ("flutter", "ios"), "flutter-android": ("flutter", "android")}
METHODS = {
    ("web", "walk"): "VoiceOver's last phrase, read over AppleScript as the cursor moved",
    ("web", "press"): "VoiceOver's last phrase, read over AppleScript; activated with VoiceOver's own action",
    ("ios", "walk"): "VoiceOver's Caption Panel, read by OCR; focus moved by the in-app driver",
    ("ios", "press"): "VoiceOver's Caption Panel, read by OCR; activated by the in-app driver, not by a double tap",
    ("android", "walk"): "TalkBack's own log; focus moved by the instrumentation walker",
    ("android", "press"): "TalkBack's own log; clicked by the instrumentation walker",
}


def sh(*cmd):
    return subprocess.run(cmd, capture_output=True, text=True).stdout


def device(platform):
    """The device, operating system and screen reader, as the evidence page prints them."""
    if platform == "android":
        model = sh(ADB, "shell", "getprop", "ro.product.model").strip()
        release = sh(ADB, "shell", "getprop", "ro.build.version.release").strip()
        m = re.search(r"versionName=(\d+(?:\.\d+){0,2})", sh(ADB, "shell", "dumpsys", "package", "com.google.android.marvin.talkback"))
        return f"{model}, Android {release}, TalkBack {m.group(1) if m else 'version unknown'}"
    if platform == "ios":
        info = sh("xcrun", "devicectl", "device", "info", "details", "--device", IPHONE)
        name = re.search(r"marketingName: (.+)", info)
        version = re.search(r"osVersionNumber: (.+)", info)
        return f"{name.group(1).strip() if name else 'iPhone'}, iOS {version.group(1).strip() if version else 'version unknown'}, VoiceOver"
    return f"Safari on macOS {sh('sw_vers', '-productVersion').strip()}, VoiceOver"


def dedupe(lines):
    out = []
    for l in lines:
        if l and (not out or out[-1] != l):
            out.append(l)
    return out


def between(lines, start, end):
    """The lines after the first one starting with `start`, up to the first one starting with `end`."""
    out, on = [], False
    for l in lines:
        if not on:
            on = l.startswith(start)
        elif l.startswith(end):
            break
        else:
            out.append(l)
    return out


# ---- tidying the raw output of each recorder --------------------------------------------------------

def android_text(l):
    m = re.match(r"(TYPE_[A-Z_]+|EVENT_SPEAK_HINT):  ttsOutput= (.*)", l)
    if not m:
        return None
    return f"(hint) {m.group(2).strip()}" if m.group(1) == "EVENT_SPEAK_HINT" else m.group(2).strip()


def groups(lines):
    """The lines split at each marker: [(marker, [the lines after it, up to the next marker])]."""
    out = [("", [])]
    for l in lines:
        if l.startswith("MARK "):
            out.append((l, []))
        else:
            out[-1][1].append(l)
    return out


def android_said(lines):
    """What TalkBack said, with each hint moved to after the element it belongs to. TalkBack's log gives the hint first."""
    out, hints, last = [], [], None
    for t in filter(None, map(android_text, lines)):
        if t.startswith("(hint)"):
            hints.append(t)
        elif t != last:      # the same phrase twice running is heard once: the second cuts the first off as it starts
            out += [t] + hints
            hints, last = [], t
    return dedupe(out + hints)


def is_title(marker, entry):
    """Whether a walker's focus marker is for the screen's own title: the entry's name, in the bar at the top."""
    m = re.fullmatch(r'MARK focus "(.*)" class=\S*', marker) or re.fullmatch(r"MARK focus (.*)", marker)
    return bool(m) and m.group(1).strip().lower() == entry.lower()


def captions_as_comments(lines, caps):
    """A walk's lines with each of the app's captions turned into a comment: "# Use Toggle".

    A caption is the app's own label above an example. The screen reader reads it as it passes, but it is not
    something the component announced, so it is kept only as a comment that names the example below it.
    Done last, after the lines are tidied.
    """
    return ["# " + l if l in caps else l for l in lines]


def android_walk(raw, entry, caps=()):
    parts = groups(between(raw, "MARK walk start", "MARK walk end"))
    # A walk is of the entry's own components. The bar at the top of the screen is the app's scaffolding, the same on
    # every screen: the walker already passes Back and Guidance by, and the title it stops on first is left out here.
    first = next((i for i, (marker, _) in enumerate(parts) if marker.startswith("MARK focus ")), None)
    if first is not None and is_title(parts[first][0], entry):
        del parts[first]
    return captions_as_comments(dedupe([t for _, lines in parts for t in android_said(lines)]), caps)


def without_title(said, entry):
    """What TalkBack said on the screen's title, without the title itself: usually nothing, sometimes "Out of list".

    After a press the walker moves focus away and back, and the title is where it moves to. The title is the app's
    scaffolding, not the entry's, so it is left out. What TalkBack adds as focus leaves the control is kept.
    """
    return re.sub(rf"^{re.escape(entry)}(?:\. Heading)?(?:\. |$)", "", said, flags=re.I)


def android_press(raw, entry, caps=()):
    start = next((i for i, l in enumerate(raw) if l.startswith("MARK click start")), None)
    if start is None or not any(l.startswith('MARK click "') for l in raw):
        return []
    lines, focused, tag, clicked = [], [], "[focused]", False
    for marker, after in groups(raw[start:]):
        said = android_said(after)
        if marker.startswith("MARK click end"):
            break
        if marker.startswith('MARK click "'):
            if not clicked:          # what was said as the control took focus, before the first press
                lines += focused
            clicked = True
            lines += [f"[activated] {said[0]}"] + said[1:] if said else ["[activated]"]
        elif marker.startswith("MARK refocus elsewhere"):
            tag = "[moved away]"
            lines += said            # anything still arriving from the press
        elif marker.startswith("MARK refocus target"):
            tag = "[moved away and back]"
            lines += said
        elif marker.startswith("MARK focus") and said:
            if tag == "[moved away]" and is_title(marker, entry):
                said = [without_title(said[0], entry)] + said[1:]
                if not said[0]:
                    continue         # only the title was said: nothing of the entry's own
            tagged = [f"{tag} {said[0]}"] + said[1:]
            if clicked:
                lines += tagged
            else:
                focused = tagged     # only the last focus before the press is the control itself
    return lines


LOOKALIKE = str.maketrans({"I": "l", "|": "l", "0": "O"})   # letters OCR cannot tell apart in the Caption Panel's font


def ios_caption(caption, label):
    """An OCR'd caption with its look-alike letters put right, using the element's own label from the driver's marker.

    Only a word that matches a word of the label once I, l and | are treated as one letter, 0 and O as another, and
    capitals as small letters, is changed, and only to the label's spelling: "Ulkit" to "UIKit", "O items" to
    "0 items". The panel underlines
    the last word spoken, which OCR can read as a trailing mark, so that is dropped too.
    """
    caption = re.sub(r"\s*[®©°]+$", "", caption.strip())
    same = lambda w: w.translate(LOOKALIKE).lower()
    known = {same(w): w for w in re.findall(r"[\w|]+", label or "")}
    caption = re.sub(r"[\w|]+", lambda m: known.get(same(m.group(0)), m.group(0)), caption)
    # A thin first letter at the very start of the panel can be lost altogether: "tem" for "Item".
    first, lead = re.match(r"[\w|]+", caption), re.match(r"[\w|]+", label or "")
    if first and lead and lead.group(0)[0] in "Il" and len(first.group(0)) > 1 and same(first.group(0)) == same(lead.group(0)[1:]):
        caption = lead.group(0) + caption[first.end():]
    return caption


def ios_said(raw):
    """(marker, caption) for each caption line, the caption corrected against the label in the marker before it."""
    out, label, marker = [], "", ""
    for l in raw:
        if l.startswith("MARK "):
            marker = l
            if l.startswith("MARK focus "):
                label = l[len("MARK focus "):]
        elif l.startswith("    VoiceOver: "):
            out.append((marker, ios_caption(l[len("    VoiceOver: "):], label)))
    return out


def ios_walk(raw, entry, caps=()):
    heard = ios_said(between(raw, "MARK walk start", "MARK walk end"))
    if not any(caption for _, caption in heard):          # every caption empty: VoiceOver or its Caption Panel is off
        return []
    # The screen's title, which the driver stops on first, is the app's scaffolding and not part of the entry: see android_walk.
    first = next((i for i, (marker, _) in enumerate(heard) if marker.startswith("MARK focus ")), None)
    if first is not None and is_title(heard[first][0], entry):
        last = first
        while last + 1 < len(heard) and heard[last + 1][0] == heard[first][0]:
            last += 1
        del heard[first:last + 1]
    said = [caption for _, caption in heard]
    if said:   # VoiceOver can say the app's name as it opens, in front of the first element
        # The names are "ARIA SwiftUI" and so on. The captions are read by OCR, which can take an I for an l and a
        # capital for a small letter. Switching from one probe to another, VoiceOver can say both names.
        said[0] = re.sub(r"^(?:AR[il|]A (?:Sw[il|]ftU[il|]|U[il|]k[il|]t|RN|Flutter),? )+", "", said[0], flags=re.I)
    return captions_as_comments(dedupe(said), caps)


def ios_press(raw, entry, caps=()):
    if any(l.startswith("MARK activate end, not found") for l in raw):
        return []
    tag = lambda marker: "[activated]" if marker.startswith("MARK press") else "[moved away and back]" if marker.startswith("MARK refocus") else "[focused]"
    said = ios_said(raw)
    if not any(caption for _, caption in said):          # every caption empty: VoiceOver or its Caption Panel is off
        return []
    return [f"{tag(marker)} {caption}".rstrip() for marker, caption in said]


def web_walk(raw, entry, caps=()):
    # With one entry on the page, the first level 2 heading is the entry's own; it runs to the end of its region.
    start = next((i for i, l in enumerate(raw) if l.startswith("heading level 2 ")), None)
    if start is None:
        return []
    name = raw[start][len("heading level 2 "):]
    out = []
    for l in raw[start + 1:]:      # the section's heading and the end of its region are the page's scaffolding, as a screen's title is
        if "End of reference page" in l or l == f"end of {name} region":
            break
        out.append(l)
    return captions_as_comments(dedupe(out), caps)


def web_press(raw, entry, caps=()):
    lines = []
    for l in raw:
        m = re.match(r"(focused|after press \d+|refocus): ?(.*)", l)
        if m:
            tag = {"focused": "[focused]", "refocus": "[moved away and back]"}.get(m.group(1), "[activated]")
            lines.append(f"{tag} {m.group(2)}".rstrip())
    return lines


TIDY = {("android", "walk"): android_walk, ("android", "press"): android_press, ("ios", "walk"): ios_walk,
        ("ios", "press"): ios_press, ("web", "walk"): web_walk, ("web", "press"): web_press}


# ---- running ----------------------------------------------------------------------------------------

def entry_names():
    """Every entry's name, in the guide's order."""
    import yaml
    numbered = [(yaml.safe_load((d / "entry.yaml").read_text())["number"], d.name) for d in entry_dirs()]
    return [name for _, name in sorted(numbered)]


def press_labels(entry):
    """The controls to press on an entry's screen: its `press:` line in entry.yaml."""
    import yaml
    return yaml.safe_load((entry_dir(entry) / "entry.yaml").read_text()).get("press") or []


def saved_as(name, entry, kind, label=None, nth=1):
    """The file one recording is saved in: auto-walk.txt, or auto-press-<label>.txt with -2, -3 for a later
    control of the same label, in the entry's evidence folder for this platform."""
    framework, system = FOLDERS[name]
    folder = entry_dir(entry) / framework / "evidence"
    if system:
        folder = folder / system
    if kind == "walk":
        return folder / "auto-walk.txt"
    slug = re.sub(r"-+", "-", re.sub(r"[^a-z0-9]", "-", label.lower())).strip("-")
    return folder / ("auto-press-" + "-".join(x for x in (slug, str(nth) if nth > 1 else None) if x) + ".txt")


def prepare(name, tunnel):
    """Get the phone ready once, and say what it is: device, operating system and screen reader."""
    platform, probe = PLATFORMS[name]
    if platform == "ios":
        if not tunnel or len(tunnel) != 2:
            sys.exit("the iPhone needs --tunnel HOST PORT, from `~/Library/Python/3.9/bin/pymobiledevice3 remote start-tunnel --native`")
        installed = subprocess.run([sys.executable, str(HERE / "install.py"), "ios", probe], capture_output=True, text=True)
        if installed.returncode != 0:
            sys.exit(installed.stderr.strip() or installed.stdout.strip())
    if platform == "android" and "isKeyguardShowing=true" in sh(ADB, "shell", "dumpsys", "window"):
        # The walker would wake the phone and record the lock screen, PIN pad and all, in place of the entry.
        sys.exit("the Pixel is locked. Unlock it and run this again")
    return device(platform)


def record(name, kind, entry, where, tunnel=None, label=None, presses=1, nth=1):
    """Make one recording and save it. Returns (the saved file or None, its lines or the reason there is none)."""
    platform, probe = PLATFORMS[name]
    extra = [str(presses), str(nth)]
    if platform == "android":
        cmd = [str(HERE / "android" / "talkback-run.sh")] + (["walk", entry] if kind == "walk" else ["click", entry, label] + extra)
    elif platform == "web":
        cmd = [str(HERE / "web" / "voiceover-mac-transcript.sh")] + (["walk", entry] if kind == "walk" else ["activate", entry, label] + extra)
    else:
        cmd = [sys.executable, str(HERE / "ios" / "voiceover-transcript.py"), *tunnel] + (["walk", entry] if kind == "walk" else ["activate", entry, label] + extra)
    done = subprocess.run(cmd, capture_output=True, text=True, env=dict(os.environ, PROBE=probe or ""))
    raw = done.stdout.splitlines()
    if done.returncode != 0 and not raw:
        return None, done.stderr.strip()[-600:] or "the recorder failed"
    if kind == "press" and any("target not found" in l or "activate end, not found" in l for l in raw):
        return None, NOT_THERE
    lines = TIDY[platform, kind](raw, entry, captions(FOLDERS[name][0]))
    if not lines:
        return None, ("nothing usable was recorded. Is the screen reader on, with its captions or log enabled? On the iPhone, empty lines after\n"
                      "each marker mean VoiceOver or its Caption Panel is switched off. The end of the raw output:\n" + "\n".join(raw[-25:]))
    header = [f"# device: {where}", f"# date: {datetime.date.today().isoformat()}", f"# method: {METHODS[platform, kind]}"]
    if kind == "press":
        header.append("# target: " + label + (f" (number {nth})" if nth > 1 else ""))
    out = saved_as(name, entry, kind, label, nth)
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text("\n".join(header + lines) + "\n")
    return out, lines


NOT_THERE = "no control with that label on this screen"
MOST_ALIKE = 4          # the most controls sharing one label that a batch of presses will look for on one screen


def alike(name, entry, label):
    """How many controls on the entry's screen carry this label, going by the walk already recorded there."""
    walk = saved_as(name, entry, "walk")
    if not walk.exists():
        return MOST_ALIKE       # not walked yet, so try each until one is missing
    said = [l for l in walk.read_text().splitlines() if not l.startswith(("#", "(hint)"))]
    return max(1, min(MOST_ALIKE, sum(label.lower() in l.lower() for l in said)))


def record_many(name, kind, entries, where, tunnel, missing_only):
    """Walk, or press the listed controls of, each entry in turn, carrying on past a failure. Returns how many failed."""
    saved, failed, absent, in_a_row = 0, [], [], 0
    def note(text):
        print(text, file=sys.stderr, flush=True)
    for i, entry in enumerate(entries, start=1):
        jobs = [(None, 1)] if kind == "walk" else [(label, nth) for label in press_labels(entry) for nth in range(1, alike(name, entry, label) + 1)]
        gone = set()            # labels that have run out of controls on this screen
        for label, nth in jobs:
            if label in gone:
                continue
            what = entry if kind == "walk" else f"{entry}, {label}" + (f" (number {nth})" if nth > 1 else "")
            file = saved_as(name, entry, kind, label, nth)
            if missing_only and file.exists():
                continue
            out, result = record(name, kind, entry, where, tunnel, label, 1, nth)
            if out:
                saved, in_a_row = saved + 1, 0
                note(f"[{i}/{len(entries)}] {what}: {len(result)} lines")
            elif result == NOT_THERE:
                gone.add(label)
                if nth == 1:
                    absent.append(what)
                    note(f"[{i}/{len(entries)}] {what}: not on this screen")
            else:
                failed.append(what)
                in_a_row += 1
                note(f"[{i}/{len(entries)}] {what}: FAILED\n{result}")
                if in_a_row == 3:
                    note("three failures in a row, so stopping. Is the phone unlocked, with its screen reader on?")
                    break
        else:
            continue
        break
    note(f"{name} {kind}: saved {saved}" + (f"; failed: {'; '.join(failed)}" if failed else "") + (f"; not on the screen: {'; '.join(absent)}" if absent else ""))
    return len(failed)


def main():
    args = sys.argv[1:]
    tunnel = None
    if "--tunnel" in args:
        i = args.index("--tunnel")
        tunnel, args = args[i + 1:i + 3], args[:i]
    missing_only = "--missing" in args
    args = [a for a in args if a != "--missing"]
    if len(args) < 3 or args[0] not in PLATFORMS or args[1] not in ("walk", "press"):
        sys.exit(__doc__)
    name, kind, entry, rest = args[0], args[1], args[2], args[3:]     # name is the app and phone, which decides the folder
    if entry != "all" and not entry_dir(entry):
        near = sorted(d.name for d in entry_dirs() if entry.lower() in d.name)
        sys.exit(f"no entry named {entry!r} under {SRC / 'attributes'} or {SRC / 'roles'}" + (f"; did you mean {', '.join(near)}?" if near else "; the names are the folder names there"))
    if kind == "press" and not rest and entry != "all" and not press_labels(entry):
        sys.exit(f"press needs the label of the control, because {entry} has no `press:` line in its entry.yaml")

    where = prepare(name, tunnel)
    if entry == "all" or (kind == "press" and not rest):
        entries = entry_names() if entry == "all" else [entry]
        print(f"recording {len(entries)} {'entries' if len(entries) > 1 else 'entry'} on {where} ...", file=sys.stderr, flush=True)
        failures = record_many(name, kind, entries, where, tunnel, missing_only)
        print("now run python3 src/build.py", file=sys.stderr)
        sys.exit(1 if failures else 0)

    print(f"recording {entry} on {where} ...", file=sys.stderr)
    label = rest[0] if kind == "press" else None
    presses = int(rest[1]) if kind == "press" and len(rest) > 1 else 1
    nth = int(rest[2]) if kind == "press" and len(rest) > 2 else 1
    out, result = record(name, kind, entry, where, tunnel, label, presses, nth)
    if not out:
        sys.exit(result)
    print("\n".join(result))
    print(f"saved {out.relative_to(HERE.parent.parent)}; now run python3 src/build.py", file=sys.stderr)


if __name__ == "__main__":
    main()
