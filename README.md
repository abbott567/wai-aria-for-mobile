# ARIA to native mobile mapping

Web ARIA attributes mapped to their nearest equivalents in UIKit, SwiftUI, Android Views, Jetpack Compose, React Native and Flutter, with a note on how much is lost on the way.

Started 23 September 2026. Built off the structure of the [Appt accessibility code examples](https://github.com/appt-org/accessibility-code-examples) repo, which is keyed by native technique rather than by ARIA attribute.

## Files

- `data/states-and-properties.yaml` and `data/roles.yaml` - the source of truth since 25 September 2026. One entry per ARIA attribute or role, one key per platform, each with an `api` string and a `mechanism` tag
- `devicetests/ios/` - a small SwiftUI probe app, generated with xcodegen from `project.yml`, that re-creates trees the mapping makes claims about; results are recorded in `TODO.md` and the entries
- `devicetests/android/` - the first Android probe, a Java Views app built by `build.sh` with the SDK build tools alone; run on the emulator with TalkBack's log level set to verbose so its spoken text appears in logcat
- `devicetests/android-compose/` - the Android example app for reviewing the ratings: Jetpack Compose with the Android Views cases embedded, one numbered section per entry, built with Gradle (`gradle assembleDebug`). `talkback-run.sh` drives TalkBack on a connected phone through an instrumentation test (`walk` focuses every node in order, `click` activates one by text) and prints what TalkBack spoke, read from its verbose log; `transcripts/` holds the saved runs
- `devicetests/ios/voiceover-transcript.py` - VoiceOver's exact words for the iOS probe. The app's `Driver.swift`, launched with `--walk` or `--activate`, moves VoiceOver's cursor element by element (or activates one) and logs a marker each time; the script streams those markers from the device log, screenshots the phone after each, and OCRs VoiceOver's Caption Panel with `tools/ocr`. Needs VoiceOver on with the Caption Panel enabled and `pymobiledevice3 remote start-tunnel --native` running; the driver turns the phone to landscape so long captions are not clipped. `transcripts/` holds the saved runs
- `devicetests/ios/voiceover-walk.py` - the earlier route through Apple's accessibility audit service, kept for reading labels, values and traits without VoiceOver; it does not give VoiceOver's wording and cannot move VoiceOver's cursor
- `devicetests/web/` - the web reference page, one numbered section per entry in plain HTML and ARIA; also published as an artifact so it opens on a phone. `voiceover-mac-transcript.sh` drives macOS VoiceOver in Safari over AppleScript (`walk` steps the cursor through the page, `activate` presses an element by its spoken prefix) and records VoiceOver's last phrase each time, muted; needs "Allow VoiceOver to be controlled with AppleScript" on in VoiceOver Utility. `transcripts/` holds the saved runs
- `platforms/` - one generated file per platform, each entry's line for that platform in a three-column table; for a developer on one stack. `platforms/matrix.md` is every rating on one page, for review, and `platforms/heard.md` is every screen-reader announcement logged against an entry
- `build.py` - regenerates the two markdown files and the platform views from the data; `python3 build.py --check` says whether they are stale. Needs PyYAML (`pip3 install --user pyyaml`)
- `states-and-properties.md` - 21 ARIA states and properties (aria-expanded, aria-live, etc.); generated, do not edit by hand
- `roles.md` - 23 ARIA roles (button, checkbox, dialog, etc.), with a note on how each platform carries a role at all; generated, do not edit by hand
- `TODO.md` - next steps and entries to verify
- `annotation-kit/` - the SwiftUI and Compose notes from the annotation kit work (May to September 2026), kept as a source; its `README.md` says which parts the Appt pass has since superseded

## How to read the entries

Each entry is one ARIA attribute or role. It opens with a fidelity rating and a note, then lists how the same intent is expressed on each native platform. Entries were tables until 23 September 2026; nine-column tables were unreadable in an editor.

**Appt technique** links to the folder in the Appt code-examples repo that covers the concept. That repo has UIKit, Android Views and React Native samples only, and its last commit was 7 May 2024. Appt's SwiftUI and Jetpack Compose samples live in a second repo, `appt-samples`, under the same technique names: `https://github.com/appt-org/appt-samples/tree/main/data/en/<technique>`.

**Platform lines** give the API that carries the intent, followed by a mechanism tag:

| Tag | Meaning |
| --- | --- |
| (state) | a property, trait or flag the screen reader reads |
| (action) | something the user performs |
| (value) | free text in the value or state-description slot |
| (ref) | a relationship to another element |
| (workaround) | achievable without a dedicated API |
| (none) | no equivalent |

**Flutter lines** were added on 25 September 2026. Each gives the Dart semantics API, then what the iOS and Android bridges make of it. Flutter's vocabulary is the most ARIA-shaped here, with a 33-value `SemanticsRole` enum, but the iOS bridge ignores roles entirely and the Android bridge uses six of them; most of the vocabulary stops at the Flutter layer on mobile.

**Heard** lines under a platform, and **Web, heard** lines on an entry, are screen-reader announcements transcribed on a named device and date. They live in the data as `heard` and `web_heard` and are the evidence behind a rating.

**Fidelity** is rated per platform, shown in brackets on each platform line. React Native and Flutter are each rated at the worse of their two operating systems. The entry rating at the top is derived by the build as the worst case across the six platforms:

| Rating | Meaning |
| --- | --- |
| Exact | a dedicated API and the screen-reader experience matches the web |
| Partial | expressible, but through a value string or an action, or dropping information |
| Weak | achievable only through a workaround or by convention |
| None | nothing carries it; put the intent in the label or visible text |

Until 25 September 2026 there was one hand-set rating per entry, and its Weak meant "only some platforms can express it". Moving to per-platform ratings with a derived worst case is stricter: 18 entries dropped a level, 8 states and 10 roles. Two of those drops are Flutter's doing (`aria-expanded`, `tablist`); the rest are the derivation being honest about a platform the old rating had averaged over.

## Reviewing the ratings by ear

The three example apps carry the same 44 numbered sections as `platforms/matrix.md`. Open the web page in a browser with a screen reader for the reference sound, then the iOS app with VoiceOver and the Android app with TalkBack, and compare section by section. Where the native version sounds better or worse than its rating says, change that platform's `fidelity` key in `data/` and run `python3 build.py`.

## Caveat

Platform API entries were drafted from memory, not checked against current Apple, Google or React Native docs. The SwiftUI and Jetpack Compose lines were then checked against Appt's samples on 23 September 2026, which confirmed most of them and corrected the Compose hidden modifier, the SwiftUI modal trait and the Compose role list. On 25 September 2026 the annotation kit notes were merged in: iOS custom content for `aria-describedby`, `setCanOpenPopup` for `aria-haspopup`, announcement priority, focus after a modal closes, and the table and list parity losses. Those notes were never re-verified against platform docs either. Also on 25 September 2026 the verify list in `TODO.md` was worked through against Apple's documentation, the Compose, Material 3 and AndroidX sources, and React Native's docs and iOS source. The main corrections were to the React Native lines: on iOS most roles produce no trait, a handful are spoken as value text, and `role="slider"` and `role="searchbox"` get nothing where the older `accessibilityRole` names do. Two of the device tests were run on an iPhone 16e with iOS 26.0 on 25 September 2026: VoiceOver reads a button's value of "1" literally, and SwiftUI's combine hides a text field. The three Android items were then run on 25 September 2026 on an Android 15 emulator with TalkBack 15, reading TalkBack's spoken text from its verbose log: a Spinner class name is spoken as "Drop down list", the popup flag is silent, and a pane title is spoken once on appearance and never on focus. The ones least certain are listed in `TODO.md` under "Verify". Appt lines need checking rather than copying: its React Native state example passes a string where the prop takes an object.

## Sources opened

- [Appt accessibility code examples](https://github.com/appt-org/accessibility-code-examples) - cloned 23 Sep 2026; 56 technique folders, 18 API-level; files for UIKit, Android Views, React Native, Flutter, Xamarin and .NET MAUI
- [Appt samples](https://github.com/appt-org/appt-samples) - the data behind appt.org's code samples; SwiftUI and Jetpack Compose files for every technique, last pushed 4 February 2026. Read 23 September 2026 for the SwiftUI and Compose lines.
- `annotation-kit/` - notes rebuilt on 23 September 2026 from earlier conversations (May to September 2026); SwiftUI and Compose reference lists plus later findings. Merged 25 September 2026. Where they disagree with Appt's samples, Appt stands
- Apple documentation JSON (`developer.apple.com/tutorials/data/documentation/...json`) - availability and abstracts for the UIKit and SwiftUI traits, `AXCustomContent` and `accessibilityLabeledPair`; read 25 September 2026
- [androidx `SemanticsProperties.kt`](https://github.com/androidx/androidx/blob/androidx-main/compose/ui/ui/src/commonMain/kotlin/androidx/compose/ui/semantics/SemanticsProperties.kt), Material 3 `Tab.kt`, `Menu.kt`, `ExposedDropdownMenu.kt`, `IconButton.kt`, and core `AccessibilityNodeInfoCompat.java` - Compose roles, Material role usage and Android API levels; read 25 September 2026
- [React Native accessibility docs](https://reactnative.dev/docs/accessibility) and source (`ViewAccessibility.js`, `RCTViewManager.m`, `RCTView.m`, `accessibilityPropsConversions.h`, `RCTViewComponentView.mm`) - role lists and the iOS role-to-trait tables; read 25 September 2026
- Flutter source: `packages/flutter/lib/src/semantics/semantics.dart` and `engine/src/flutter/lib/ui/semantics.dart` for `SemanticsProperties` and `SemanticsRole`; `SemanticsObject.mm` (iOS) and `AccessibilityBridge.java` with the `*RoleConfigurator.java` files (Android) for what reaches each OS; read 25 September 2026
- [Spectrum Design Data: Accessibility adapters](https://opensource.adobe.com/spectrum-design-data/spec/accessibility-adapters/) - draft spec mapping a role and intent vocabulary to ARIA, UIAccessibility and AccessibilityNodeInfo; useful for shape, some iOS entries look wrong
