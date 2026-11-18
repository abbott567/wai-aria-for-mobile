#!/usr/bin/env python3
"""Install the probe apps on the phones from the builds already on disk.

  python3 maintaining/probes/install.py ios native|rn|flutter
  python3 maintaining/probes/install.py android native|rn|flutter|all

It does not build. How to build each app is in maintaining/README.md.

The iPhone takes only three apps signed with a free developer account, and one slot is already used by
another app of Craig's. So the native probe stays, and only one of the React Native and Flutter probes can be
installed at a time: installing one removes the other. Nothing is lost by that; installing it again takes seconds.
"""
import subprocess
import sys
from pathlib import Path

HERE = Path(__file__).parent
IPHONE = "B672D7B9-BC06-58A4-994D-00837D5FA865"
ADB = str(Path.home() / "Library/Android/sdk/platform-tools/adb")
IOS = {"native": ("uk.co.craigabbott.a11yprobe", "ios/build/Build/Products/Debug-iphoneos/A11yProbe.app"),
       "rn": ("uk.co.craigabbott.a11yprobe.rn", "react-native/ios/build/Build/Products/Release-iphoneos/A11yProbeRN.app"),
       "flutter": ("uk.co.craigabbott.a11yprobe.flutter", "flutter/build/ios/iphoneos/Runner.app")}
ANDROID = {"native": ["android/app/build/outputs/apk/debug/app-debug.apk", "android/app/build/outputs/apk/androidTest/debug/app-debug-androidTest.apk"],
           "rn": ["react-native/android/app/build/outputs/apk/release/app-release.apk"],
           "flutter": ["flutter/build/app/outputs/flutter-apk/app-release.apk"]}


def run(*cmd):
    done = subprocess.run(cmd, capture_output=True, text=True)
    return done.returncode, (done.stdout + done.stderr)


def main():
    if len(sys.argv) != 3 or sys.argv[1] not in ("ios", "android") or sys.argv[2] not in ("native", "rn", "flutter", "all"):
        sys.exit(__doc__)
    phone, which = sys.argv[1], sys.argv[2]
    if phone == "android":
        for name in (ANDROID if which == "all" else [which]):
            for apk in ANDROID[name]:
                if not (HERE / apk).exists():
                    sys.exit(f"{apk} has not been built")
                code, out = run(ADB, "install", "-r", str(HERE / apk))
                print(f"{name}: {out.strip().splitlines()[-1]}")
        return
    if which == "all":
        sys.exit("the iPhone cannot hold all three: install native, and one of rn and flutter")
    bundle, app = IOS[which]
    if not (HERE / app).exists():
        sys.exit(f"{app} has not been built")
    if which != "native":
        other = IOS["flutter" if which == "rn" else "rn"][0]
        code, out = run("xcrun", "devicectl", "device", "uninstall", "app", "--device", IPHONE, other)
        if code == 0:
            print(f"removed {other} to make room")
    code, out = run("xcrun", "devicectl", "device", "install", "app", "--device", IPHONE, str(HERE / app))
    if code != 0:
        sys.exit(out.strip()[-700:])
    print(f"installed {bundle}")


if __name__ == "__main__":
    main()
