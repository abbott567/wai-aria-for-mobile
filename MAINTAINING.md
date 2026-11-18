# Maintaining this mapping

How the files fit together, how the content was produced, and how to rerun the recordings. Readers of the guidance do not need this page.

## Files, for the reader

- `README.md` - the guide for the reader: what the mapping is for, how to use it, and the five differences from the web worth knowing before asking a mobile team for anything
- `quick-reference.md` - every entry with a yes, differently, workaround or no per platform, linking to its page
- `states-and-properties.md` and `roles.md` - the two indexes, one line per entry with what it does on the web and a one-line verdict
- `entries/` - one page per ARIA state or role, 44 in all. Each opens with what the attribute does on the web and what a web screen reader said, then "What to ask for" by platform with the feasibility in plain words, the recommendation, the API and what the user hears, then "Why", then "Evidence": the ratings, the verbatim transcripts and the notes from listening

## Files, for the maintainer

- `data/states-and-properties.yaml` and `data/roles.yaml` - the source of truth. One entry per ARIA attribute or role with `web` (what it does on the web), `summary`, `findings`, `hears` (one quote per platform), and six platform cells, each with a `fidelity` rating, an `api` string, a `mechanism` tag, `options` (the ticket paragraphs, each with a name and text), the older one-line `recommend`, and the announcements `heard`
- `data/docs.yaml` - the documentation link map, one table per platform from an API identifier to a title and URL. The build scans each option paragraph for backticked identifiers and adds a Docs line from this table; aliases map prose names such as `isChecked` to the documented setter. Every URL was checked on 13 October 2026
- `build.py` - regenerates the indexes, the entry pages and the appendices from the data; `python3 build.py --check` says whether they are stale. Needs PyYAML (`pip3 install --user pyyaml`). The generated files are not for hand editing
- `platforms/` - appendices: one file per platform with every entry's line, `matrix.md` with every rating on one page, and `heard.md` with every announcement
- `annotation-kit/` - the SwiftUI and Compose notes from the annotation kit work (May to September 2026), kept as a source; its `README.md` says which parts the Appt pass has since superseded
- `devicetests/` - the probe apps and the scripts that drive the screen readers and record what they say; raw transcripts live in each platform's `transcripts/` folder. Each app's sections implement the options on the entry pages and nothing else, so a change to a recommendation should be mirrored in the app and re-recorded
  - `ios/` - the SwiftUI probe with UIKit variants, generated with xcodegen from `project.yml`. `voiceover-transcript.py` drives VoiceOver through the app's `Driver.swift` and OCRs the Caption Panel; `voiceover-walk.py` is the older inspector route
  - `android-compose/` - the Compose probe with Views cases embedded, built with Gradle; `talkback-run.sh` drives TalkBack through an instrumentation test and reads its log
  - `android/` - the first Views-only probe, built with the SDK tools alone
  - `web/` - the reference page in plain HTML and ARIA, also published as an artifact; `voiceover-mac-transcript.sh` drives macOS VoiceOver in Safari over AppleScript

## What the fields mean

**The verdict** is the one-line summary under the title, then the six ratings and the overall worst case.

**What the tests show** is the prose conclusion drawn from the readouts: what each screen reader actually said, where that differs from the web, and why the ratings fall where they do.

**Screen reader output** is the verbatim transcript for that entry's section of the probe apps, from the saved runs under `devicetests/*/transcripts`: the web reference in Safari with macOS VoiceOver, iOS with VoiceOver, Android with TalkBack, plus any activation run on a control in the section.

**Each platform section** gives the recommended approach first, in a sentence or two, then the API that carries it with a mechanism tag, then the announcements heard on a named device and date. The tags:

| Tag | Meaning |
| --- | --- |
| (state) | a property, trait or flag the screen reader reads |
| (action) | something the user performs |
| (value) | free text in the value or state-description slot |
| (ref) | a relationship to another element |
| (event) | a notification the app posts, which the screen reader speaks without moving focus |
| (workaround) | achievable without a dedicated API |
| (none) | no equivalent |

A tag with a slash, such as (state / none), means the two operating systems a framework runs on differ.

**Appt technique** links, where present, go to the folder in the Appt code-examples repo that covers the concept. That repo has UIKit, Android Views and React Native samples only; Appt's SwiftUI and Jetpack Compose samples live in a second repo, `appt-samples`, under the same technique names: `https://github.com/appt-org/appt-samples/tree/main/data/en/<technique>`.

**Flutter** is the most ARIA-shaped vocabulary here, with a 33-value `SemanticsRole` enum, but the iOS bridge ignores roles entirely and the Android bridge uses six of them; most of the vocabulary stops at the Flutter layer on mobile.

**Fidelity** is rated per platform. React Native and Flutter are each rated at the worse of their two operating systems. The overall rating is derived by the build as the worst case across the six platforms:

| Rating | Meaning |
| --- | --- |
| Exact | a dedicated API and the screen-reader experience matches the web |
| Partial | expressible, but through a value string or an action, or dropping information |
| Weak | achievable only through a workaround or by convention |
| None | nothing carries it; put the intent in the label or visible text |

**Heard** lines are screen-reader announcements transcribed on a named device and date, by ear or by machine: TalkBack's own log on Android, VoiceOver's Caption Panel on iOS, macOS VoiceOver's last phrase on the web. They are the evidence behind a rating.

## Reviewing a rating

Read the entry page: the verdict, the findings, and the heard lines under the platform in question. If the evidence contradicts the rating, change that platform's `fidelity` key in `data/`, adjust the recommendation if it changes, and run `python3 build.py`. For new evidence, rerun the scripts under `devicetests/`: each records the screen reader's own words without anyone listening, on a connected Pixel, a connected iPhone with VoiceOver and its Caption Panel on, or this Mac's VoiceOver in Safari. For evidence a finger has to produce, such as pressing a UIKit control, follow `REVIEW.md`: it lists the cells still to hear, the order to take them in and the report format that maps onto the `heard` and `fidelity` fields.

## Rebuilding and reinstalling the probe apps

Both phones must be plugged in and unlocked. The identifiers below are Craig's Pixel 9a and iPhone 16e; `adb devices` and `xcrun devicectl list devices` show the current ones.

Android, from `devicetests/android-compose/`:

```
JAVA_HOME=/opt/homebrew/opt/openjdk@17/libexec/openjdk.jdk/Contents/Home ANDROID_HOME=~/Library/Android/sdk /opt/homebrew/opt/gradle@8/bin/gradle assembleDebug
adb install -r app/build/outputs/apk/debug/app-debug.apk
```

iOS, from `devicetests/ios/`:

```
xcodegen
xcodebuild -project A11yProbe.xcodeproj -scheme A11yProbe -destination 'id=00008140-000535A40203801C' -derivedDataPath build build
xcrun devicectl device install app --device B672D7B9-BC06-58A4-994D-00837D5FA865 build/Build/Products/Debug-iphoneos/A11yProbe.app
```

Recording again, each from the repo root:

```
devicetests/android-compose/talkback-run.sh walk [from] [to]          # TalkBack focus walk over sections from..to
devicetests/android-compose/talkback-run.sh click "Label" [presses]   # activate one control and log what follows
~/Library/Python/3.9/bin/pymobiledevice3 remote start-tunnel --native  # keep running; it prints the RSD host and port
python3 devicetests/ios/voiceover-transcript.py HOST PORT walk         # or: activate "Label prefix" presses
devicetests/web/voiceover-mac-transcript.sh walk [max]                # or: activate "Label prefix" [presses]
```

The scripts write into each app's `transcripts/` folder, and `python3 build.py` folds the new transcripts into the entry pages. Quieten the phones first: the scripts cannot set the accessibility volume below its floor. The by-ear review that follows the recordings is `REVIEW.md`.

## Provenance

The API lines were drafted from memory on 23 September 2026, then checked against Appt's samples, the annotation kit notes, and the Apple, Compose, AndroidX, React Native and Flutter sources over the following days; `TODO.md` keeps the verify list with each item's answer. Every rating was then tested with a screen reader: by ear for the first rows, then by machine for every entry on the web reference, SwiftUI, UIKit, Android Views and Compose on 11 October 2026. React Native and Flutter lines rest on source reading and have no probe app yet. Appt's own React Native state example passes a string where the prop takes an object, so Appt lines were checked rather than copied.

## Sources opened

- [Appt accessibility code examples](https://github.com/appt-org/accessibility-code-examples) - cloned 23 Sep 2026; 56 technique folders, 18 API-level; files for UIKit, Android Views, React Native, Flutter, Xamarin and .NET MAUI
- [Appt samples](https://github.com/appt-org/appt-samples) - the data behind appt.org's code samples; SwiftUI and Jetpack Compose files for every technique, last pushed 4 February 2026. Read 23 September 2026 for the SwiftUI and Compose lines.
- `annotation-kit/` - notes rebuilt on 23 September 2026 from earlier conversations (May to September 2026); SwiftUI and Compose reference lists plus later findings. Merged 25 September 2026. Where they disagree with Appt's samples, Appt stands
- Apple documentation JSON (`developer.apple.com/tutorials/data/documentation/...json`) - availability and abstracts for the UIKit and SwiftUI traits, `AXCustomContent` and `accessibilityLabeledPair`; read 25 September 2026
- [androidx `SemanticsProperties.kt`](https://github.com/androidx/androidx/blob/androidx-main/compose/ui/ui/src/commonMain/kotlin/androidx/compose/ui/semantics/SemanticsProperties.kt), Material 3 `Tab.kt`, `Menu.kt`, `ExposedDropdownMenu.kt`, `IconButton.kt`, and core `AccessibilityNodeInfoCompat.java` - Compose roles, Material role usage and Android API levels; read 25 September 2026
- [React Native accessibility docs](https://reactnative.dev/docs/accessibility) and source (`ViewAccessibility.js`, `RCTViewManager.m`, `RCTView.m`, `accessibilityPropsConversions.h`, `RCTViewComponentView.mm`) - role lists and the iOS role-to-trait tables; read 25 September 2026
- Flutter source: `packages/flutter/lib/src/semantics/semantics.dart` and `engine/src/flutter/lib/ui/semantics.dart` for `SemanticsProperties` and `SemanticsRole`; `SemanticsObject.mm` (iOS) and `AccessibilityBridge.java` with the `*RoleConfigurator.java` files (Android) for what reaches each OS; read 25 September 2026
- [Spectrum Design Data: Accessibility adapters](https://opensource.adobe.com/spectrum-design-data/spec/accessibility-adapters/) - draft spec mapping a role and intent vocabulary to ARIA, UIAccessibility and AccessibilityNodeInfo; useful for shape, some iOS entries look wrong
