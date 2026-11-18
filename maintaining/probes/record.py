#!/usr/bin/env python3
"""Record what a screen reader says for one entry, and save it in that entry's recordings folder.

Runs the platform's raw recorder, tidies its output into the lines the evidence page prints, and writes
maintaining/entries/<name>/recordings/<platform>-walk.txt or <platform>-press-....txt with a header
giving the device, the date and the method. Then run `python3 maintaining/build.py` to rebuild the pages.
The entry is given by its name, the same as its folder under maintaining/entries.

  python3 maintaining/probes/record.py android walk aria-live
  python3 maintaining/probes/record.py android press aria-live views "Add item" [presses] [nth]
  python3 maintaining/probes/record.py web walk aria-live
  python3 maintaining/probes/record.py web press aria-live "Add item" [presses]
  python3 maintaining/probes/record.py ios walk aria-live --tunnel HOST PORT
  python3 maintaining/probes/record.py ios press aria-live uikit "Add item" [presses] [nth] --tunnel HOST PORT
  python3 maintaining/probes/record.py rn-android walk aria-live
  python3 maintaining/probes/record.py flutter-android press aria-live "Add item" [presses] [nth]
  python3 maintaining/probes/record.py rn-ios walk aria-live --tunnel HOST PORT
  python3 maintaining/probes/record.py flutter-ios press aria-live "Add item" [presses] [nth] --tunnel HOST PORT

The platforms are web, ios and android for the native probes, and rn-ios, rn-android, flutter-ios and
flutter-android for the React Native and Flutter probes.

A walk focuses every element on the entry's screen in turn. A press focuses one control, activates it
`presses` times, moves away and comes back. In the native apps the control is found under its framework's
heading (swiftui or uikit; compose or views). The React Native and Flutter apps have one framework each, so
no heading is given. `nth` picks between controls that share a label.

Before recording: the phone or Mac needs its screen reader's captions on (see reviewing.md), and the
phones should be turned down, because the screen reader speaks. The web recorder takes over Safari and
VoiceOver for about a minute. The iOS recorder needs VoiceOver on, and a tunnel left running in another
terminal: `~/Library/Python/3.9/bin/pymobiledevice3 remote start-tunnel --native` prints the HOST and PORT
and needs no root. Run this script with the Python that has pymobiledevice3, which is /usr/bin/python3.
"""
import datetime
import os
import re
import subprocess
import sys
from pathlib import Path

HERE = Path(__file__).parent
ENTRIES = HERE.parent / "entries"
ADB = str(Path.home() / "Library/Android/sdk/platform-tools/adb")
IPHONE = "B672D7B9-BC06-58A4-994D-00837D5FA865"
FRAMEWORKS = {"ios": {"swiftui": "SwiftUI", "uikit": "UIKit"}, "android": {"compose": "Jetpack Compose", "views": "Android Views"}}
# platform -> (which phone's recorder, which probe app)
PLATFORMS = {"web": ("web", None), "ios": ("ios", "native"), "android": ("android", "native"),
             "rn-ios": ("ios", "rn"), "rn-android": ("android", "rn"), "flutter-ios": ("ios", "flutter"), "flutter-android": ("android", "flutter")}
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


def android_walk(raw, entry):
    return dedupe([t for t in map(android_text, between(raw, "MARK walk start", "MARK walk end")) if t])


def android_press(raw, entry):
    idx = next((i for i, l in enumerate(raw) if l.startswith('MARK click "')), None)
    if idx is None:
        return []
    before = [t for t in map(android_text, raw[:idx]) if t and not t.startswith("(hint)")]
    lines, pending = ([f"[focused] {before[-1]}"] if before else []), "[activated]"
    for l in raw[idx + 1:]:
        if l.startswith("MARK refocus elsewhere"):
            pending = "[moved away]"
        elif l.startswith("MARK refocus target"):
            pending = "[back]"
        elif l.startswith("MARK click end"):
            break
        else:
            t = android_text(l)
            if t:
                lines.append(f"{pending} {t}" if pending else t)
                pending = None
    return dedupe(lines)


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
    return re.sub(r"[\w|]+", lambda m: known.get(same(m.group(0)), m.group(0)), caption)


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


def ios_walk(raw, entry):
    said = [caption for _, caption in ios_said(between(raw, "MARK walk start", "MARK walk end"))]
    if said:   # VoiceOver can say the app's name as it opens, in front of the first element
        said[0] = re.sub(r"^A11y probe( RN| Flutter)?, ", "", said[0])
    return dedupe(said)


def ios_press(raw, entry):
    if any(l.startswith("MARK activate end, not found") for l in raw):
        return []
    tag = lambda marker: "[activated]" if marker.startswith("MARK press") else "[moved away and back]" if marker.startswith("MARK refocus") else "[focused]"
    return [f"{tag(marker)} {caption}".rstrip() for marker, caption in ios_said(raw)]


def web_walk(raw, entry):
    # With one entry on the page, the first level 2 heading is the entry's own; it runs to the end of its region.
    start = next((i for i, l in enumerate(raw) if l.startswith("heading level 2 ")), None)
    if start is None:
        return []
    name = raw[start][len("heading level 2 "):]
    out = []
    for l in raw[start:]:
        if "End of reference page" in l:
            break
        out.append(l)
        if l == f"end of {name} region":
            break
    return dedupe(out)


def web_press(raw, entry):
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

def main():
    args = sys.argv[1:]
    tunnel = None
    if "--tunnel" in args:
        i = args.index("--tunnel")
        tunnel, args = args[i + 1:i + 3], args[:i]
    if len(args) < 3 or args[0] not in PLATFORMS or args[1] not in ("walk", "press"):
        sys.exit(__doc__)
    name, kind, entry, rest = args[0], args[1], args[2], args[3:]     # name is what the recording file is called after
    platform, probe = PLATFORMS[name]                                # platform is the phone's recorder: web, ios or android
    folder = ENTRIES / entry
    if not (folder / "entry.yaml").exists():
        near = sorted(d.name for d in ENTRIES.iterdir() if d.is_dir() and entry.lower() in d.name)
        sys.exit(f"no entry named {entry!r} under {ENTRIES}" + (f"; did you mean {', '.join(near)}?" if near else "; the names are the folder names there"))
    framework = None
    if kind == "press":
        if probe == "native":
            if not rest or rest[0].lower() not in FRAMEWORKS[platform]:
                sys.exit(f"press on {platform} needs a framework: " + " or ".join(FRAMEWORKS[platform]))
            framework, rest = rest[0].lower(), rest[1:]
        if not rest:
            sys.exit("press needs the label of the control")
    label, extra = (rest[0], rest[1:]) if kind == "press" else (None, rest)

    env = dict(os.environ, PROBE=probe or "native")
    if platform == "android":
        cmd = [str(HERE / "android" / "talkback-run.sh")] + (["walk", entry] if kind == "walk" else ["click", entry, framework or "any", label] + extra)
    elif platform == "web":
        cmd = [str(HERE / "web" / "voiceover-mac-transcript.sh")] + (["walk", entry] if kind == "walk" else ["activate", entry, label] + extra)
    else:
        if not tunnel or len(tunnel) != 2:
            sys.exit("ios needs --tunnel HOST PORT, from `~/Library/Python/3.9/bin/pymobiledevice3 remote start-tunnel --native`")
        cmd = [sys.executable, str(HERE / "ios" / "voiceover-transcript.py"), *tunnel] + (["walk", entry] if kind == "walk" else ["activate", entry] + ([framework] if framework else []) + [label] + extra)

    where = device(platform)
    print(f"recording {entry} on {where} ...", file=sys.stderr)
    done = subprocess.run(cmd, capture_output=True, text=True, env=env)
    raw = done.stdout.splitlines()
    if done.returncode != 0 and not raw:
        sys.exit(done.stderr.strip()[-600:] or "the recorder failed")
    lines = TIDY[platform, kind](raw, entry)
    if not lines:
        print("\n".join(raw[-25:]), file=sys.stderr)
        sys.exit("nothing usable was recorded; the raw output is above. Is the screen reader on, with its captions or log enabled?")

    header = [f"# device: {where}", f"# date: {datetime.date.today().isoformat()}", f"# method: {METHODS[platform, kind]}"]
    if kind == "walk":
        file = f"{name}-walk.txt"
    else:
        slug = re.sub(r"-+", "-", re.sub(r"[^a-z0-9]", "-", label.lower())).strip("-")
        nth = extra[1] if len(extra) > 1 and extra[1] != "1" else None
        file = f"{name}-press-" + "-".join(x for x in (framework, slug, nth) if x) + ".txt"
        header.append("# target: " + (f"{FRAMEWORKS[platform][framework]}: " if framework else "") + label + (f" (number {nth})" if nth else ""))
    out = folder / "recordings" / file
    out.parent.mkdir(exist_ok=True)
    out.write_text("\n".join(header + lines) + "\n")
    print("\n".join(lines))
    print(f"saved {out.relative_to(HERE.parent.parent)}; now run python3 maintaining/build.py", file=sys.stderr)


if __name__ == "__main__":
    main()
