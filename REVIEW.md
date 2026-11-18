# Manual review checklist

This is the by-ear review of the 264 per-platform ratings. The machine recordings already cover what every component says when it gets focus, and most of what is said after a button is pressed. What is left needs a finger on the glass: pressing UIKit controls, flipping SwiftUI toggles, choosing a radio button on Android, and listening for anything the recordings could have missed. The output of the review is a set of corrected ratings and quotes on the entry pages.

Work through the sections in the order given in part 4. Report in the format in part 5. Tick the tracker in part 7 as you go.

## 1. Set up once

- [ ] iPhone 16e: the A11yProbe app is installed. Pixel 9a: the a11yprobe Compose app is installed. If either is missing, ask Claude to rebuild and reinstall it; the commands are in [MAINTAINING.md](MAINTAINING.md).
- [ ] Mac: open `devicetests/web/index.html` in Safari. This is the web reference, the same 44 sections as the two apps. A published copy is at https://claude.ai/artifact/NXBRCtJxDZPab1UoRxNdNJ but the local file is the one the recordings came from.
- [ ] Turn on the on-screen captions so you can copy words exactly instead of remembering them:
  - iPhone: Settings, Accessibility, VoiceOver, Caption Panel.
  - Pixel: Settings, Accessibility, TalkBack, Settings, Advanced settings, Developer settings, Display speech output.
  - Mac: VoiceOver Utility, Visuals, Caption panel.
- [ ] Leave verbosity, hints and the voice at their defaults. The recordings were made at defaults, so anything you change makes the comparison unfair.
- [ ] Open these three files where you can see them while testing: [platforms/matrix.md](platforms/matrix.md) for the ratings, [platforms/heard.md](platforms/heard.md) for the quotes already recorded, and the entry page for the section you are on, `entries/<aria-name>.md`.
- [ ] Know the scale. Each framework heading on an entry page carries one of these sentences, and your job is to say whether the sentence is true of the component you are hearing:
  - **Works like the web.** There is a dedicated API, and the user hears what a web screen reader user would hear. Role and state are both spoken, and a change is announced.
  - **Works like the web, with differences.** It can be done, but the screen reader says it differently: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.
  - **Possible only as a workaround.** There is no API for this. The meaning is carried another way, such as in the label, the hint or the reading order.
  - **No equivalent.** Nothing carries this.

## 2. Gestures you will need

Section titles in both apps and on the web page are headings, numbered 1 to 44, so jumping by heading is the quickest way to move between sections.

- **VoiceOver on the iPhone:** swipe right for the next element. Double tap to activate. Set the rotor to Headings and swipe down to reach the next section title. Swipe up or down on a slider or stepper to change its value. Swipe down once on a focused element to hear any custom content it carries. Three-finger swipe up scrolls. A two-finger Z scrub closes a sheet or alert.
- **TalkBack on the Pixel:** swipe right for the next element. Double tap to activate. Change the reading control to Headings with a three-finger swipe left or right, or a one-finger swipe up then down, then swipe down to reach the next section title. Swipe up or down on a slider to change its value. Two-finger swipe up scrolls. Swipe down then left goes back and closes dialogs.
- **VoiceOver on the Mac:** VO plus right arrow for the next element. VO plus space to activate. VO plus Command plus H for the next heading.

After any double tap, keep your finger off the screen for three seconds before you swipe. Change announcements can arrive late.

## 3. The loop, for every section on every device

1. Read the entry page for the section. Note the "In short" line, then under "What to ask for" find the framework heading you are about to test and note its bold scale sentence and its "What the user hears" quote.
2. In the app, jump to the section heading and swipe right through every element until you reach the next section heading. Components labelled "(UIKit)" or "(Views)" are the older framework for that OS. Components without that label are SwiftUI or Jetpack Compose. Some labels also say which documented option they implement, for example "(UIKit, hint)", "(Views, custom)" or "(announces the change)". The entry page has one paragraph per option under the framework heading, so each labelled component should match one paragraph.
3. For every element, write down exactly what was spoken on focus.
4. If the element changes something when pressed, double tap it, wait three seconds, write down what was spoken, then swipe left and right to land on it again and write down how it reads now. Put a toggle back the way you found it.
5. For a slider, stepper or number picker, swipe up once and write down what was spoken. Note whether a minimum or maximum was ever mentioned.
6. Compare against the page with three questions:
   - **Quote.** Does the "What the user hears" line say what you heard, in the same order? Differences in a single word the screen reader chooses, such as "tick box" against "checkbox", do not count. A missing state, a missing role, or a different order does.
   - **Rating.** Is the bold scale sentence true of what you heard? Use the four definitions in part 1. The commonest mistakes are a cell rated "Works like the web" where the state was never spoken, and a cell rated "with differences" where the state was in fact spoken as a proper state.
   - **Option.** Does the paragraph for that option describe what the component actually did? If the component follows the paragraph and the result is bad, the paragraph is wrong. If the component does not follow the paragraph, the component is wrong and should be rebuilt.
7. Give the cell one verdict: stands, rating wrong, quote wrong, option wrong, component broken, or variant missing from the page.

## 4. Order of work

### Tier A: things only a finger can do

The in-app driver on iOS cannot press a UIKit control and cannot flip a SwiftUI toggle, so none of these change announcements have been recorded. The Android walker never chose a radio button. For each one, write down what is spoken after the double tap and how the control reads when you swipe back onto it.

iPhone, UIKit components:

- [x] 5 aria-expanded: "Show details (UIKit)"
  - Show details (UIKit), Expanded
  - Show details (UIKit), Collapsed
- [x] 6 aria-checked: "Agree to terms (UIKit)" and "Agree to terms (UIKit, before iOS 17)"
  1a. Unchecked
  1b. Checked
  2a. Agree to terms (UIKit, before iOS 17), Unchecked
  2b. Agree to terms (UIKit, before iOS 17), Checked
- [x] 8 aria-pressed: "Bold (UIKit)"
  - Off
  - On
- [x] 13 aria-live: "Add item (UIKit)"
  - !Nothing announced just beeps. It says "Item announced" on the readout, but it didnt actually read anything out
- [x] 14 aria-modal: "Delete item (UIKit)". Note what is read first when the alert appears, then swipe through the alert.
  1. Delete this item?
  2. This cannot be undone.
  3. Cancel, button
  4. Delete, button
- [x] 16 aria-haspopup: "Options (UIKit)" and "Options (UIKit, hint)". Note whether the menu that opens is announced as a menu or pop-up at all.
  - 1a. Rename, button
  - 1b. Delete, button
  - 1c. Dismiss context menu, button
  - 2a. !Doesnt open anything, just re-announces the button label
- [x] 24 checkbox: "Send me updates (UIKit)"
  - Unchecked
  - Checked
- [x] 26 switch: "Notifications (UIKit)"
  - Off
  - On
- [x] 36 tablist: the UIKit tab bar starting "Summary". Double tap a tab that is not selected.
  - Selected items tab, 2 of 2
- [x] 37 menu: "Edit (UIKit)", then swipe through the menu items and note their roles.
  - Cut, button
  - Copy, button
  - Paste, button
- [x] 38 dialog: "Open alert dialog (UIKit)"
  1. Discard changes?
  2. This cannot be undone.
  3. Cancel, button
  4. Delete, button
- [x] 39 alert: "Break connection (UIKit)"
  - !Didn't read anything out. Connection lost is shown on the readout but it didnt announce.
- [x] 40 tooltip: "Info (UIKit)"
  - !Didn't launch a tooltip, just reannounced the button label

iPhone, UIKit components rebuilt on 13 Oct after the results above, to hear again:

- [x] 13 aria-live: "Add item (UIKit)" updates a visible count and posts the announcement one second after the tap, queued. Heard 18 Nov: VoiceOver would not land on the button at all, only on the "0 items in basket (UIKit)" label beside it. Rebuilt the same day so the button and label are hosted as two separate views. Heard again 18 Nov: on focus "Add item (UIKit), button"; after the double tap "Add item (UIKit)" then "1 items in basket (UIKit)"; the label reads the new count. Rating wrong: felt the same as the web, raised to exact.
- [x] 13 aria-live: the SwiftUI "Add item". Heard 18 Nov: after the double tap only "Add item" was re-read and the count was not spoken. Rebuilt the same day to post the announcement one second after the tap. Heard again 18 Nov: "Add item" then "1 items in basket"; a second tap "Add item" then "2 items in basket". Rating wrong: felt the same as the web, raised to exact.
- [ ] 39 alert and 40 tooltip: the UIKit "Break connection (UIKit)" and "Info (UIKit)" were built the same way as the row 13 button and were rebuilt with it on 18 Nov; the revealed text now appears as its own row below the button.
- [ ] 16 aria-haspopup: "Options (UIKit, hint)" now opens an action sheet. Write down what is spoken when it appears and how its items read.
- [ ] 39 alert: "Break connection (UIKit)" now shows "Connection lost" and posts the announcement one second after the tap, not queued. Expect "Connection lost" to be spoken.
- [ ] 40 tooltip: "Info (UIKit)" now reveals "Prices include VAT" under the button when tapped, and so does the SwiftUI "Info". Write down whether the revealed text is spoken.
- [ ] 38 dialog: "Open alert dialog (UIKit)" now has Keep and Discard buttons, as on the web. Only worth a listen if you want the exact words on the page.

iPhone, SwiftUI components whose change announcement is still from the ear transcripts of 25 Sep:

- [ ] 5 aria-expanded: "Show details"
- [ ] 6 aria-checked: "Agree to terms"
- [ ] 8 aria-pressed: "Bold"
- [ ] 24 checkbox: "Send me updates (Toggle)"
- [ ] 26 switch: "Notifications"

iPhone, one focus check the driver could not do:

- [ ] 3 aria-describedby: "Open report (UIKit, custom content)". Focus it with a finger. Write down what is spoken on focus, then swipe down once and write down whether "Opens in a new window" arrives then. The page currently says this wording is unverified.

Pixel:

- [ ] 25 radio: double tap "Express" in the Compose group and "Express (Views)" in the Views group. Note whether "selected" is spoken and whether the other button is heard as "not selected" afterwards.

Optional, if you want the mobile web baseline rather than the desktop one:

- [ ] Open `devicetests/web/index.html` in Safari on the iPhone with VoiceOver and walk the 44 sections. Report only where the words differ from the macOS quote at the top of each entry page.

### Tier B: cells with no quote on the page yet

Every one of these has a walk transcript under Evidence on its entry page, but no "What the user hears" line, because the component was reached by the machine and nothing contradicted the page. Tell me what you hear for these even when it matches. The quote goes onto the page.

- [ ] UIKit: 11 aria-busy, 14 aria-modal, 18 aria-posinset, 19 aria-required, 20 aria-roledescription, 21 aria-controls, 34 list, 35 table, 38 dialog, 39 alert, 42 landmarks, 43 separator, 44 presentation
- [ ] SwiftUI: 26 switch, 42 landmarks
- [ ] Android Views: 4 aria-hidden, 10 aria-current, 11 aria-busy, 12 aria-invalid, 19 aria-required, 35 table, 42 landmarks, 43 separator, 44 presentation
- [ ] Jetpack Compose: 21 aria-controls, 40 tooltip, 42 landmarks

### Tier C: confirmation pass

Everything else. Walk every section on every device following part 3. Report only cells where your verdict is not "stands".

### Out of scope

React Native and Flutter have no probe app, so their 88 ratings rest on documentation and source only. Reviewing them would need two more apps with the same 44 sections, one Expo app and one Flutter app, installed on both phones. Say if you want that built.

## 5. What to tell me

One line per component per step. Give the section number, the device, the component label exactly as the app shows it, the step, the words as the caption panel showed them, and your verdict. Say "nothing" when nothing was spoken. Say how long you waited if you waited.

```
14 iPhone "Delete item (UIKit)": after double tap: "Delete this item? alert". Swiped on: "Cancel, button". Verdict: stands
6 Pixel "Agree to terms (Views, custom)": on focus: "not ticked, Agree to terms (Views, custom), tick box". After double tap: "ticked". Verdict: stands
30 iPhone "Quantity (UIKit)": on focus: "Quantity, 2, Increment, button". Next element: "Decrement, button". Swipe up: nothing. Verdict: rating wrong, propose workaround; two buttons is not an adjustable element
3 iPhone "Open report (UIKit, custom content)": on focus: "Open report (UIKit, custom content), button". Swipe down: "Note, Opens in a new window". Verdict: quote wrong, the hint arrives only on swipe down
```

Rules that make the report usable:

- Quote the words, do not paraphrase. Keep the screen reader's punctuation and capitalisation as the caption shows them.
- Name the component by the label you heard, so I can match it to the code and to the option paragraph.
- Separate "on focus", "after double tap", "swiped on" and "swipe up" into their own clauses, because the page quotes them separately.
- Where you propose a rating, use the scale words: exact, differences, workaround, none.
- Send a batch per section or per device, whichever is less typing. Partial batches are fine.

The minimum useful line, when you are short of time, is `<section> <device> <component>: stands` or `<section> <device> <component>: wrong, heard "<words>"`.

## 6. What happens to each report, and what you check afterwards

For each line I will add the quote to that platform's `heard` list in the YAML, change the `fidelity` where you say the rating is wrong, correct the option paragraph where you say the option is wrong, and rebuild the markdown. Where you say a component is broken I will fix the app, reinstall it, re-record it by machine, and ask you to hear that one component again.

After each batch, check:

- [ ] The entry page `entries/<aria-name>.md`: the bold sentence under the framework heading, the "What the user hears" line, and the ratings table under Evidence all say what you reported.
- [ ] [platforms/matrix.md](platforms/matrix.md): the cell and the derived entry rating in the last column.
- [ ] [platforms/heard.md](platforms/heard.md): your quote appears with the device, date and "by ear".
- [ ] `python3 build.py --check` prints "markdown matches data". I will run it, but it is the one-line proof that the pages and the data agree.

## 7. Progress tracker

One row per section. Tick a cell when you have a verdict for it. A cell marked A has a Tier A item, a cell marked B is a Tier B cell, and a cell marked AB has both.

| # | ARIA | UIKit | SwiftUI | Views | Compose | Web |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | `aria-label` | [ ] | [ ] | [ ] | [ ] | [ ] |
| 2 | `aria-labelledby` | [ ] | [ ] | [ ] | [ ] | [ ] |
| 3 | `aria-describedby` | [ ] A | [ ] | [ ] | [ ] | [ ] |
| 4 | `aria-hidden` | [ ] | [ ] | [ ] B | [ ] | [ ] |
| 5 | `aria-expanded` | [ ] A | [ ] A | [ ] | [ ] | [ ] |
| 6 | `aria-checked` | [ ] A | [ ] A | [ ] | [ ] | [ ] |
| 7 | `aria-selected` | [ ] | [ ] | [ ] | [ ] | [ ] |
| 8 | `aria-pressed` | [ ] A | [ ] A | [ ] | [ ] | [ ] |
| 9 | `aria-disabled` | [ ] | [ ] | [ ] | [ ] | [ ] |
| 10 | `aria-current` | [ ] | [ ] | [ ] B | [ ] | [ ] |
| 11 | `aria-busy` | [ ] B | [ ] | [ ] B | [ ] | [ ] |
| 12 | `aria-invalid` | [ ] | [ ] | [ ] B | [ ] | [ ] |
| 13 | `aria-live` | [x] AB | [x] | [ ] | [ ] | [ ] |
| 14 | `aria-modal` | [ ] AB | [ ] | [ ] | [ ] | [ ] |
| 15 | `aria-valuenow` | [ ] | [ ] | [ ] | [ ] | [ ] |
| 16 | `aria-haspopup` | [ ] A | [ ] | [ ] | [ ] | [ ] |
| 17 | `aria-level` | [ ] | [ ] | [ ] | [ ] | [ ] |
| 18 | `aria-posinset` | [ ] B | [ ] | [ ] | [ ] | [ ] |
| 19 | `aria-required` | [ ] B | [ ] | [ ] B | [ ] | [ ] |
| 20 | `aria-roledescription` | [ ] B | [ ] | [ ] | [ ] | [ ] |
| 21 | `aria-controls` | [ ] B | [ ] | [ ] | [ ] B | [ ] |
| 22 | `button` | [ ] | [ ] | [ ] | [ ] | [ ] |
| 23 | `link` | [ ] | [ ] | [ ] | [ ] | [ ] |
| 24 | `checkbox` | [ ] A | [ ] A | [ ] | [ ] | [ ] |
| 25 | `radio` | [ ] | [ ] | [ ] A | [ ] A | [ ] |
| 26 | `switch` | [ ] A | [ ] AB | [ ] | [ ] | [ ] |
| 27 | `textbox` | [ ] | [ ] | [ ] | [ ] | [ ] |
| 28 | `combobox` | [ ] | [ ] | [ ] | [ ] | [ ] |
| 29 | `slider` | [ ] | [ ] | [ ] | [ ] | [ ] |
| 30 | `spinbutton` | [ ] | [ ] | [ ] | [ ] | [ ] |
| 31 | `progressbar` | [ ] | [ ] | [ ] | [ ] | [ ] |
| 32 | `heading` | [ ] | [ ] | [ ] | [ ] | [ ] |
| 33 | `img` | [ ] | [ ] | [ ] | [ ] | [ ] |
| 34 | `list` | [ ] B | [ ] | [ ] | [ ] | [ ] |
| 35 | `table` | [ ] B | [ ] | [ ] B | [ ] | [ ] |
| 36 | `tablist` | [ ] A | [ ] | [ ] | [ ] | [ ] |
| 37 | `menu` | [ ] A | [ ] | [ ] | [ ] | [ ] |
| 38 | `dialog` | [ ] AB | [ ] | [ ] | [ ] | [ ] |
| 39 | `alert` | [ ] AB | [ ] | [ ] | [ ] | [ ] |
| 40 | `tooltip` | [ ] A | [ ] | [ ] | [ ] B | [ ] |
| 41 | `group` | [ ] | [ ] | [ ] | [ ] | [ ] |
| 42 | `landmarks` | [ ] B | [ ] B | [ ] B | [ ] B | [ ] |
| 43 | `separator` | [ ] B | [ ] | [ ] B | [ ] | [ ] |
| 44 | `presentation` | [ ] B | [ ] | [ ] B | [ ] | [ ] |
