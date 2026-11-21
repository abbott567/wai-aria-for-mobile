# Maintaining this guide

How the files fit together, what the fields mean, and how to rebuild, re-record and review. Readers of the guidance do not need this folder.

- How to change something, with worked examples: [changing-things.md](changing-things.md)
- What is left to do: [TODO.md](../TODO.md) in plain English, and [STATUS.md](STATUS.md) row by row
- How to review by ear and report it: [reviewing.md](reviewing.md)
- How the guide was made, and what moved where: [history.md](history.md)

## The one rule

Everything in `dist/` is generated: nothing there is edited by hand. Everything in `src/` is the source, with two exceptions that the build also writes: `STATUS.md`, and the `guidance.json` inside each of the six apps, which has to sit inside the app to be built into it. The root `README.md` and `TODO.md` are written by hand. Every generated page says so in its last line, with a link to the file to edit instead, and every `guidance.json` says so in its first line.

To change a page, change the data and run the build from the repo root:

```
python3 src/build.py           # write the pages
python3 src/build.py --check   # confirm nothing is out of date, no link is broken, and the apps match the data
```

The build needs PyYAML (`pip3 install --user pyyaml`).

## One key for everything

Each entry goes by its short name, such as `aria-live`. That name finds everything about it:

| What | Where |
| --- | --- |
| The page a reader sees | `dist/attributes/aria-live.md` (a role's is under `dist/roles/`) |
| Its evidence page | `dist/evidence/aria-live.md` |
| Its data | `src/attributes/aria-live/` (a role's is under `src/roles/`): `entry.yaml` for what every framework shares, and a `data.yaml` in each framework's folder |
| What was heard | the `evidence` folder inside each framework's folder there |
| Its screen in each probe app | "aria-live" on the home list |
| Its review status | the aria-live row in [STATUS.md](STATUS.md) |

Each entry also has a `number` in its `entry.yaml`. It sets the order the entries appear in, on the index and in the apps, and is never shown. Which of the two groups an entry is listed under is decided by the folder it is in, `attributes/` or `roles/`; in the apps the attributes have the lower numbers. To add an entry, make its folder under one of the two, give it the next free number and add it to the web reference and the six probe apps under the same name. The build fails if the apps and the data disagree.

## What is in this folder

- `README.md` - this page
- `changing-things.md` - how to change a rating, the advice, a quote or a listening note, step by step
- `../TODO.md` - the plain-English to-do list at the root, written by hand. It is organised by role and attribute: the attributes first, then the roles, the common ones leading in each. Under each are nine ticks: the web example on the Mac, the four apps on the iPhone and the four on the Pixel, with anything known about one app written after that app's name. Each entry opens with "Not done by machine", then a numbered set of tests to run by hand in every app and report by number (the roles still have a "Check by hand" note until their tests are written). Both are written from that entry's recordings: rewrite them when the entry is recorded again or its `press:` list changes; `STATUS.md` is the same work seen by device. Update it whenever `STATUS.md` changes: tick or remove what is done, and add what is new under the entry it belongs to
- `STATUS.md` - generated: what has been reviewed, what is waiting on a listen, and what comes next
- `reviewing.md` - how to do a by-ear review and how to report it
- `history.md` - the closed log: steps taken, facts checked, decisions settled, provenance and sources
- `other-observations.md` - things noticed while testing that are not about the entry being tested, such as a field reached before its label. Written by hand, added to as they turn up, and gone through at the end of testing to decide what becomes of each
- `build.py` - writes everything in `../dist/` (`index.md`, `attributes/`, `roles/`, `evidence/`, `cheat-sheets/`), `STATUS.md` and each app's `guidance.json` from the data
- `index.yaml` - the sections of `dist/index.md`, one for each of the two folders of entries, the open items listed at the foot of `STATUS.md`, and `framework_notes`: things that hold on every screen of one framework, printed at the top of its cheat sheet
- `docs.yaml` - the documentation link map, one table per framework from an API identifier to a title and URL. The build scans each option paragraph for backticked identifiers and adds a Docs line from this table; aliases map prose names such as `isChecked` to the documented setter
- `attributes/` and `roles/` - one folder per entry: the aria- states and properties in the first, the roles in the second. The folder an entry is in says which it is, and so which section of the index lists it. Inside an entry's folder, `entry.yaml` and one folder per framework, each with a `data.yaml` and an `evidence/` folder. The layout is under "What is in an entry's folder" below
- `apps/` - the probe apps and the scripts that record them
  - `ios/` - the two iPhone-only apps, one in SwiftUI (`SwiftUI/`) and one in UIKit (`UIKit/`), as two targets of one project generated with xcodegen from `project.yml`
  - `android/` - the two Pixel-only apps, one in Compose (`app/`) and one in Android Views (`views/`), as two modules of one Gradle project. `app/` also holds the TalkBack walker
  - `react-native/` - the React Native app, which runs on both phones. The 44 screens are in `entries.tsx`
  - `flutter/` - the Flutter app, which runs on both phones. The 44 screens are in `lib/entries.dart`
  - `web/` - the reference page in plain HTML and ARIA
  - `shared/` - the recorder's driver for all four iPhone apps, the script that copies it into the React Native and Flutter ones, `GuidanceData.swift`, which reads `guidance.json` for the SwiftUI and UIKit apps, and `make-icons.swift`, which draws the six apps' lettered icons
  - `record.py` - records one entry on one platform and saves it in the entry's folder
  - `install.py` - installs the built apps on the phones, and makes room on the iPhone when it is full
- `sources/annotation-kit/` - the SwiftUI and Compose notes from the annotation kit work (May to September 2026), kept as a source; its `README.md` says which parts the Appt pass has since superseded

## What is in an entry's folder

One folder per entry, and inside it one folder per framework:

```
src/attributes/aria-live/
  entry.yaml              what every framework shares
  web/
    evidence/             what the web reference said
  swiftui/
    data.yaml             the claim for SwiftUI: its rating, what to ask for, the code
    evidence/             what was heard in the SwiftUI app
  uikit/  views/  compose/        the same
  react-native/
    data.yaml             one rating for both phones
    evidence/
      ios/                what was heard on the iPhone
      android/            what was heard on the Pixel
  flutter/                the same as react-native
```

- **A claim and its evidence are kept apart.** `data.yaml` holds what the page says for one framework. Everything that was heard there is in the `evidence` folder beside it.
- **The folder names are the frameworks' names everywhere:** `uikit`, `swiftui`, `views`, `compose`, `react-native` and `flutter`, in the build, in `docs.yaml` and in the folders. The pages print them as UIKit, SwiftUI, Android Views, Jetpack Compose, React Native and Flutter, and their addresses use those longer names.
- **React Native and Flutter have one rating each, set by the phone that does worse.** People choose those frameworks to ship one codebase to both phones, so the developer is asked for one thing and it has to work on both. A rating that held on only one phone would mislead. Their evidence is kept apart for each phone, in `evidence/ios/` and `evidence/android/`, so it stays clear which phone set the rating. Settled on 19 November 2026.
- **The build reads only these files.** A file or folder anywhere else inside an entry's folder stops the build, with a message saying where it belongs.

### entry.yaml

What every framework shares.

| Field | Meaning |
| --- | --- |
| `slug`, `name` | The entry's short name, which is also its folder name, and its full title |
| `number` | Its place in the order, on the index and in the apps' home lists. Never shown. Whether the entry is an attribute or a role is not written here: the folder it is in says so |
| `web` | What the attribute does on the web, in one sentence |
| `summary` | The "In short" line on the page |
| `hears` | One summary quote each for `web`, `ios` and `android`, printed as "What the user hears" |
| `findings` | The "Why" paragraph: what each screen reader said, where that differs from the web, and why the ratings fall where they do |
| `notes` | Working notes. Not printed |
| `appt` | The folder in the Appt code-examples repo that covers the concept. That repo has UIKit, Android Views and React Native samples only; Appt's SwiftUI and Compose samples are in `appt-samples` under the same technique names: `https://github.com/appt-org/appt-samples/tree/main/data/en/<technique>` |
| `press` | The labels of the controls the recorder presses on this entry's screen, such as `[Save draft, Break connection]`. Only entries with something to press have the line. Not printed |

### data.yaml

One in each framework's folder.

| Field | Meaning |
| --- | --- |
| `rating` | Exact, Similar, Workaround or None. The four words are defined in the root [README](../README.md#the-four-ratings). React Native and Flutter have one rating each, set by the phone that does worse |
| `options` | The ticket paragraphs, each with a `name` and `text`. The first is the usual choice. One that also has `warning: true` is something not to do: it is printed with "Warning:" before its name, and goes after the options that work |
| `rating_note` | Optional. One or two sentences printed straight after the rating's meaning, for a rating that holds only if something is done a particular way, such as "This holds only when the field sits inside `LabeledContent`." |
| `recommend` | The older one-line recommendation, used only when a cell has no options |
| `api` | The one-line API summary printed on the cheat sheets |
| `mechanism` | How the API carries the meaning. Kept in the data, not printed. See the tags below |
| `reviewed` | The date this cell was given a verdict by ear |
| `to_hear` | A specific listen that is waiting, written as an instruction. It puts the cell under "Next" in STATUS.md. Remove it when the listen is reported |
| `reviewed_ios`, `reviewed_android`, `to_hear_ios`, `to_hear_android` | The same two fields in the `react-native` and `flutter` files, whose one rating covers two phones that are reviewed separately |
| `no_component` | `true` where the probe app has nothing to listen to for this cell. It must match the app; the build checks |

The web reference has no rating, so it has no `data.yaml` until it is reviewed or a listen is waiting. Then `web/data.yaml` holds a `reviewed` or `to_hear` line and nothing else.

The mechanism tags:

| Tag | Meaning |
| --- | --- |
| state | a property, trait or flag the screen reader reads |
| action | something the user performs |
| value | free text in the value or state-description slot |
| ref | a relationship to another element |
| event | a notification the app posts, which the screen reader speaks without moving focus |
| workaround | achievable without a dedicated API |
| none | no equivalent |

A tag with a slash, such as `state / none`, means the two operating systems a framework runs on differ.

### The evidence folder

What was heard for one entry in one framework. For React Native and Flutter these files are one folder further in, under `ios/` or `android/`.

| File | What it is |
| --- | --- |
| `manual.md` | A test of the entry in that app by hand, with a real swipe and double tap. It is Markdown, laid out as shown below this table: every numbered test of the entry from `TODO.md` is a heading, and under it is what was said, as the tester reported it, without the screen's title or the buttons in the top bar |
| `auto-walk.txt` | The recorder's walk through every element on the entry's screen |
| `auto-press-<label>.txt` | The recorder focusing one control, activating it, leaving and coming back. Its header also names the target. Where a screen has the same control more than once, one per option, the later ones are numbered in screen order: `-2`, `-3` |
| `notes.yaml` | The earlier listening notes, each with a `date`, a `device`, a `method` and the `text` heard, oldest first. The entry's page shows the newest; the evidence page shows them all |

The two kinds of `auto-` file share one layout: header lines for the device, the date and the method, then the lines the screen reader spoke. A line in brackets is the step taken.

A test by hand is laid out differently, as Markdown, so that it reads well in an editor or a preview and can be edited by hand:

```
---
device: Pixel 9a, Android 17, TalkBack 17.1.0
date: 2026-11-20
method: Swiping to focus and using double tap to activate
---

## 1. Swipe right through everything below the title.

### Replace the name

- Search, button, double tap to activate

### Icon with a description

- Search, button, double tap to activate

> Note: The label "Search" was in an American accent

## 2. Double tap "Search". Wait three seconds.

*No announcement*
```

| In the file | What it is |
| --- | --- |
| The lines between the two `---` | The device, the date and the method. The method line is always the same for the phones; on the Mac it is "Moving focus with VoiceOver and pressing the space bar to activate" |
| `## 1. Swipe right ...` | One of the entry's numbered tests from `TODO.md`, word for word and with its number. `TODO.md` gives each entry two sets, Mobile and Web: a phone app's file uses the Mobile set and the web example's file uses the Web set, where the same test is worded for a keyboard ("Move right through everything below the heading.", "Press the space bar or Enter on ..."). Every test of the set is there. The build checks all of this against `TODO.md`, so if a test is reworded or added there, change that entry's hand tests to match |
| `- Search, button` | Something the screen reader said. One line for each stop, in the order they were met |
| `*No announcement*` | Nothing was said. `*Not tested*` means the test was not done. `*Not applicable*` goes under a Web test that cannot be done on a Mac; the test itself, in `TODO.md`, says why. Any line wholly in asterisks stands in for speech |
| `### Replace the name` | The caption of an example, where an app has more than one. The lines below it belong to that example. On the web it is the page's own sentence about the example |
| `> Note: ...` | A remark of the tester's about the line above it, such as a sound that was not the usual one |

The build refuses anything else in the file and says which line. The sound a screen reader makes by itself at every double tap, a pop from VoiceOver on the iPhone and a thud from TalkBack on the Pixel, is not written down, because it says nothing about the component.

The evidence page and the app's Guidance screen print a test by hand the way they print a recorder's file: the test in square brackets, a caption or a note as a line starting with `#`, silence as `[No announcement]`. The Guidance screen leaves out the blank lines, because there each line is a piece of text of its own.

- **A recording is of what the entry's own components announce, and nothing else.** None of the test app's scaffolding is in it as a readout: not the title, Back and Guidance in the bar at the top of an app's screen, and on the web not the section's heading or its "end of region" line. Developers read these recordings, and to them the rest is noise.
- **A caption is kept as a comment.** The apps draw a caption above each example, such as "Use Toggle", and the screen reader reads it on the way past. It is not something the component announced, so a walk has it as a line starting with `#`, which names the example below it: `# Use Toggle`. A test by hand has the same line above the steps for that example. The web reference has no captions, but half its sections open with a sentence saying what the example is, and a web walk keeps that sentence the same way: `# A button whose only content is an icon, named by aria-label.` The pages and the Guidance screens print these lines as they are.
- **`record.py` does this** as it tidies the raw output. The walkers pass Back and Guidance by. They still stop on the title and on each caption: the title is dropped by the walker's own marker for it, and a caption is turned into a comment by its words, which `apps/captions.py` reads from the app's source, or for the web from the page's `what` paragraphs. The build refuses a walk that has a title or a section heading in it, or a caption written as if it had been announced.
- **Only four header lines mean anything to the build:** `# device:`, `# date:`, `# method:` and, in a press, `# target:`, at the top of the file. Any other line starting with `#` is a comment in the transcript: a caption, or a tester's remark starting `# note:`.
- **A press on the Pixel leaves the title out too.** After pressing a control the walker moves focus away and back, and the title is where it moves to. What TalkBack said there is dropped, so the file goes from `[activated]` to `[moved away and back]`, as it does on the iPhone and the web. Where TalkBack added something of the entry's own as focus left, such as "Out of list", that is kept on a `[moved away]` line.
- **On the Pixel a line starting `(hint)` is TalkBack's usage hint,** printed under the control it belongs to. A bare `[activated]` means the press was followed by silence.
- **Claude writes `manual.md` from the tester's report,** and never puts the tester's name in it, because the file is shown on the evidence page and in the app. A later test of the same app replaces it. Its date and the `reviewed` line in `data.yaml` are set together.
- **`record.py` writes the two `auto-` files** and overwrites the one of the same name. It never writes or removes `manual.md` or `notes.yaml`.
- **A test by hand is shown first.** Where an app has one, the evidence page and the app's Guidance screen put it above the machine's runs. The Evidence section at the foot of the entry's own page quotes it too, in place of an older listening note: one line per phone, with what was said as each element took focus. The Guidance screen then drops its "Last listening note" if that note is older than the test.
- **Fourteen of the web's press recordings carry a number in their name,** such as `auto-press-01-open-dialog.txt`. They date from October, before the recorder named a press by its label alone. When the web reference is recorded again, remove them, or each of those presses will be listed twice.

## The Guidance screens in the apps

Every entry's screen in every probe app has a Guidance button in its top bar. It opens that entry's documentation for that app's framework: what the entry does on the web, what the machine recorded in this app, what to ask a developer for, and the newest listening note.

- **Nothing is typed into the apps.** The build writes one `guidance.json` per app: `apps/ios/SwiftUI/`, `apps/ios/UIKit/`, `apps/android/app/src/main/assets/`, `apps/android/views/src/main/assets/`, `apps/react-native/` and `apps/flutter/assets/`. Each is a list of blocks to draw for each entry: a heading, a paragraph, the lines of a recording, or small print. The words, the section names and their order are decided in `guidance_blocks()` in `build.py`; each app has one small file, `Guidance.swift`, `Guidance.kt`, `guidance-screen.tsx` or `guidance.dart`, that only draws them.
- **An app shows what it was built with.** After a change to an entry's advice, or a new recording, run the build and then rebuild and reinstall the apps. The last line of every Guidance screen is a version code, and `STATUS.md` lists the current one for each app. If the two differ, the app on the phone is behind.
- **The recorders leave the Guidance button out,** as they do Back. It is in the top bar so that nothing below the bar, which is what a recording covers, changes.

## Changing a rating or a recommendation

The steps, with worked examples and what to do when the build complains, are in [changing-things.md](changing-things.md). In short: edit the `data.yaml` in that framework's folder, put what was heard in the `evidence` folder beside it, and run the build.

If a recommendation changed, change the component in that framework's probe app. Each screen implements the options on the row's page for its framework and nothing else, and a caption above a component is the option's `name`. Then reinstall and re-record the row.

## Rebuilding and reinstalling the probe apps

Both phones must be plugged in and unlocked. The identifiers below are those of the Pixel 9a and iPhone 16e used so far; `adb devices` and `xcrun devicectl list devices` show the current ones.

There are six apps, one per framework. Nothing in one framework's app is built with another framework, so what a screen reader says in the UIKit app is what UIKit does.

Compose and Views, from `src/apps/android/`:

```
JAVA_HOME=/opt/homebrew/opt/openjdk@17/libexec/openjdk.jdk/Contents/Home ANDROID_HOME=~/Library/Android/sdk /opt/homebrew/opt/gradle@8/bin/gradle :app:assembleDebug :app:assembleDebugAndroidTest :views:assembleDebug
```

If the Pixel shows as unauthorized, unlock it and accept the "Allow USB debugging" prompt.

SwiftUI and UIKit, from `src/apps/ios/`:

```
/opt/homebrew/bin/xcodegen
xcodebuild -project A11yProbe.xcodeproj -scheme A11yProbeSwiftUI -destination 'id=00008140-000535A40203801C' -derivedDataPath build -allowProvisioningUpdates build
xcodebuild -project A11yProbe.xcodeproj -scheme A11yProbeUIKit -destination 'id=00008140-000535A40203801C' -derivedDataPath build -allowProvisioningUpdates build
```

Four things to know about the iPhone builds:

- **The apps stop opening after seven days.** They are signed with a personal team, whose profile lasts a week. The phone then says the app is no longer available. Rebuild and reinstall.
- **`-allowProvisioningUpdates` is required.** Without it the build fails with "No profiles for ...".
- **"iOS is not installed" means the platform component is missing.** `xcrun simctl runtime list` shows nothing when it is. `xcodebuild -downloadPlatform iOS` fetches it.
- **While the recorder's tunnel is open, build for any iPhone rather than this one.** With the tunnel running, `-destination 'id=...'` fails after a wait with "Timed out waiting for all destinations". `-destination 'generic/platform=iOS'` builds the same app, and the recorder installs it.

React Native, from `src/apps/react-native/`. The first build of each takes several minutes:

```
npm install
cd ios && LANG=en_US.UTF-8 pod install && cd ..
(cd ios && xcodebuild -workspace A11yProbeRN.xcworkspace -scheme A11yProbeRN -configuration Release -destination 'id=00008140-000535A40203801C' -derivedDataPath build -allowProvisioningUpdates build)
(cd android && JAVA_HOME=/opt/homebrew/opt/openjdk@17/libexec/openjdk.jdk/Contents/Home ANDROID_HOME=~/Library/Android/sdk ./gradlew assembleRelease)
```

Flutter, from `src/apps/flutter/`:

```
flutter build ios --release
JAVA_HOME=/opt/homebrew/opt/openjdk@17/libexec/openjdk.jdk/Contents/Home ANDROID_HOME=~/Library/Android/sdk flutter build apk --release
```

Both are release builds, so the app carries its own code and runs with the phone unplugged. `pod install` fails without the `LANG` setting. CocoaPods and Flutter were installed with Homebrew on 18 November 2026.

**If the React Native project is ever moved or its folder renamed, clear what it generated before building.** Both of its builds keep generated files that give the full path to the project, and neither notices when the path stops existing. For the iPhone, delete `ios/build/generated` and run `pod install` again: otherwise the build succeeds, with none of the app's add-on libraries registered, and the app closes the moment it is opened. For the Pixel, delete `android/build`, `android/app/build`, `android/.gradle` and `android/app/.cxx`: otherwise the build fails outright.

**A build that succeeds is not an app that starts.** After building the React Native or Flutter app for the iPhone, open it once before relying on it. From the Mac: `xcrun devicectl device process launch --console --device B672D7B9-BC06-58A4-994D-00837D5FA865 uk.co.craigabbott.a11yprobe.rn` starts it and prints why it stopped, if it does.

Installing what has been built, from the repo root:

```
python3 src/apps/install.py android all
python3 src/apps/install.py ios swiftui
python3 src/apps/install.py ios uikit
python3 src/apps/install.py ios rn          # or: ios flutter
```

**The iPhone holds only three of the four probe apps at once.** Apple allows three apps signed with a free developer account on a device. When the iPhone is full, installing one probe removes another: the Flutter or React Native one first, since SwiftUI and UIKit are needed most often. Installing an app again takes seconds. A paid developer account would lift the limit, and the seven-day expiry with it. The Pixel has no limit and holds all four of its apps.

All four iPhone apps use one recorder driver, `shared/ProbeDriver.swift`. The SwiftUI and UIKit apps compile that file directly. The React Native and Flutter apps carry a copy, so after editing it run `python3 src/apps/shared/copy-driver.py`, then rebuild all four.

Opening one entry directly, without touching the phone. On the iPhone the bundle ends in `swiftui`, `uikit`, `rn` or `flutter`:

```
xcrun devicectl device process launch --terminate-existing --device B672D7B9-BC06-58A4-994D-00837D5FA865 uk.co.craigabbott.a11yprobe.uikit -- -entry aria-live
~/Library/Android/sdk/platform-tools/adb shell am start -n uk.co.craigabbott.a11yprobe.compose/.MainActivity --es entry aria-live
~/Library/Android/sdk/platform-tools/adb shell am start -n uk.co.craigabbott.a11yprobe.views/.MainActivity --es entry aria-live
~/Library/Android/sdk/platform-tools/adb shell am start -a android.intent.action.VIEW -n uk.co.craigabbott.a11yprobe.rn/com.a11yprobern.MainActivity -d a11yprobe://aria-live
~/Library/Android/sdk/platform-tools/adb shell am start -n uk.co.craigabbott.a11yprobe.flutter/uk.co.craigabbott.a11yprobe.a11yprobe_flutter.MainActivity --es entry aria-live
open "src/apps/web/index.html#aria-live"     # in Safari; #all shows every entry on one page
```

Opening an entry's Guidance screen directly, to check it without pressing the button. Every app has a way:

```
xcrun devicectl device process launch --terminate-existing --device B672D7B9-BC06-58A4-994D-00837D5FA865 uk.co.craigabbott.a11yprobe.swiftui -- -entry aria-live -guidance
xcrun devicectl device process launch --terminate-existing --device B672D7B9-BC06-58A4-994D-00837D5FA865 uk.co.craigabbott.a11yprobe.uikit -- -entry aria-live -guidance
xcrun devicectl device process launch --terminate-existing --device B672D7B9-BC06-58A4-994D-00837D5FA865 uk.co.craigabbott.a11yprobe.rn -- -entry aria-live -guidance YES
xcrun devicectl device process launch --terminate-existing --device B672D7B9-BC06-58A4-994D-00837D5FA865 uk.co.craigabbott.a11yprobe.flutter -- -entry aria-live -guidance
~/Library/Android/sdk/platform-tools/adb shell am start -n uk.co.craigabbott.a11yprobe.compose/.MainActivity --es entry aria-live --ez guidance true
~/Library/Android/sdk/platform-tools/adb shell am start -n uk.co.craigabbott.a11yprobe.views/.MainActivity --es entry aria-live --ez guidance true
~/Library/Android/sdk/platform-tools/adb shell am start -a android.intent.action.VIEW -n uk.co.craigabbott.a11yprobe.rn/com.a11yprobern.MainActivity -d a11yprobe://aria-live/guidance
~/Library/Android/sdk/platform-tools/adb shell am start -n uk.co.craigabbott.a11yprobe.flutter/uk.co.craigabbott.a11yprobe.a11yprobe_flutter.MainActivity --es entry aria-live --ez guidance true
```

## Recording by machine

One command records one entry on one platform and saves it in the entry's folder. The entry is given by its name. Run it from the repo root, then run the build.

To record everything in one app, give `all` in place of the name. It carries on past a failure, lists what failed at the end, and stops after three failures in a row, which usually means the phone has locked:

```
python3 src/apps/record.py compose walk all                      # all 44 screens, about 20 minutes
python3 src/apps/record.py compose press all                     # every control on a `press:` line
python3 src/apps/record.py compose press aria-checked            # one entry's `press:` controls
python3 src/apps/record.py compose walk all --missing            # only what has no recording yet
/usr/bin/python3 src/apps/record.py uikit walk all --tunnel HOST PORT
```

Walk before pressing: the presses read the walk to see how many controls share a label. Turn the phones down first, because the screen readers speak throughout.

One at a time:

```
python3 src/apps/record.py web walk aria-live
python3 src/apps/record.py web press aria-live "Add item" [presses]
python3 src/apps/record.py compose walk aria-live
python3 src/apps/record.py views press aria-live "Add item" [presses] [nth]
python3 src/apps/record.py rn-android walk aria-live
python3 src/apps/record.py flutter-android press aria-live "Add item" [presses] [nth]
/usr/bin/python3 src/apps/record.py swiftui walk aria-live --tunnel HOST PORT
/usr/bin/python3 src/apps/record.py uikit press aria-live "Add item" [presses] [nth] --tunnel HOST PORT
/usr/bin/python3 src/apps/record.py rn-ios walk aria-live --tunnel HOST PORT
/usr/bin/python3 src/apps/record.py flutter-ios press aria-live "Add item" [presses] [nth] --tunnel HOST PORT
```

There is one platform per app and phone: `web`; `swiftui` and `uikit` on the iPhone; `compose` and `views` on the Pixel; and `rn-ios`, `rn-android`, `flutter-ios` and `flutter-android`. On 18 November 2026 every entry was walked, and its `press:` controls pressed, in all eight phone apps. The devices were Android 17 with TalkBack 17.1.0, iOS 27.0.1 and macOS 27.2.1.

- **A walk** focuses every element of the entry in turn, in reading order. The app's own scaffolding is left out, because it is not part of the entry: the title, Back and Guidance in the bar at the top. A caption above an example is kept as a comment.
- **A press** focuses one control, activates it, moves away and comes back. The control is the one whose label starts with the words given, or failing that one whose label contains them, since a label can open with a state word: "collapsed, Show details". `nth` picks between controls that share a label, counting from 1.
- **The Pixel recorder lives in the Compose app's test APK** but can walk any app, so the Compose app must be installed whichever app is being recorded.
- **On the iPhone, the recorder installs the app it is about to record**, since only three of the four fit.
- **Android** reads TalkBack's own log. The script turns TalkBack on and leaves it on. It refuses to start while the Pixel is locked: on 20 November 2026 a walk run against a locked phone recorded the lock screen's PIN pad in place of the entry.
- **On the Pixel the walker moves TalkBack's cursor; it does not swipe.** It stops where TalkBack would: on anything that can be pressed, ticked, typed in or focused, and on plain text that nothing focusable speaks for. A wrapper and the control inside it can both be stops, as a Compose `TooltipBox` and its button are. Where TalkBack logs the same phrase twice in a row for one stop, the second cuts the first off as it starts, so the recording has it once.
- **The web** reads macOS VoiceOver's last phrase over AppleScript. "Allow VoiceOver to be controlled with AppleScript" must be on in VoiceOver Utility. The script mutes the Mac, takes over Safari and VoiceOver for about a minute, then quits VoiceOver and restores the sound. Do not run it while using the Mac. It leaves Safari open on the entry.
- **iOS** reads VoiceOver's Caption Panel by OCR, so its punctuation is less sure than its words: a comma can go missing. The OCR tool takes a second look at twice the size when it reads nothing, or reads a word twice running. The phone must be unlocked with VoiceOver and its Caption Panel on. It needs a tunnel, left running in another terminal: `~/Library/Python/3.9/bin/pymobiledevice3 remote start-tunnel --native` prints the HOST and PORT. The `--native` tunnel rides on the one Xcode already keeps and needs no root. Use `/usr/bin/python3` for the recorder, because that is the Python with pymobiledevice3.
- **Quieten the phones first, on the phones.** A script cannot turn TalkBack's own volume down: on Android 17 the command to set it is accepted and changes nothing.

How the iOS recorder works, and what to make of its output:

- **Each element gets 4.5 seconds.** The driver in the app moves VoiceOver's cursor, and the recorder screenshots the Caption Panel four seconds later, once the speech and any hint have finished. A caption caught mid-speech has one word highlighted, which OCR reads badly.
- **Look-alike letters are corrected from the element's own label.** OCR cannot tell I from l or 0 from O in the panel's font. The driver logs each element's label, and a caption word that matches a label word apart from those letters, or apart from capitals, is given the label's spelling: "Ulkit" becomes "UIKit". Nothing else is changed.
- **A press is made by the app, not by a finger.** A SwiftUI or Flutter control is activated through the accessibility API. A UIKit control declines that, so the driver sends its touch-up action, or flips it if it is a switch. A React Native control declines it too, so when the recorder launches that app each control also answers the accessibility call; nothing a person hears changes. The control's own handler runs either way, so an announcement the app posts is recorded. After the press the cursor moves to another element and back, so the recording shows how the control reads in its new state.
- **What still needs an ear:** what VoiceOver itself says at the moment of a real double tap. When the driver expanded the UIKit "Show details" button, VoiceOver said nothing, where a double tap on 13 October 2026 spoke "Expanded". A walk also places the cursor on each element in turn, so it does not show a name VoiceOver speaks only on entering a group, such as "Delivery speed" ahead of the first radio button. Hear those by ear, following [reviewing.md](reviewing.md).

To check that the iOS driver finds what it should, without a tunnel or VoiceOver, launch a walk with the console attached. It prints a marker for each element it visits, and with `--debug-frames` it first lists everything it can see. The bundle ends in `swiftui`, `uikit`, `rn` or `flutter`:

```
xcrun devicectl device process launch --console --terminate-existing --device B672D7B9-BC06-58A4-994D-00837D5FA865 uk.co.craigabbott.a11yprobe.swiftui -- -entry aria-live --walk --debug-frames
```
