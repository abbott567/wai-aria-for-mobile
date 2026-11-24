# The test apps

Six apps, one for each framework, and a web page with the same examples in plain HTML and ARIA. Each has a home list of the attributes the guide covers and one screen for each attribute.

Each app's folder has the same name as its framework's folder in each attribute of [the guide](../dist/attributes/README.md). Each folder holds the whole app, with its own project to build it.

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
- **The code of an example is what the guide prints.** It is written with the framework's own API and nothing of the app's, so that it reads the same in a developer's own project.
- **The apps are left as a developer would get them out of the box.** If a default sounds wrong, that is a finding for the guide, not something to fix quietly. The Flutter app, for one, does not say what language it is in.

## Where the screens are

Each attribute has a file of its own in each app, named after it. Three more files hold everything else.

| App | One file for each attribute, in | The list of attributes | The home list and the frame round a screen | Captions, layout and styling |
| --- | --- | --- | --- | --- |
| SwiftUI | `swiftui/Attributes/` | `Entries.swift` | `App.swift` | `Parts.swift` |
| UIKit | `uikit/Attributes/` | `Entries.swift` | `App.swift` | `Parts.swift` |
| Compose | `jetpack-compose/src/main/java/.../compose/attributes/` | `Entries.kt` | `MainActivity.kt` | `Parts.kt` |
| Views | `android-views/src/main/java/.../views/attributes/` | `Entries.kt` | `MainActivity.kt` | `Parts.kt` |
| React Native | `react-native/attributes/` | `entries.tsx` | `App.tsx` | `parts.tsx` |
| Flutter | `flutter/lib/attributes/` | `entries.dart` | `main.dart` | `parts.dart` |
| Web | one section for each, in `web/index.html` | the same file | the same file | the same file |

A screen's name is the attribute's name, the same as its folder in the guide. The home list is in the order of the list of attributes.

To add an attribute, add its file to each app's folder of attributes, a line for it in each list, and a section for it in the web page.

## How an example is marked

Each example on a screen sits between two comments. The first carries the example's caption, word for word:

```kotlin
add(context.caption("Visible text replaced"))
run {
    // example: Visible text replaced
    val close = Button(context).apply {
        text = "X"
        contentDescription = "Close"
    }
    // end example

    add(close)
}
```

`python3 src/build.py` copies what is between them into the framework's page for that attribute, under the section with the same name, and links to the lines. So the code on a page is the code that was tested.

- **Between the markers:** the element being tested, with the framework's own API. None of the app's helpers: the build refuses one it finds there.
- **Outside the markers:** the caption, the layout and the styling. `Parts` is for these.
- **An example can have more than one marked part,** each under the same caption, such as its state at the top of the file and its control lower down. They are printed in order, with a blank line between.
- **A line that ends `// hide` is left off the page.** It is for a styling line that cannot be moved outside the markers, such as one in the middle of a tap handler. Use it on a whole statement, never on one argument of a call. The build lists every hidden line each time it runs.
- **Leave a blank line before and after each example,** so that it stands apart from the code round it. The exception is an example that opens or closes a block, which sits against its bracket, as above.
- **In JSX, the markers are `{/* example: ... */}`,** each on a line of its own. In the web page they are `<!-- example: ... -->`.
- **Three names from the apps are allowed between the markers,** because the code would be much longer without them: Flutter's `Pill` and `textStyle`, and React Native's `styles`. A page that prints one says what it is.

Changing what is between the markers changes what the page tells a developer to build, so the example has to be tested again.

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
- **The iPhone must be unlocked to build with its identifier.** If it is locked, the build waits and then fails with "Developer Disk Image is not mounted". To check that an app compiles without the phone, use `-destination 'generic/platform=iOS'`.
- **`INFOPLIST_FILE` is set to nothing in both `project.yml` files, on purpose.** Without that line, `xcodegen` finds the `Info.plist` of the last build inside `build/` and takes it for the app's own, and the next build fails with "Cycle inside A11yProbe...".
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

**The iPhone holds only three of its four apps at once.** Apple allows three apps signed with a free developer account on a device. A paid developer account would remove the limit. When the iPhone is full, installing one removes another: the Flutter or React Native one first. Installing an app again takes seconds. The Pixel has no limit.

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
