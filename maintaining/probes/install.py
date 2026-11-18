#!/usr/bin/env python3
"""Install the probe apps on the phones from the builds already on disk.

  python3 maintaining/probes/install.py ios swiftui|uikit|rn|flutter
  python3 maintaining/probes/install.py android compose|views|rn|flutter|all

It does not build. How to build each app is in maintaining/README.md.

The iPhone takes only three apps signed with a free developer account, and there are four probe apps. So when
the iPhone is full, installing one removes another: the Flutter or React Native one first, since SwiftUI and
UIKit are the ones most often needed. Nothing is lost by that; installing an app again takes seconds.
"""
import re
import subprocess
import sys
from pathlib import Path

HERE = Path(__file__).parent
IPHONE = "B672D7B9-BC06-58A4-994D-00837D5FA865"
ADB = str(Path.home() / "Library/Android/sdk/platform-tools/adb")
IOS = {"swiftui": "ios/build/Build/Products/Debug-iphoneos/A11yProbeSwiftUI.app",
       "uikit": "ios/build/Build/Products/Debug-iphoneos/A11yProbeUIKit.app",
       "rn": "react-native/ios/build/Build/Products/Release-iphoneos/A11yProbeRN.app",
       "flutter": "flutter/build/ios/iphoneos/Runner.app"}
GIVE_WAY = ["flutter", "rn", "uikit", "swiftui"]      # who makes room first when the iPhone is full
ANDROID = {"compose": ["android/app/build/outputs/apk/debug/app-debug.apk", "android/app/build/outputs/apk/androidTest/debug/app-debug-androidTest.apk"],
           "views": ["android/views/build/outputs/apk/debug/views-debug.apk"],
           "rn": ["react-native/android/app/build/outputs/apk/release/app-release.apk"],
           "flutter": ["flutter/build/app/outputs/flutter-apk/app-release.apk"]}


def bundle(which):
    return "uk.co.craigabbott.a11yprobe." + which


def run(*cmd):
    done = subprocess.run(cmd, capture_output=True, text=True)
    return done.returncode, (done.stdout + done.stderr)


def main():
    if len(sys.argv) != 3 or sys.argv[1] not in ("ios", "android"):
        sys.exit(__doc__)
    phone, which = sys.argv[1], sys.argv[2]
    if phone == "android":
        if which not in ANDROID and which != "all":
            sys.exit(__doc__)
        for name in (ANDROID if which == "all" else [which]):
            for apk in ANDROID[name]:
                if not (HERE / apk).exists():
                    sys.exit(f"{apk} has not been built")
                code, out = run(ADB, "install", "-r", str(HERE / apk))
                print(f"{name}: {out.strip().splitlines()[-1]}")
        return
    if which not in IOS:
        sys.exit(__doc__)
    app = HERE / IOS[which]
    if not app.exists():
        sys.exit(f"{IOS[which]} has not been built")
    code, out = run("xcrun", "devicectl", "device", "install", "app", "--device", IPHONE, str(app))
    if code != 0 and "maximum number of installed apps" in out:
        present = set(re.findall(r"uk\.co\.craigabbott\.a11yprobe\.(\w+)", out))
        other = next((name for name in GIVE_WAY if name != which and name in present), None)
        if other is None:
            sys.exit("the iPhone is full of apps from this developer account that are not probes; remove one by hand\n" + out.strip()[-500:])
        run("xcrun", "devicectl", "device", "uninstall", "app", "--device", IPHONE, bundle(other))
        print(f"removed the {other} probe to make room")
        code, out = run("xcrun", "devicectl", "device", "install", "app", "--device", IPHONE, str(app))
    if code != 0:
        sys.exit(out.strip()[-700:])
    print(f"installed {bundle(which)}")


if __name__ == "__main__":
    main()
