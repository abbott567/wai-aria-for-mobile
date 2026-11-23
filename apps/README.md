# The test apps

Six apps, one for each framework, and a web page with the same examples in plain HTML and ARIA. Each has a home list of the attributes the guide covers and one screen for each attribute.

Each app's folder has the same name as its framework's folder in each attribute under [attributes/](../attributes/). Each folder holds the whole app, with its own project to build it.

| App | Framework | Runs on | Folder |
| --- | --- | --- | --- |
| ARIA SwiftUI | SwiftUI | iPhone | `swiftui/` |
| ARIA UIKit | UIKit | iPhone | `uikit/` |
| ARIA Compose | Jetpack Compose | Pixel | `jetpack-compose/` |
| ARIA Views | Android Views | Pixel | `android-views/` |
| ARIA RN | React Native | iPhone and Pixel | `react-native/` |
| ARIA Flutter | Flutter | iPhone and Pixel | `flutter/` |
| ARIA Web | HTML and ARIA | Safari on the Mac | `web/` |

Three rules for what goes in them:

- **Nothing in one framework's app is built with another.** What a screen reader says in the UIKit app is what UIKit does.
- **Every app shows every value of an attribute,** with the same content in the same order, each example under a caption. Where the attribute's page has a "Don't" for one framework, that app can show the mistake as an extra example, under a caption that starts "Don't", so that what goes wrong can be heard.
- **The apps are left as a developer would get them out of the box.** If a default sounds wrong, that is a finding for the guide, not something to fix quietly. The Flutter app, for one, does not say what language it is in.

## Where the screens are

| App | The screens | The list and the frame around a screen |
| --- | --- | --- |
| SwiftUI | `swiftui/Attributes.swift` | `swiftui/App.swift` |
| UIKit | `uikit/Attributes.swift` | `uikit/App.swift` |
| Compose | `jetpack-compose/src/main/java/.../compose/Entries.kt` | `MainActivity.kt` beside it |
| Views | `android-views/src/main/java/.../views/Entries.kt` | `MainActivity.kt` beside it |
| React Native | `react-native/entries.tsx` | `react-native/App.tsx` |
| Flutter | `flutter/lib/entries.dart` | `flutter/lib/main.dart` |
| Web | `web/index.html` | the same file |

A screen's name is the attribute's name, the same as its folder under [attributes/](../attributes/).

## Building

Both phones must be plugged in and unlocked. The identifiers below are those of the Pixel 9a and iPhone 16e used so far; `adb devices` and `xcrun devicectl list devices` show the current ones.

Compose, from `apps/jetpack-compose/`, and Views, from `apps/android-views/`. The same command in each:

```
JAVA_HOME=/opt/homebrew/opt/openjdk@17/libexec/openjdk.jdk/Contents/Home ANDROID_HOME=~/Library/Android/sdk /opt/homebrew/opt/gradle@8/bin/gradle assembleDebug
```

SwiftUI, from `apps/swiftui/`:

```
/opt/homebrew/bin/xcodegen
xcodebuild -project A11yProbeSwiftUI.xcodeproj -scheme A11yProbeSwiftUI -destination 'id=00008140-000535A40203801C' -derivedDataPath build -allowProvisioningUpdates build
```

UIKit, from `apps/uikit/`:

```
/opt/homebrew/bin/xcodegen
xcodebuild -project A11yProbeUIKit.xcodeproj -scheme A11yProbeUIKit -destination 'id=00008140-000535A40203801C' -derivedDataPath build -allowProvisioningUpdates build
```

React Native, from `apps/react-native/`. The first build of each takes several minutes:

```
npm install
cd ios && LANG=en_US.UTF-8 pod install && cd ..
(cd ios && xcodebuild -workspace A11yProbeRN.xcworkspace -scheme A11yProbeRN -configuration Release -destination 'id=00008140-000535A40203801C' -derivedDataPath build -allowProvisioningUpdates build)
(cd android && JAVA_HOME=/opt/homebrew/opt/openjdk@17/libexec/openjdk.jdk/Contents/Home ANDROID_HOME=~/Library/Android/sdk ./gradlew assembleRelease)
```

Flutter, from `apps/flutter/`:

```
flutter build ios --release
JAVA_HOME=/opt/homebrew/opt/openjdk@17/libexec/openjdk.jdk/Contents/Home ANDROID_HOME=~/Library/Android/sdk flutter build apk --release
```

Things to know:

- **The iPhone apps stop opening after seven days.** They are signed with a personal team, whose profile lasts a week. The phone then says the app is no longer available. Rebuild and reinstall.
- **`-allowProvisioningUpdates` is required.** Without it the build fails with "No profiles for ...".
- **`pod install` fails without the `LANG` setting.**
- **If the Pixel shows as unauthorized,** unlock it and accept the "Allow USB debugging" prompt.
- **If the React Native or Flutter project is ever moved or its folder renamed, clear what it generated before building.** Their builds keep generated files that give the full path to the project. For React Native on the iPhone, delete `ios/build/generated` and run `pod install` again: otherwise the build succeeds with none of the app's add-on libraries registered, and the app closes the moment it is opened. For React Native on the Pixel, delete `android/build`, `android/app/build`, `android/.gradle` and `android/app/.cxx`. For Flutter, run `flutter clean`.

## Installing

From the repo root:

```
python3 apps/install.py android all
python3 apps/install.py ios swiftui
python3 apps/install.py ios uikit
python3 apps/install.py ios react-native    # or: ios flutter
```

**The iPhone holds only three of its four apps at once.** Apple allows three apps signed with a free developer account on a device. When the iPhone is full, installing one removes another: the Flutter or React Native one first. Installing an app again takes seconds. The Pixel has no limit.

## Checking an app starts

**A build that succeeds is not an app that starts.** After installing on the iPhone, start the app from the Mac and see that it stays running:

```
xcrun devicectl device process launch --console --device B672D7B9-BC06-58A4-994D-00837D5FA865 uk.co.craigabbott.a11yprobe.rn
```

The bundle ends in `swiftui`, `uikit`, `rn` or `flutter`. Three bundles are not named after their folders: React Native's ends in `rn`, and on the Pixel, Compose's and Views' end in `compose` and `views`. They keep the names the apps were first installed under, so that the phones do not get a second copy of each app. With `--console` it prints why the app stopped, if it does.

## Opening one screen directly

```
xcrun devicectl device process launch --terminate-existing --device B672D7B9-BC06-58A4-994D-00837D5FA865 uk.co.craigabbott.a11yprobe.uikit -- -entry aria-label
~/Library/Android/sdk/platform-tools/adb shell am start -n uk.co.craigabbott.a11yprobe.compose/.MainActivity --es entry aria-label
~/Library/Android/sdk/platform-tools/adb shell am start -n uk.co.craigabbott.a11yprobe.views/.MainActivity --es entry aria-label
~/Library/Android/sdk/platform-tools/adb shell am start -n uk.co.craigabbott.a11yprobe.flutter/uk.co.craigabbott.a11yprobe.a11yprobe_flutter.MainActivity --es entry aria-label
open -a Safari "apps/web/index.html#aria-label"
```

The iPhone line works for all four apps there. React Native on the Pixel has no such shortcut.

## What was taken out

Until 21 November 2026 the apps had 44 screens, a Guidance screen behind every one, and a driver that let a script on the Mac move the screen reader and record what it said. All of that is in the archive, kept locally, source included, for when the other attributes come back.
