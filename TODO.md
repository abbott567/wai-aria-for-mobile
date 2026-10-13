# TODO

## Next steps

- [x] Roles table: fill `roles.md` (`role` values to UIKit traits, SwiftUI traits, Android roles and `Role` in Compose, RN `accessibilityRole`) - done 23 Sep 2026, drafted from memory
- [x] Fill the SwiftUI and Compose lines - done 23 Sep 2026 from Appt's own SwiftUI and Compose samples (the `appt-samples` repo, which the code-examples repo lacks). The annotation kit notes were not found on disk
- [x] Locate the annotation kit notes and check them against the SwiftUI and Compose lines - found 25 Sep 2026, now in `annotation-kit/`, merged; superseded parts listed in `annotation-kit/README.md`
- [x] Work through the verify list - done 25 Sep 2026 against platform docs and sources; four items remain that need a device or a judgement call
- [x] Decide whether Flutter gets a line - yes, 25 Sep 2026. Appt has Flutter files for all 56 techniques, and Flutter's semantics vocabulary looks so ARIA-shaped that annotators will assume parity; the line's job is to say how little of it the mobile bridges pass on. Lines added to all 44 entries from the Flutter and engine sources
- [x] Fold Flutter into the fidelity rating - done 25 Sep 2026 with per-platform ratings; see the open question
- [x] Decide whether the entries become a data file - yes, 25 Sep 2026. Converted to `data/*.yaml` with `build.py` regenerating the markdown; the round trip reproduced both files byte for byte. YAML over JSON because the cells are prose with quotes and backticks. PyYAML is the one dependency
- [x] Decide what else the build should emit - per-platform views, added 25 Sep 2026 as `platforms/<platform>.md`. An HTML page can wait until someone other than the author needs to read this

## Verify

Entries were drafted from memory. On 25 September 2026 the list below was checked against Apple's documentation JSON, the Compose, Material 3 and AndroidX sources on GitHub, and React Native's docs and iOS source. Ticked items record the answer; open items need a device test rather than a document.

- [x] React Native: `expanded`, `busy` and `mixed` are appended to the iOS `accessibilityValue` string, in both architectures
- [x] React Native: no error-message prop on `TextInput` in current docs or the accessibility types
- [x] Jetpack Compose: `invisibleToUser()` is deprecated in favour of `hideFromAccessibility()`; Appt's current sample uses the new name
- [x] Jetpack Compose: no labelled-by relationship exists; Appt's input-label sample says so and links an open Google issue. Described-by still unchecked
- [x] Jetpack Compose: Material 3's `IconToggleButton` uses `Role.Checkbox` with `toggleable`, so that is the toggle-button precedent
- [x] SwiftUI: no not-enabled trait; `AccessibilityTraits` has no such member, `.disabled()` is the only route
- [x] SwiftUI: the `.isModal` trait exists (iOS 13+); Appt's modal sample uses it
- [x] SwiftUI: `.accessibilityLabeledPair()` does name the content, despite Apple's doc describing it only as a navigation aid: heard as "Postcode, text field" on iOS 26, 25 Sep 2026. It is a full `aria-labelledby` on SwiftUI
- [x] Android Views: `setRoleDescription()` is a compat extra with no framework API; `setError()` API 21; `setContentInvalid()` API 19; `setCanOpenPopup()` API 19; `setPaneTitle()` and `setHeading()` API 28; `setStateDescription()` API 30; compat falls back to extras for the last three
- [x] iOS: `.toggleButton` (UIKit) and `.isToggle` (SwiftUI) are both iOS 17. Apple's docs say the toggle button trait covers on, off and mixed
- [x] Appt: its React Native state example does pass a string where the prop takes an object; the README caveat stands

Roles (`roles.md`):

- [x] Jetpack Compose: nine `Role` values in the current source, `Carousel` (index 8) being the newest. Release versions for each not looked up
- [x] Jetpack Compose: Material 3 `Tab` sets `Role.Tab`; `ExposedDropdownMenuBox` anchor sets `Role.DropdownList`; `DropdownMenuItem` sets `Role.Button` and its checkbox and radio variants the matching roles; `DropdownMenu` sets none
- [x] React Native: `role` accepts the full WAI-ARIA list (65 values, including `listitem`, `tabpanel`, `separator`, `row`, `cell`, `group`, `dialog`, `status`, `tooltip`); `accessibilityRole` has 39 values, including `list`, `tabbar`, `dropdownlist` and `none`, but none of the ones just listed
- [x] React Native: on iOS `grid`, `row`, `cell`, `table` and all landmark roles map to no trait; `grid` adds in/out announcements on Android only
- [x] React Native: `role="dialog"` and `"alertdialog"` exist and map to no iOS trait; `accessibilityRole` has only `"alert"`, which iOS speaks as value text
- [x] UIKit: `.tabBar` is documented for any element that represents an ordered list of tabs (iOS 10+); what VoiceOver says for a custom one is untested
- [x] UIKit: no public switch trait; RN hard-codes a private raw value for `switch`. `UIProgressView` has no public trait either; RN uses `.updatesFrequently` for progress bars
- [x] SwiftUI: `.isSearchField` is iOS 13+, `.isTabBar` is iOS 17+; both exist on iOS
- [x] Android Views: yes. TalkBack 15.0 on the Android 15 emulator spoke "SORT ORDER. Drop down list" for a `Button` whose node class name was set to `Spinner`, with the hint "Double-tap to change". Tested 25 Sep 2026 with `devicetests/android`
- [x] Android Views: only on appearance. When a hidden pane became visible, the framework sent a pane-appeared event and TalkBack spoke "Dynamic pane" once. Moving focus onto a button inside either pane said nothing about the pane. A pane present at launch was not spoken either: TalkBack took the activity title as the window title instead. Tested 25 Sep 2026
- [x] All: a merged native group is a fair equivalent only when the children are one unit of meaning; otherwise the non-merging container is the equivalent, and only iOS announces its name. Settled 25 Sep 2026; reasoning is in the `group` entry's note

From the annotation kit (`annotation-kit/later-findings.md`):

- [x] Android Views: nothing. A `Button` with `setCanOpenPopup(true)` was spoken as "FILTERS. Button" with the usual "Double-tap to activate" hint, identical to a plain button. Tested 25 Sep 2026
- [x] Android Views: a `ViewGroup` with a `contentDescription` but not screen-reader-focusable announced nothing as focus moved through its child buttons; the group question's Android half is confirmed. Tested 25 Sep 2026
- [x] Jetpack Compose: no role-description semantics property exists in `SemanticsProperties.kt`
- [x] iOS: `AXCustomContent` is iOS 14
- [x] SwiftUI: worse than the kit warned. On an iPhone 16e running iOS 26.0, `.combine` over a label and a `TextField` inside a `List` left VoiceOver reading only the label; the field could not be reached or edited. Tested 25 Sep 2026 with `devicetests/ios`. Untested outside a `List`

Flutter lines (drafted 25 Sep 2026 from the framework and engine sources; the bridge reading is from source, not from a device; six items answered from source the same day):

- [x] Android: the bridge joins value, label and hint with commas, in that order, into the content description; a text field gets label and hint as its hint text
- [x] iOS: the bridge returns "1" / "0" as the value for checked and toggled nodes, nil for a radio; toggled nodes are superseded by the native switch proxy
- [x] iOS: VoiceOver reads the value literally: "Agree to terms, 1, button", and "Agree to terms, 0" after activation. Tested 25 Sep 2026 on a UIKit re-creation of the tree Flutter's bridge builds, not on a Flutter app, so a framework-supplied value string could still change it
- [x] iOS: no search field trait; the iOS bridge has no search handling at all
- [x] Both: `container: true` only introduces a node in the semantics tree; per the widget docs it changes nothing audible on its own
- [x] Both: `announce()` is deprecated after v3.35.0; `sendAnnouncement()` takes its place, and its assertiveness level only works on the web
- [x] Android: role configurators landed in the engine on 16 June 2026 (PR 188037, a reland), after a progress-bar-only mapping on 23 March 2026 (PR 183897); a slider role was added on 23 September 2026 and reverted the next day. Stable release numbers not mapped

## Settled

- [x] One fidelity rating per entry or one per platform? Per platform, decided 25 Sep 2026, with the entry rating derived by the build as the worst case. React Native and Flutter are rated at the worse of their two operating systems. 18 entries dropped a level on conversion; `README.md` explains why
- [x] Make the probe apps mirror the guidance and remove what does not behave - done 13 Oct 2026. Every section of the iOS, Android and web probes now implements the options its page recommends; the pitfall-only demonstrations are gone; all three were re-recorded and the pages corrected from the recordings (heading level on SwiftUI, UIKit menus and disabled buttons, the Compose checkbox fix, the Compose description, Views custom checkables, Views tabs, Views dialogs)
- [ ] Still unverified by machine on iOS: UIKit activations (the in-app driver cannot press a hosted UIKit control), and the UIKit custom-content button, which VoiceOver's cursor would not land on; check both by ear
- [ ] Finish the ratings review. The by-ear checklist, with the order of work and the report format, is `REVIEW.md` (added 13 Oct 2026). Every entry now has screen-reader output logged for the web reference, SwiftUI, UIKit, Android Views and Compose, all captured by machine on 11 Oct 2026 (TalkBack's log, VoiceOver's Caption Panel, macOS VoiceOver over AppleScript), plus the ear transcripts for rows 1 to 7. React Native and Flutter remain unlogged. The review is now reading `platforms/heard.md` against `platforms/matrix.md` and changing ratings the evidence contradicts
- [ ] iOS change announcements: the in-app driver's activate mode runs a button's action (it opened the sheet and fired the live region) but did not flip the SwiftUI toggles, so the ear results from rows 5, 6 and 8 stand for those; a VoiceOver double tap can only come from a finger
- [ ] Review the 264 per-platform ratings by ear, using the three example apps (web reference artifact, `devicetests/ios`, `devicetests/android-compose`) built 25 Sep 2026, each with the same 44 numbered sections as `platforms/matrix.md`. The ratings were drafted in one pass from the mechanism tags and the cell text. An audit on 25 Sep 2026 found nine cells whose tag named one OS and whose rating reflected the other; their tags now say both, and Compose `link` dropped to Weak because a standalone element has no link role
