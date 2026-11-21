# History

The closed log of how this guide was made: the steps taken, the facts that were checked and what the check found, the decisions that were settled, and the sources that were read. Nothing here is waiting to be done; open work is in [STATUS.md](STATUS.md).

File names in the older parts of this log are the ones in use at the time. The layout changed on 18 November 2026, and the last section says what moved where.

## Steps taken, September to October 2026

- Roles table: fill `roles.md` (`role` values to UIKit traits, SwiftUI traits, Android roles and `Role` in Compose, RN `accessibilityRole`) - done 23 Sep 2026, drafted from memory
- Fill the SwiftUI and Compose lines - done 23 Sep 2026 from Appt's own SwiftUI and Compose samples (the `appt-samples` repo, which the code-examples repo lacks). The annotation kit notes were not found on disk
- Locate the annotation kit notes and check them against the SwiftUI and Compose lines - found 25 Sep 2026, now in `annotation-kit/`, merged; superseded parts listed in `annotation-kit/README.md`
- Work through the verify list - done 25 Sep 2026 against platform docs and sources; four items remain that need a device or a judgement call
- Decide whether Flutter gets a line - yes, 25 Sep 2026. Appt has Flutter files for all 56 techniques, and Flutter's semantics vocabulary looks so ARIA-shaped that annotators will assume parity; the line's job is to say how little of it the mobile bridges pass on. Lines added to all 44 entries from the Flutter and engine sources
- Fold Flutter into the fidelity rating - done 25 Sep 2026 with per-platform ratings; see the open question
- Decide whether the entries become a data file - yes, 25 Sep 2026. Converted to `data/*.yaml` with `build.py` regenerating the markdown; the round trip reproduced both files byte for byte. YAML over JSON because the cells are prose with quotes and backticks. PyYAML is the one dependency
- Decide what else the build should emit - per-platform views, added 25 Sep 2026 as `platforms/<platform>.md`. An HTML page can wait until someone other than the author needs to read this

## Facts checked


Entries were drafted from memory. On 25 September 2026 the list below was checked against Apple's documentation JSON, the Compose, Material 3 and AndroidX sources on GitHub, and React Native's docs and iOS source. Ticked items record the answer; open items need a device test rather than a document.

- React Native: `expanded`, `busy` and `mixed` are appended to the iOS `accessibilityValue` string, in both architectures
- React Native: no error-message prop on `TextInput` in current docs or the accessibility types
- Jetpack Compose: `invisibleToUser()` is deprecated in favour of `hideFromAccessibility()`; Appt's current sample uses the new name
- Jetpack Compose: no labelled-by relationship exists; Appt's input-label sample says so and links an open Google issue. Described-by still unchecked
- Jetpack Compose: Material 3's `IconToggleButton` uses `Role.Checkbox` with `toggleable`, so that is the toggle-button precedent
- SwiftUI: no not-enabled trait; `AccessibilityTraits` has no such member, `.disabled()` is the only route
- SwiftUI: the `.isModal` trait exists (iOS 13+); Appt's modal sample uses it
- SwiftUI: `.accessibilityLabeledPair()` does name the content, despite Apple's doc describing it only as a navigation aid: heard as "Postcode, text field" on iOS 26, 25 Sep 2026. It is a full `aria-labelledby` on SwiftUI
- Android Views: `setRoleDescription()` is a compat extra with no framework API; `setError()` API 21; `setContentInvalid()` API 19; `setCanOpenPopup()` API 19; `setPaneTitle()` and `setHeading()` API 28; `setStateDescription()` API 30; compat falls back to extras for the last three
- iOS: `.toggleButton` (UIKit) and `.isToggle` (SwiftUI) are both iOS 17. Apple's docs say the toggle button trait covers on, off and mixed
- Appt: its React Native state example does pass a string where the prop takes an object; the README caveat stands

Roles (`roles.md`):

- Jetpack Compose: nine `Role` values in the current source, `Carousel` (index 8) being the newest. Release versions for each not looked up
- Jetpack Compose: Material 3 `Tab` sets `Role.Tab`; `ExposedDropdownMenuBox` anchor sets `Role.DropdownList`; `DropdownMenuItem` sets `Role.Button` and its checkbox and radio variants the matching roles; `DropdownMenu` sets none
- React Native: `role` accepts the full WAI-ARIA list (65 values, including `listitem`, `tabpanel`, `separator`, `row`, `cell`, `group`, `dialog`, `status`, `tooltip`); `accessibilityRole` has 39 values, including `list`, `tabbar`, `dropdownlist` and `none`, but none of the ones just listed
- React Native: on iOS `grid`, `row`, `cell`, `table` and all landmark roles map to no trait; `grid` adds in/out announcements on Android only
- React Native: `role="dialog"` and `"alertdialog"` exist and map to no iOS trait; `accessibilityRole` has only `"alert"`, which iOS speaks as value text
- UIKit: `.tabBar` is documented for any element that represents an ordered list of tabs (iOS 10+); what VoiceOver says for a custom one is untested
- UIKit: no public switch trait; RN hard-codes a private raw value for `switch`. `UIProgressView` has no public trait either; RN uses `.updatesFrequently` for progress bars
- SwiftUI: `.isSearchField` is iOS 13+, `.isTabBar` is iOS 17+; both exist on iOS
- Android Views: yes. TalkBack 15.0 on the Android 15 emulator spoke "SORT ORDER. Drop down list" for a `Button` whose node class name was set to `Spinner`, with the hint "Double-tap to change". Tested 25 Sep 2026 with `devicetests/android`
- Android Views: only on appearance. When a hidden pane became visible, the framework sent a pane-appeared event and TalkBack spoke "Dynamic pane" once. Moving focus onto a button inside either pane said nothing about the pane. A pane present at launch was not spoken either: TalkBack took the activity title as the window title instead. Tested 25 Sep 2026
- All: a merged native group is a fair equivalent only when the children are one unit of meaning; otherwise the non-merging container is the equivalent, and only iOS announces its name. Settled 25 Sep 2026; reasoning is in the `group` entry's note

From the annotation kit (`annotation-kit/later-findings.md`):

- Android Views: nothing. A `Button` with `setCanOpenPopup(true)` was spoken as "FILTERS. Button" with the usual "Double-tap to activate" hint, identical to a plain button. Tested 25 Sep 2026
- Android Views: a `ViewGroup` with a `contentDescription` but not screen-reader-focusable announced nothing as focus moved through its child buttons; the group question's Android half is confirmed. Tested 25 Sep 2026
- Jetpack Compose: no role-description semantics property exists in `SemanticsProperties.kt`
- iOS: `AXCustomContent` is iOS 14
- SwiftUI: worse than the kit warned. On an iPhone 16e running iOS 26.0, `.combine` over a label and a `TextField` inside a `List` left VoiceOver reading only the label; the field could not be reached or edited. Tested 25 Sep 2026 with `devicetests/ios`. Untested outside a `List`

Flutter lines (drafted 25 Sep 2026 from the framework and engine sources; the bridge reading is from source, not from a device; six items answered from source the same day):

- Android: the bridge joins value, label and hint with commas, in that order, into the content description; a text field gets label and hint as its hint text
- iOS: the bridge returns "1" / "0" as the value for checked and toggled nodes, nil for a radio; toggled nodes are superseded by the native switch proxy
- iOS: VoiceOver reads the value literally: "Agree to terms, 1, button", and "Agree to terms, 0" after activation. Tested 25 Sep 2026 on a UIKit re-creation of the tree Flutter's bridge builds, not on a Flutter app, so a framework-supplied value string could still change it
- iOS: no search field trait; the iOS bridge has no search handling at all
- Both: `container: true` only introduces a node in the semantics tree; per the widget docs it changes nothing audible on its own
- Both: `announce()` is deprecated after v3.35.0; `sendAnnouncement()` takes its place, and its assertiveness level only works on the web
- Android: role configurators landed in the engine on 16 June 2026 (PR 188037, a reland), after a progress-bar-only mapping on 23 March 2026 (PR 183897); a slider role was added on 23 September 2026 and reverted the next day. Stable release numbers not mapped

## Decisions settled

- One fidelity rating per entry or one per platform? Per platform, decided 25 Sep 2026, with the entry rating derived by the build as the worst case. React Native and Flutter are rated at the worse of their two operating systems. 18 entries dropped a level on conversion; `README.md` explains why
- Make the probe apps mirror the guidance and remove what does not behave - done 13 Oct 2026. Every section of the iOS, Android and web probes now implements the options its page recommends; the pitfall-only demonstrations are gone; all three were re-recorded and the pages corrected from the recordings (heading level on SwiftUI, UIKit menus and disabled buttons, the Compose checkbox fix, the Compose description, Views custom checkables, Views tabs, Views dialogs)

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

## The restructure of 18 November 2026

The repo was rearranged so that a person can find their way around it. The guidance text itself did not change.

- **One key.** Every entry is known everywhere by its short name, such as `aria-live`: its page, its evidence page, its data folder, its recordings and its screen in the apps. For a few hours that key was a number and a name, as in `13-aria-live`. The number was dropped the same day, because once each entry had a screen of its own the number was only a second thing to keep in step. It stays in each data file as `number`, where it sets the order and nothing else.
- **Reader pages.** `quick-reference.md`, `states-and-properties.md`, `roles.md` and `platforms/matrix.md` became one `index.md`. The transcripts and listening notes moved off each entry page to `evidence/aria-live.md`, replacing `platforms/heard.md`. The six `platforms/<framework>.md` tables became `cheat-sheets/`.
- **One scale.** Exact, Partial, Weak, None in the data, and the phrases "works like the web" and "yes, differently" on the pages, all became Exact, Similar, Workaround, None.
- **Data.** `data/states-and-properties.yaml` and `data/roles.yaml` were split into `maintaining/entries/<name>/entry.yaml`. Each listening note became a record with a date, a device, a method and the words heard.
- **Recordings.** The walk and activation transcripts under `devicetests/*/transcripts` were split into `maintaining/entries/<name>/recordings/`, each file with its own device, date and method. Two iOS runs were dropped because their controls had been removed in October: "Announce (UIKit)" and "Options (system Menu)". One Android run recorded on 13 October but never shown, "Items (Views)", was added to `tablist`.
- **Status.** `TODO.md` and the tier lists and tracker in `REVIEW.md` were replaced by the generated `STATUS.md`. The rest of `REVIEW.md` became `reviewing.md`, `MAINTAINING.md` became `maintaining/README.md`, and the closed parts of `TODO.md` became this page.
- **Probes.** `devicetests/` became `maintaining/probes/`, and `android-compose/` became `android/`. The apps changed from one list of 44 numbered sections to a home list of names with one screen per entry, and the "(UIKit)" and "(Views)" label suffixes gave way to a heading per framework.
- **Deleted.** The first Views-only Android probe, `voiceover-walk.py`, `voiceover-caption-walk.py`, the inspector walk transcript and the raw transcript files. All of them are in the git history: commit `7d51aa8` is the last one with the old layout.

## React Native and Flutter probes, 18 November 2026

Until this date the React Native and Flutter lines rested on documentation and source alone. Two more probe apps were built, one in React Native 0.88 and one in Flutter 3.50, each with the same 44 screens and each running on both phones. Every screen implements the options its entry's page gives for that framework. The native apps were left as they were that morning, with two framework headings each; they were split later the same day, as the next section says.

The recorders were extended to both apps on both phones, and `aria-live` was recorded in all of them the same day. On Android both frameworks announced the new basket count from a live region. On the iPhone both announced it too, when the recorder activated the button.

## One app per framework, 18 November 2026

The two original apps each showed two frameworks on one screen: UIKit views hosted inside a SwiftUI list, and Android Views hosted inside a Compose column. That hosting could change what a screen reader did. On the aria-live screen it had left a UIKit button that VoiceOver could not reach. So each was split in two, making six apps: SwiftUI, UIKit, Compose, Views, React Native and Flutter. The UIKit app is UIKit throughout, with a table view for its list and a view controller for each entry, and the Views app is a plain activity with the platform's action bar and widgets.

Splitting also filled the gaps. Ten UIKit screens and four Views screens had no example before, because nothing had been built for them; each now implements what its page asks for. A few examples changed to match their pages more closely: the UIKit spinbutton is one adjustable element where it had been a stepper, and the UIKit menu buttons and combobox carry the hints their pages ask for.

All four iPhone apps now share one recorder driver, and the Pixel's walker reads every app in screen order. The Views app's page had been starting underneath its action bar, which hid the first line of each screen; that was found from a recording and fixed.

The apps were named with the framework first, such as "UIKit probe", and each has a lettered icon, because under a home-screen icon a name beginning "A11y probe" is cut short and all six looked the same. On 19 November they were renamed with "ARIA" first, such as "ARIA UIKit", so that they sit together in an alphabetical list of apps. The names fit under their icons on the iPhone. In the Pixel's app list "ARIA Compose" is cut to "ARIA Comp…" and the other three fit. Only the name under the icon and the title on each app's home screen changed: the bundle and package identifiers are the same, so the recorders and the recordings are unaffected.

## Every screen recorded by machine, 18 November 2026

With an app for each framework on both phones, every entry was recorded in all eight phone apps in one afternoon: a walk of each of the 44 screens, and a press of each control named in the entry's new `press:` line. That is 352 walks and 166 presses: 22 each in SwiftUI and Views, 21 each in UIKit and Compose, and 20 in each of the four React Native and Flutter apps. The web examples were not recorded again. `record.py` gained `all`, which records every entry, and `--missing`, which records only what has no file yet.

The recordings from the two earlier combined apps, `ios-*` and `android-*`, were deleted once every entry had been recorded again.

The first full run was read back before it was trusted, and it showed faults in the recorders, not in the apps. Each was fixed and the affected app recorded again.

- **The Pixel's tidy-up.** TalkBack's log gives a hint before the element it belongs to, so hints were printed above the wrong control. Speech that began with a space, or ran over more than one line of the log, was dropped or cut short. Two of TalkBack's own notes leaked into the text.
- **The Pixel walker stopped where TalkBack would not.** It focused a view that was hidden from accessibility, which sent TalkBack's cursor to the action bar. It listed the text inside a merged element as stops of their own. It skipped a slider that could not be pressed.
- **The Pixel walker missed a stop.** A Compose `TooltipBox` wraps its button in a long-press target of the same size, with the button's label. The walker took the two for one stop and visited only the wrapper, which TalkBack calls "Unlabelled".
- **The Pixel walker assumed the phone was upright.** The phone was lying on its side.
- **Presses were skipped** where a label opens with a drawn symbol or a state word, such as "☑ Agree to terms". A press now falls back to a control whose label contains the words.
- **The iPhone's OCR** read nothing for a caption of one short word, and read "Button Button" for one "Button". It now takes a second look at twice the size in those two cases.
- **The React Native app was upright only on the iPhone,** so long captions were clipped. It now turns with the phone.
- **The iPhone could lock itself during a long run.** The driver now keeps the screen awake while it runs.

The recordings were then read against the pages. Where they disagree is listed in [TODO.md](../TODO.md), for a decision or a listen. Three of the disagreements were checked against the frameworks' own source and hold there too: Flutter 3.50 announces a heading only when `headingLevel` is set, not for `header: true`; Flutter's iOS bridge reads a `checked` or `toggled` element through a native switch that is dimmed unless `enabled: true` is set; and React Native 0.88 on iOS speaks "checkbox" and "radio button" as value text and no other role, and "expanded" but never "collapsed". No page was changed on the strength of a recording alone.

## Guidance in the apps, and the recordings' findings fixed, 19 November 2026

**Guidance screens.** Every entry's screen in all six apps gained a Guidance button in its top bar. It opens that entry's documentation for that app's framework: what the entry does on the web, what the machine recorded in this app, what to ask a developer for, and the newest listening note. None of the words are typed into the apps. `build.py` writes one `guidance.json` per app, as a list of blocks to draw, and each app has one small file that draws them. Each file carries a version code, a short fingerprint of its contents, which is shown at the foot of every Guidance screen and listed in `STATUS.md`.

The button is in the top bar, and an accordion below the components was decided against, for two reasons. An accordion is itself the aria-expanded pattern, which the recordings show React Native and Flutter do not get right on every phone. And anything added below the bar is inside what a recording covers. Both recorders now leave the Guidance button out, as they do Back.

**Fixes.** The findings of 18 November that could be settled without an ear were fixed, in the pages and in the apps. Each page change was first checked against the framework's own source:

- **Flutter headings.** Flutter 3.50 announces a heading on a phone only when `headingLevel` is set (`SemanticsObject.mm`, `BaseRoleConfigurator.java`). `header: true` sets a flag neither phone reads, and that is all a Material `AppBar` sets on its title. The heading, aria-level and landmarks pages now say `headingLevel:`.
- **Flutter toggles on the iPhone.** Flutter stands a native switch in for any node with `toggled` or `checked` that is not in a mutually exclusive group, and enables that switch only when `enabled: true` is set (`FlutterSwitchSemanticsObject`). Without it VoiceOver said "dimmed". The switch, aria-pressed, checkbox and aria-checked pages now ask for `enabled: true`.
- **Flutter checkbox on the iPhone.** It is read as a switch, "Switch button, on", and a `value:` is ignored. The pages had said VoiceOver read "1" or "0" and that a `value:` fixed it; that came from a UIKit re-creation of Flutter's tree on 25 September, not from Flutter. A mixed checkbox reads "off".
- **Flutter radio on the iPhone.** `checked:` gives a radio button no state there. The page now asks for `selected:` as well on iOS, which VoiceOver reads as "selected".
- **React Native role names on the iPhone.** React Native 0.88.1 speaks "checkbox" and "radio button" as words and gives a trait to a few other roles; combobox, menu, menuitem, spinbutton, tab, tablist, radiogroup, alert and toolbar get nothing, and progressbar gets a trait and no word (`RCTViewComponentView.mm`, `accessibilityPropsConversions.h`). "Expanded" is spoken only while open, and "collapsed" never. Ten pages said otherwise and were corrected.
- **React Native mixed checkbox on the Pixel.** For "mixed", React Native builds the description from the label prop and the word "mixed" (`BaseViewManager.java`), so with no label prop TalkBack read "mixed, tick box" and no name. The page now asks for an `aria-label`.
- **The apps' own faults.** Drawn ticks, dots and a letter were being read as part of a control's name in the React Native, Flutter and Compose apps, and are now hidden from the screen reader. The Compose spinbutton is one element with its name. Text fields in the UIKit, React Native and Flutter apps no longer carry their name twice. The Flutter "Validate" button is no longer rebuilt when the error appears, so the screen reader stays on it.

No rating was changed. The ones the recordings put in doubt are listed in [TODO.md](../TODO.md).

**Recordings.** In all, 60 walks and 31 presses were recorded again. Most were the screens whose code changed, each in the app concerned. The rest were a control: three untouched screens, aria-label, aria-live and table, recorded again in all eight phone apps. All 32 control recordings came out the same as on 18 November apart from the date, which shows that the Guidance button changes nothing a recording covers.

**The recorders.**

- **The iPhone recorder strips the app's name from the first caption.** It had been looking for the old names. It now looks for the "ARIA" names, allows for OCR's small and capital letters, and copes with two names in a row, which VoiceOver says when one probe replaces another.
- **Every app opens straight onto a Guidance screen** when asked to at launch, so the screen can be checked without a tap. The commands are in the [README](README.md).
- **Press runs are listed in screen order.** Where a screen has the same control twice, the second one's recording had been listed first on the evidence page.

**A crash found by pressing the button.** The React Native Guidance screen compiled, passed its type check, and crashed when opened. Its code was in `guidance.tsx` beside `guidance.json`, and the bundler tries `.json` first, so the app loaded the data where it wanted the screen. The file is now `guidance-screen.tsx`. It was caught on the Pixel by pressing the button with TalkBack on.

**Housekeeping.** The Views app's build output, 482 files, had been committed by mistake. It is now ignored and out of git's index.

## A hand test of every screen, and the title line marked, 19 November 2026

**The title line.** On the Guidance screen for button, the recording "button, Heading" then "Save, Button", read as two things the example had said, on a screen with one button. The first line is the screen's own title: a walk starts at the top, the title is the entry's name, and VoiceOver calls a title a heading. Every phone walk opens this way. The build now marks that line `[screen title]` and each of the app's captions `[caption]`, on the Guidance screens and the evidence pages. The recording files are unchanged.

**The plan.** Every entry is to be tested by hand in every app, and what is said reported, one entry at a time, the attributes before the roles. [TODO.md](../TODO.md) was reordered to match, and each attribute was given a short numbered set of tests, written from what its recordings leave out, so that every app is put through the same steps and a report can go by number. The roles keep a prose note until their turn.

**What reading every recording turned up.** Writing those notes meant reading all 352 phone walks and their presses. Sixteen oddities that were not on the list are now on their app's line in TODO.md, among them: Flutter on the Pixel said "not ticked" at the press of a switch; the Views toggle button logged its change three times; the Views country picker read no country; and in the Views and React Native apps on the Pixel a pop-up's title was not the first thing heard. Two gaps in the recordings themselves were also found: the tablist press is on "Summary", the tab already chosen, so a change of tab has never been recorded on a phone; and the driver cannot open a UIKit `UIMenu`, so the UIKit menu and the first aria-haspopup button were never opened.

**A stale build.** After the title line was marked, all six apps were rebuilt. The React Native app for the Pixel came out with the old guidance inside: React Native's bundling task watches only JavaScript and TypeScript, so a change to `guidance.json` alone did not rerun it. `android/app/build.gradle` now names that file as an input of the task. The check that caught it was looking for the new version code inside each built app, not on the build's own word that it had finished.

**Tests by hand are kept as recordings.** The first result, aria-label in SwiftUI, was first written as a listening note, a sentence in `entry.yaml`. It belongs with the recordings: a test by hand is a run of numbered steps in one app, the same kind of thing as a machine's run, and worth reading side by side with it. Each now goes in `recordings/<platform>-hand.txt`, and the build shows it first on the evidence page and on the app's Guidance screen. That first test also showed something no recording has: at a real double tap on a button that does nothing, VoiceOver said the button's name again, "Search".

## One folder per entry per framework, 19 November 2026

**Why.** Each entry had one long `entry.yaml` shared by six frameworks, with the claims, the listening notes and the review dates mixed together, and a flat `recordings/` folder of about 19 files told apart only by a prefix in the name. The unit of work had become one entry in one app, tested by hand, and nothing on disk matched it.

**What moved.** Each entry's folder now holds an `entry.yaml` for what every framework shares, and a folder per framework: `uikit`, `swiftui`, `views`, `compose`, `react-native`, `flutter`, and `web`. A framework's folder holds `data.yaml`, which is what the page claims, and `evidence/`, which is everything heard there: `manual.txt` for a test by hand, `auto-walk.txt` and `auto-press-<label>.txt` from the recorders, and `notes.yaml` for the 273 earlier listening notes. Claim and evidence are no longer in one file.

**One spelling.** The frameworks had three names each: `jetpack_compose` in the data, `compose` in the recordings, "Jetpack Compose" on the pages. The folder name is now the key everywhere, in the build and in `docs.yaml`. The pages and their addresses are unchanged.

**React Native and Flutter keep one rating each.** The question of a rating per phone was settled against: people choose those frameworks to ship one codebase to both phones, so the rating is set by the phone that does worse. Their evidence is kept apart, in `evidence/ios/` and `evidence/android/`, so it stays clear which phone set the rating. No rating changed.

**How it was checked.** Each `entry.yaml` was split by its lines, not re-written, so the text is as it was typed. Read back, the data for all 44 entries equalled the data read from the old files, field for field. All 578 recordings were found unchanged at their new paths. The build then wrote the same 102 files: the six `guidance.json` files kept their version codes, so no app needed reinstalling, and the pages differed only in the 148 banner and footer lines that name the files to edit. The build now refuses a file or folder it would not read, saying where it belongs.

**Left as it was.** Fourteen of the web's press recordings, from October, still carry a number in their names from before the recorder named a press by its label. They should be removed when the web reference is recorded again.

## Walks leave out the wrapper, 19 November 2026

A walk used to open with the screen's own title, because the walkers start at the top and the title is the first thing there. On the button screen that put "button, Heading" above "Save, Button". Marking the line `[screen title]` explained it but left it in. A walk should be of the entry's components and nothing else, as a test by hand already is.

- **The recorder drops the title.** `record.py` leaves out the first element a walker stops on when the walker's own marker for it is the entry's name. It goes by the marker, not by what was said, so the landmarks screen, whose one line of text starts with the word "Landmarks", is safe. On the web it leaves out the section's heading and the "end of region" line. The walkers were not changed, so no app needed rebuilding for this: on the phone the cursor still passes over the title, and it is not written down.
- **The saved walks were brought into line, not recorded again.** The title was the first line of all 352 phone walks, each matching the entry's name exactly, and it was taken out of each. The 44 web walks lost their heading line and everything from the "end of region" line on. Nothing else in any file changed. Two fresh recordings on each phone, made with the changed recorder, then came out identical to the edited files: aria-label and button in the Compose app, where a caption reads "Button" just below the title, and aria-label and landmarks in the SwiftUI app.
- **The build refuses a walk that starts with a title,** so an old file or a recorder that stops doing this cannot slip through.
- **Captions stay, marked `[caption]`.** They are the app's labels above its examples and say which example a line belongs to.
- **Press recordings are unchanged.** On the Pixel a press still has a line for where the walker moved away to, which is the title.

## src and dist, apps, attributes and roles, 20 November 2026

The folders were renamed to the usual split between source and output, and the data was named for what it is. Earlier sections of this log keep the names of their day.

| Was | Now |
| --- | --- |
| `maintaining/` | `src/` |
| `maintaining/probes/` | `src/apps/` |
| `maintaining/entries/` | `src/attributes/` for the 21 aria- states and properties, `src/roles/` for the 23 roles |
| `entries/` at the root, the readers' pages | `dist/attributes/` and `dist/roles/`, split the same way as the data |
| `index.md`, `evidence/`, `cheat-sheets/` at the root | the same three inside `dist/` |

- **The readers' pages have new addresses.** A page that was `entries/aria-live.md` is `dist/attributes/aria-live.md`, and `entries/button.md` is `dist/roles/button.md`: a page sits in `dist/` where its data sits in `src/`. A link to an old address, in a bookmark or a message, no longer works. The build writes every link between the pages, so those all follow.
- **The evidence pages stay in one folder,** `dist/evidence/`, since each belongs to a page and is reached from it.
- **`index.md` moved into `dist/` with the rest,** though only the three folders were asked for. It is generated like them.
- **`STATUS.md` stayed in `src/`.** It is generated, but it is the maintainer's tracker and the docs beside it link to it. It and the six `guidance.json` files, which have to sit inside the apps to be built into them, are the only generated files outside `dist/`.
- **The folder says what an entry is.** Each `entry.yaml` had a `kind:` line, `state` or `role`, that decided its section of the index. The folder decides now, the line is gone from all 44 files, and the build refuses one that still has it. `index.yaml` names its sections by folder.
- **The word "probe" is still in the apps.** Only the folder was renamed. The apps' identifiers, such as `uk.co.craigabbott.a11yprobe.swiftui`, and the driver's file names are as they were, and the docs still say "probe apps".
- **The version code covers one more line.** The foot of every Guidance screen names the entry's page, and that address changed. The code used to be worked out before that line was added, so it would not have changed and a phone showing the old address would have looked up to date. The line is now inside what the code is worked out from.

**How it was checked.** Read from their new folders, the data for all 44 entries equalled the data from before, and all 1,083 files under the entries were found in place, unchanged apart from the `kind:` line. The build wrote the same 102 files under their new names. They differ from before only in the banner and footer lines that name files, the links that point at an entry's page or up to the main README, the two closing lines of each Guidance screen, and the six version codes. All six apps were then built from their new location and installed. The first attempt showed the one thing that did not survive the move: the React Native app for the Pixel would not build, because a cache it keeps, which lists where each of its libraries is, still gave the old folder name. With the cache cleared it built. Each app on the Pixel was read back off the phone and found to carry the current version and the new page addresses.

**A locked phone.** A walk run on the Pixel to prove the recorder's new paths saved its file in the right place, but the phone was locked, and what it saved was the lock screen: "Enter PIN" and the digits. The earlier walk was put back. The recorder now refuses to start while the Pixel is locked.

**The recorder, checked on both phones.** With both phones unlocked, the aria-label walk was recorded again in the Compose app on the Pixel and in the SwiftUI app on the iPhone. Each saved into its new folder and came back word for word the same as the walk on file; only the date differed. The walks on file, dated 19 November, were kept, so no page or version code changed.

**An empty folder the old name left behind.** The first build of the Flutter app for the Pixel after the rename made an empty `maintaining/` folder again, with nothing in it but more empty folders: the build tool was tidying the place it used to write to. It was removed, and a second build did not bring it back.

## The layout of a test by hand, 20 November 2026

The tester asked for the `manual.txt` files to be easier to read: a blank line after the header and between one test and the next, the method given as "Swiping to focus and using double tap to activate", and each bracketed line saying plainly what was done, such as "Focus the search button", where it had repeated the wording of the test in `TODO.md`. The two files on record, aria-label in SwiftUI and UIKit, were rewritten, with the words heard unchanged. The build keeps the blank lines on the evidence page and leaves them out of the apps' Guidance screens, where every line is drawn as its own piece of text and a blank one would be an empty thing for a screen reader to land on.

## The Compose button that lost its tap action, 20 November 2026

The test by hand of aria-label in the Compose app found that the first "Search" button, under "Replace the name", was announced as "Search, button" with no "double tap to activate", where the second button had it, and that the two made different sounds at a double tap. The machine's walk of 19 November had shown the same missing hint and nobody had read anything into it.

**The cause.** That button carried `clearAndSetSemantics` on the button itself. The call clears everything the button tells TalkBack before setting the new name. The app had put the role back by hand, but not the tap action, so TalkBack no longer saw something it could activate. The page recommended the same call with no warning.

**The fix.** The call moved to the glyph inside the button, which leaves the button's own role and tap action alone. A new walk then showed "Double-tap to activate" under both buttons. The page's Compose option now says to put the call on the content inside the control and to keep it off the control itself, and the words that showed the fault are kept as a listening note, since the retest replaces the test by hand. The cell went back to waiting to be heard.

**The retest.** Tested by hand again the same day, both buttons said "Search, button, double tap to activate" on focus and made the same thud at a double tap, with nothing spoken. The cell is marked reviewed.

**Still to do.** "Open report" in aria-describedby is built the same way in the Compose app, and its page recommends the same call. It is marked in `TODO.md` to be fixed before it is tested.

## Only what the elements announce, 20 November 2026

The tester asked for none of the test app's scaffolding in the readouts or the pages, only what the elements themselves announce, because the rest is noise for the developers who read them. The title, Back and Guidance had gone on 19 November. This took out what was left.

- **Captions.** The apps draw a caption above each example, such as "Use Toggle", and a walk had recorded it as if it had been announced, shown on the pages with a `[caption]` mark. They were first removed altogether. The tester then asked for them back as comments, because they say which example is which: a caption is now a line starting with `#`, such as `# Use Toggle`, in the file itself. The recorder writes them that way, the 63 caption lines in 31 saved walks were changed, and the build refuses a walk that has a caption as an ordinary line.
- **The web page's own sentences.** Half the sections of the web reference open with a sentence saying what the example is, such as "A button whose only content is an icon, named by aria-label.", and a web walk had it as if VoiceOver had announced it for the component. In 22 web walks it is now a `#` comment, and the web recorder writes it that way. The web recorder itself was not run to check this, because it takes over the Mac.
- **The title after a press.** On the Pixel a press recording had a line for the title, where the walker moves focus before coming back, such as `[moved away] aria-expanded. Heading`. It was removed from 67 files, and the line that follows is now tagged `[moved away and back]`, as on the iPhone and the web. In four files TalkBack had added "Out of list" as focus left a list; that is the entry's own and was kept.
- **The words around a recording.** The paragraph at the top of each evidence page, and the small print on each Guidance screen, no longer explain the bar at the top or the captions. They say that a run is what the components announced.
- **Tests by hand.** A step no longer names an example by its caption. It says "the first search button" and "the second", and the caption sits above that example's steps as a comment.

**How it was checked.** With the changed recorder, the aria-label walk and one aria-expanded press were recorded again in the Compose app on the Pixel. Both matched the cleaned files, word for word, and after the change to comments the walk was recorded once more and came back with its two captions as `#` lines. The same check on the iPhone recorded nothing, because VoiceOver or its Caption Panel was off, and is still to do.

## The American accent in the Flutter app, 20 November 2026

Testing aria-label by hand in the Flutter app on the Pixel, the tester heard the label "Search" in an American accent and the rest, "button, double tap to activate", in the phone's British voice.

**The cause, as far as it was traced.** The app lists no languages. Flutter then takes its one default, American English, as the language the app is in, and passes that to the phone: `Localizations` calls `setApplicationLocale` with it, which the framework describes as "the locale the Flutter app actually uses". The phone is set to British English. That TalkBack switches voice for text marked as another kind of English was not traced in code; it is what was heard.

**The decision.** The app is left as Flutter makes it, so that it shows what a developer gets out of the box, and the trap is written up instead. It is the first of the `framework_notes` in `index.yaml`, which the build prints at the top of a framework's cheat sheet under "On every screen". The cure it names, `supportedLocales`, has therefore not been heard in this project.

**Also heard there.** At a double tap the Flutter button made a click, where the Views, React Native and Compose buttons make a thud. It is recorded in the test by hand and has not been explained.

## The React Native app that would not open, 21 November 2026

Swapped onto the iPhone for the first time since the folders were renamed, the React Native app closed the moment it was opened.

**The cause.** It was the rename again. The iPhone build keeps a generated list of the app's add-on libraries, each with the full path to it, and that list still named `maintaining/probes/react-native`, which no longer existed. Every build since the rename had found none of them and written an empty list. The build still succeeded and the app still carried the right version code, so both checks made at the time passed. On starting, the app met a library it had not registered and stopped.

**The fix.** The generated folder, `ios/build/generated`, was deleted and `pod install` run again, which wrote the list from the new location with both entries in it. The app was rebuilt, installed and started from the Mac, and was still running afterwards.

**What changed in how builds are checked.** "Build succeeded" and a matching version code say nothing about whether an app starts. After a build for the iPhone, the app is now started once before it is called ready. The README has the command, and what to clear if the project is ever moved again.

## Sounds at a double tap, 21 November 2026

The first tests by hand wrote down the sound heard at a double tap, where the tester had mentioned it: a thud on the Pixel, a pop on the iPhone. It was mentioned for some apps and not for others, and the tester confirmed that all four iPhone apps had popped. The sound is the screen reader's own and the same for every control, so it says nothing about the component, and the machine cannot hear it.

**What changed.** The usual sound is no longer written down. A double tap with nothing spoken is `[No announcement]`. A sound that differs from the usual one is a note under the step, since a different sound has pointed at something twice: the Compose button that had lost its tap action clicked where it should have thudded, and the Flutter app on the Pixel clicks, which is still unexplained. Each evidence page says once what the usual sounds are. Six lines changed in five of the aria-label tests by hand.

## The entry pages quote the tests by hand, 21 November 2026

The Evidence section at the foot of each entry's page gave "the latest thing heard for each framework", but took it only from the older listening notes. A framework tested by hand since then still showed a note from September or October, some with labels from the earlier combined app such as "Search (UIKit), Button", or said "no listening note yet". The section now quotes a test by hand where it is as new as the newest note: the device, the date and what was said as each element took focus. For React Native and Flutter there is a line for each phone tested.

## SwiftUI and aria-labelledby: Exact, on one condition, 21 November 2026

Tested by hand, the two SwiftUI examples for aria-labelledby did different things. With the label and the field paired by `.accessibilityLabeledPair`, VoiceOver read the field as "Text field" with no name, where the page had said it would be named; the machine's walk of 18 November had shown the same. With the field inside `LabeledContent`, VoiceOver read one element, "Postcode, text field".

**Why the pairing was thought to work.** It had been heard as "Postcode, text field" on 25 September, on iOS 26, in the earlier combined app, where the example was a row of a list. The code of the pairing is unchanged. iOS has gone to 27 since, and the example now sits on a screen of its own. Which of the two made the difference is not known.

**The decision.** The rating stays Exact, and the page now says what earns it: the field has to be inside `LabeledContent`. That option is first. The pairing stays on the page as a warning. Two fields were added to `data.yaml` to say this: `rating_note`, printed after the rating's meaning, and `warning: true` on an option, which prints "Warning:" before its name. The app's screen is unchanged, with the pairing example still first.

## Tests by hand follow the numbered tests, 21 November 2026

The hand tests had each been written with steps of their own, such as "Focus the label" and "Double tap the text field", worded from the tester's report. The tester then found the numbered tests under each entry in `TODO.md` and asked for the hand tests to follow them. Each `manual.txt` now has every test of its entry, word for word and with its number, and under each what was said. A test that was not done says `[Not tested]`. Where an app has two examples, each one's caption is a comment inside the test.

**What it took.** All 28 files were rewritten. Two tests were added to aria-labelledby in `TODO.md`, coming back to the field and double tapping the label, because the tester had done both in most apps and they had no test to sit under. Every line that had been heard is still in its file. One became a note: in UIKit's aria-hidden test, the finger on "New" had been a step of its own and is now a note under the star test. The line each entry's page quotes from a hand test is now what was said in test 1, the swipe through.

## Tests by hand become Markdown, 21 November 2026

The tester asked for the hand tests to be Markdown, so that they are easier to read: the device, date and method as front matter at the top, and each test as a heading. Each `manual.txt` became `manual.md`. What was said is a list under the test's heading, an example's caption is a smaller heading, silence is `*No announcement*`, and a note is a quoted line starting "Note:".

**What did not change.** The pages and the apps print a test by hand exactly as before, because the build turns the Markdown back into the lines it printed already. All 28 files were converted by script and each read back line for line the same as the file it replaced. After the change the six `guidance.json` files and `STATUS.md` were identical, and the pages differed only in the 44 footers that name the file. So no app needed rebuilding for it.

**Checks the build now makes.** It refuses a line in a `manual.md` that is none of those things and says which line, and it refuses a `manual.txt` left behind.

## A Mobile and a Web set of tests, 21 November 2026

The tests in `TODO.md` were worded for a phone: swipe, double tap, put a finger on. On the Mac the tester moves with the keyboard and presses the space bar or Enter, and a few tests cannot be done at all. The Mac's hand tests had first copied the phone wording, then been reworded one by one. The tester asked for the two to be written out side by side.

**What changed.** Each of the 21 attributes in `TODO.md` now has two numbered sets, Mobile and Web, with the same test under the same number in both. A Web test that cannot be done says "Not applicable" and why, in the list itself. A phone app's `manual.md` uses the Mobile set and the web example's uses the Web set, word for word, and the build now checks every hand test against `TODO.md`: a test worded differently, or missing, stops the build with the two wordings side by side. The roles have no numbered tests yet, so they are not checked.

## Flutter and aria-checked: Similar, with a warning, 21 November 2026

Tested by hand, Flutter's checkbox was a real checkbox on the Pixel, with ticked, not ticked and half-ticked all said. On the iPhone it was read as a switch, "on" and "off", as SwiftUI's and UIKit's are, but the half-ticked one was read as "off". Flutter had been rated Workaround. The README defines Workaround as having no API, and Flutter has one, `Semantics(checked:, mixed:)`, which works for an ordinary checkbox on both phones. The rating was changed to Similar, the same as SwiftUI and UIKit, with a `rating_note` warning that a half-ticked checkbox is read as "off" on the iPhone. The note suggests putting the half-ticked state in the label as well; that has not been heard to work.
