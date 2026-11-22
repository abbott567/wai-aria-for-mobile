#!/usr/bin/env python3
"""Put the shared recorder driver into the React Native and Flutter iOS apps.

The driver has to be compiled into each app. Its one true copy is ProbeDriver.swift beside this script; this
replaces the block between the '// >>> ProbeDriver' and '// <<< ProbeDriver' lines in each app's delegate file,
or adds the block if it is not there yet. Run it after editing ProbeDriver.swift, then rebuild the apps.
"""
from pathlib import Path

HERE = Path(__file__).parent
driver = (HERE / "ProbeDriver.swift").read_text().strip() + "\n"
START, END = "// >>> ProbeDriver", "// <<< ProbeDriver"
for target in ("react-native/ios/A11yProbeRN/SceneDelegate.swift", "flutter/ios/Runner/AppDelegate.swift"):
    path = HERE.parent / target
    if not path.exists():
        print(f"skipped {target}: not there")
        continue
    text = path.read_text()
    if START in text:
        text = text[:text.index(START)].rstrip() + "\n\n" + driver + text[text.index(END) + len(END):].lstrip("\n")
    else:
        text = text.rstrip() + "\n\n" + driver
    path.write_text(text)
    print(f"updated {target}")
