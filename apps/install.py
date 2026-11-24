#!/usr/bin/env python3
"""Install the test apps on the phones from the builds already on disk.

  python3 apps/install.py ios swiftui|uikit|react-native|flutter
  python3 apps/install.py android jetpack-compose|android-views|react-native|flutter|all

Each app is given by the name of its folder in apps/, which is the name of its framework's folder in the guide. It
does not build. How to build each app is in apps/README.md.

The iPhone takes only three apps signed with a free developer account, and there are four test apps for it. So
when the iPhone is full, installing one removes another: the Flutter or React Native one first, since SwiftUI and
UIKit are the ones most often needed. Nothing is lost by that; installing an app again takes seconds.
"""
import re
import subprocess
import sys
from pathlib import Path

HERE = Path(__file__).parent
IPHONE = "B672D7B9-BC06-58A4-994D-00837D5FA865"
ADB = str(Path.home() / "Library/Android/sdk/platform-tools/adb")
IOS = {"swiftui": "swiftui/build/Build/Products/Debug-iphoneos/A11yProbeSwiftUI.app",
       "uikit": "uikit/build/Build/Products/Debug-iphoneos/A11yProbeUIKit.app",
       "react-native": "react-native/ios/build/Build/Products/Release-iphoneos/A11yProbeRN.app",
       "flutter": "flutter/build/ios/iphoneos/Runner.app"}
GIVE_WAY = ["flutter", "react-native", "uikit", "swiftui"]      # who makes room first when the iPhone is full
ANDROID = {"jetpack-compose": ["jetpack-compose/build/outputs/apk/debug/jetpack-compose-debug.apk"],
           "android-views": ["android-views/build/outputs/apk/debug/android-views-debug.apk"],
           "react-native": ["react-native/android/app/build/outputs/apk/release/app-release.apk"],
           "flutter": ["flutter/build/app/outputs/flutter-apk/app-release.apk"]}
# The end of each app's bundle identifier. These keep the short names the apps were first installed under, since
# changing one would put a second copy of the app on the phone.
BUNDLE = {"swiftui": "swiftui", "uikit": "uikit", "jetpack-compose": "compose", "android-views": "views",
          "react-native": "rn", "flutter": "flutter"}


def bundle(which):
    return "uk.co.craigabbott.a11yprobe." + BUNDLE[which]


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
                last = (out.strip().splitlines() or ["adb said nothing"])[-1]
                if code != 0:
                    sys.exit(f"{name}: {last}")
                print(f"{name}: {last}")
        return
    if which not in IOS:
        sys.exit(__doc__)
    app = HERE / IOS[which]
    if not app.exists():
        sys.exit(f"{IOS[which]} has not been built")
    code, out = run("xcrun", "devicectl", "device", "install", "app", "--device", IPHONE, str(app))
    if code != 0 and "maximum number of installed apps" in out:
        present = set(re.findall(r"uk\.co\.craigabbott\.a11yprobe\.(\w+)", out))
        other = next((name for name in GIVE_WAY if name != which and BUNDLE[name] in present), None)
        if other is None:
            sys.exit("the iPhone is full of apps from this developer account that are not these test apps; remove one by hand\n" + out.strip()[-500:])
        run("xcrun", "devicectl", "device", "uninstall", "app", "--device", IPHONE, bundle(other))
        print(f"removed the {other} app to make room")
        code, out = run("xcrun", "devicectl", "device", "install", "app", "--device", IPHONE, str(app))
    if code != 0:
        sys.exit(out.strip()[-700:])
    print(f"installed {bundle(which)}")


if __name__ == "__main__":
    main()
