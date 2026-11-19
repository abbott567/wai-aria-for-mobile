# To do

The plain-English list of what is left, in the order to do it. Tick things off as you go.

This page is written by hand and Claude keeps it up to date as you report results. The full tracker, with every row and every framework, is [maintaining/STATUS.md](maintaining/STATUS.md).

Last updated 19 November 2026.

## 1. Check the six apps

There is now one test app for each framework, so nothing in one framework's app is built with another. Each has its own lettered icon. Every name starts with "ARIA", so the apps sit next to each other in an alphabetical list.

| Phone | Apps |
| --- | --- |
| iPhone | ARIA SwiftUI (S), ARIA UIKit (U), ARIA RN (RN), ARIA Flutter (F) |
| Pixel | ARIA Compose (C), ARIA Views (V), ARIA RN (RN), ARIA Flutter (F) |

- [ ] **Find the four apps on the Pixel.** Swipe up from the home screen to open the full list of apps. They are together under A. Only apps you put there yourself show on the home screen. Press and hold one to drag it to the home screen.
- [ ] **One name is cut short on the Pixel.** "ARIA Compose" shows as "ARIA Comp…" in the app list. The green C icon still tells it apart, and the other names fit on both phones. Tell Claude if you want a shorter name for it.
- [ ] **Open the apps on the iPhone.** SwiftUI, UIKit and RN are installed. Flutter is not there right now. See the first decision in section 6.
- [ ] **Commit, if you are happy.** The new apps and everything that goes with them are uncommitted on the `restructure` branch.

## 2. What the machine recordings found

On 18 November every screen in all eight phone apps was recorded by machine: the screen reader's own words as it stepped through each screen, and again as each button was pressed. The recordings are on the evidence pages. Claude then read every one against its page.

Most match. These do not. **Nothing on the pages has been changed yet.** Tell Claude which to fix, or listen first if you would rather hear it yourself.

Flutter does something its pages do not expect. Flutter's own code confirms each of these:

- [ ] **Flutter headings are not announced as headings, on either phone.** Screens: heading, aria-level and landmarks. Recorded: "Your basket", with no "heading". The pages say to set `header: true`. Flutter 3.50 only announces a heading when it is given a heading level. The fix is to change the pages and the app to `headingLevel`, then record again.
- [ ] **Flutter switches and checkboxes are read as "dimmed" on the iPhone.** Screens: switch, aria-pressed, checkbox and aria-checked. Recorded: "Notifications, dimmed, Switch button, on". "Dimmed" is what VoiceOver says for a control that is switched off. Flutter only marks one as usable when `enabled: true` is set as well. The fix is to add that to the pages and the app.
- [ ] **A Flutter checkbox on the iPhone is read as a switch.** Screens: checkbox and aria-checked. Recorded: "Switch button, on". The pages say VoiceOver reads "1" or "0" and that a `value:` of "checked" fixes it. Neither is true any more: the value is ignored.
- [ ] **A Flutter radio button on the iPhone does not say whether it is chosen.** Screen: radio. Recorded: "Standard, Button" and "Express, Button". The page says the iPhone gets "buttons with selection".

React Native says less on the iPhone than its pages expect. React Native's own code confirms each of these:

- [ ] **Only "checkbox" and "radio button" are spoken as role names.** The pages for combobox, menu, spinbutton and progressbar say the iPhone speaks those role names too. Recorded: "Country: United Kingdom" with no "combo box", and "Upload, 70%" with no "progress bar".
- [ ] **"Collapsed" is never spoken, only "expanded".** Screen: aria-expanded. Recorded: "Show details, Button" before the press and "Show details, expanded, Button" after. The page says both words are spoken.

The test apps themselves need a fix. These are faults in the examples, not in the frameworks:

- [ ] **The React Native and Flutter apps draw the tick and the radio dot as part of the label.** The screen readers are given "☑ Agree to terms". Screens: aria-checked, checkbox and radio. The symbols should be hidden from the screen reader.
- [ ] **The Compose app has drawn symbols in its labels too.** On aria-pressed the button reads "On. capital B. Bold. Switch". On spinbutton the minus button reads "Dash. Button", the plus button "+. Button", and the number itself reads "2. Slider" with no name.
- [ ] **Text fields say their name twice.** Recorded: "Town, Town, Text field" in the UIKit and React Native apps on the iPhone, and "Name (required) Name (required)" in the Flutter app on both phones. The name is set as the label and as the grey placeholder text, and both are read. Screens: textbox and aria-required.
- [ ] **In the Flutter app, pressing "Validate" sends the screen reader back to the Back button,** on both phones. Screen: aria-invalid.

Worth a listen. The recording disagrees with the page, and nothing else settles it:

- [ ] **SwiftUI app, aria-labelledby.** The field under "Pair the label with the field" was recorded as "Text field" with no name. The page says VoiceOver names it "Postcode".
- [ ] **RN app on the iPhone, aria-selected.** The recorder reached "Inbox" and could not find "Sent". Check that you can swipe to "Sent".
- [ ] **RN app on the iPhone, tablist.** Recorded: "selected, Summary" and "Items", with no "tab" and no "1 of 2". The SwiftUI and UIKit apps say both.
- [ ] **Flutter app on the iPhone, aria-haspopup.** Recorded: "Options, Opens a menu", with no "button".
- [ ] **Compose app, tooltip.** There is an extra stop before the button. TalkBack calls it "Unlabelled" and offers "Double-tap and hold to show tooltip". The button itself then reads "Info, prices include VAT. Info. Button".
- [ ] **RN app on the Pixel, list and table.** Recorded as plain text: "Apples", "Pears", "Plums". The pages say the Pixel gets the list and grid announcements.
- [ ] **RN app on the Pixel, presentation.** The box that should be skipped was read, as "▢".
- [ ] **RN app on the Pixel, aria-invalid.** The field was recorded as "craig@. Edit box", with no "Email".
- [ ] **RN app on the Pixel, aria-checked.** "Select all" was recorded as "mixed. Tick box", with no name.
- [ ] **RN app on the Pixel: switch, aria-pressed and radio.** Nothing was spoken at the moment of the press. The Compose app said "Off", the Views app "OFF" and the Flutter app "not ticked". The new state was right on coming back to it.
- [ ] **Views app, spinbutton.** Only "2. Edit box" was recorded: no name, and no plus or minus buttons. The page says TalkBack reads three things.
- [ ] **Flutter app on the Pixel, link.** Recorded: "Delivery policy", with no "link".
- [ ] **Flutter app on the Pixel, aria-expanded.** The state is spoken twice: "collapsed. collapsed, Show details. Button". The page's own advice causes it: it says to put the state in the value for the iPhone's sake, and the Pixel speaks the state by itself as well.

## 3. Listen on the iPhone

Turn on VoiceOver and the Caption Panel first. After each double tap, wait three seconds before you swipe.

The iPhone apps stop opening on **25 November**. Ask Claude to reinstall them if you come back to this after then.

Each item names the app, then the screen to open in it.

These buttons were rebuilt because they did not work last time:

- [ ] **UIKit app, aria-haspopup.** Find the "Options" button below the caption "Say it in the hint". Double tap it. It should open a menu. Write down what is said and how the menu items read.
- [ ] **UIKit app, alert.** Double tap "Break connection". Is "Connection lost" spoken?
- [ ] **UIKit app, tooltip.** Double tap "Info". The words "Prices include VAT" should appear below it. Are they spoken?
- [ ] **SwiftUI app, tooltip.** The same, with the "Info" button there.
- [ ] **UIKit app, dialog.** Optional. "Open alert dialog" now has Keep and Discard buttons. Only listen if you want the exact words on the page.

For these, double tap, write down what is said, then swipe away and back and write down how it reads now:

- [ ] **SwiftUI app, aria-expanded.** "Show details".
- [ ] **SwiftUI app, aria-checked.** "Agree to terms".
- [ ] **SwiftUI app, aria-pressed.** "Bold".
- [ ] **SwiftUI app, checkbox.** "Send me updates", the one below the caption "Use Toggle".
- [ ] **SwiftUI app, switch.** "Notifications".

And one that needs a finger:

- [ ] **UIKit app, aria-describedby.** Find "Open report" below the caption "Custom content for text that must be heard". Touch it to focus it. Write down what is said. Then swipe down once. Is "Opens in a new window" spoken?

## 4. Listen on the Pixel

Turn on TalkBack and its on-screen speech output first.

- [ ] **Compose app, radio.** Double tap "Express". Is "selected" spoken? Is "Standard" then read as "not selected"? The machine heard "Selected" at the press.
- [ ] **Views app, radio.** The same. The machine heard "selected" at the press.

## 5. Fill the gaps

These have a machine recording but nobody has listened to them. Swipe through each one and tell Claude what you hear, even when it matches the page.

- [ ] **SwiftUI app:** landmarks.
- [ ] **UIKit app:** aria-busy, aria-posinset, aria-required, aria-roledescription, aria-controls, list, table, landmarks, separator and presentation. These ten screens are new. They had no example at all before.
- [ ] **Views app:** aria-hidden, aria-current, aria-busy, aria-invalid, aria-required, table, landmarks, separator and presentation. Four of these are new: aria-current, aria-busy, landmarks and separator.
- [ ] **Compose app:** aria-controls, tooltip and landmarks.

## 6. Decisions only you can make

Nothing to listen to here. Tell Claude what you want.

- [ ] **The iPhone has room for three of its four test apps.** Apple allows three apps from a free developer account. Deleting your storybook app freed a slot, but splitting SwiftUI and UIKit into their own apps used it. So React Native and Flutter take turns. Two ways forward:
  - leave it. Claude swaps them when needed, and the recorder does it by itself. It takes seconds.
  - use a paid Apple developer account. That removes the limit, and ends the weekly reinstalling too.
- [ ] **Record the web examples by machine again.** The phones are done: all 44 screens in all eight phone apps were recorded on 18 November. The web examples are the part left. Recording them takes over this Mac's Safari and VoiceOver for about 45 minutes, so you cannot use the Mac while it runs. Say when.
- [ ] **One rating or two for React Native and Flutter?** Each has a single rating per screen, set at whichever phone does worse. Now that both phones can be tested, would you rather see a rating for each phone?
- [ ] **The public copy of the web examples** is now out of date. Should it be republished?

## 7. The full walk-through

The last and biggest job. Do it after everything above.

- [ ] **All 44 screens in the SwiftUI app and the UIKit app**, on the iPhone.
- [ ] **All 44 screens in the Compose app and the Views app**, on the Pixel.
- [ ] **All 44 screens in the React Native app**, on the iPhone and on the Pixel.
- [ ] **All 44 screens in the Flutter app**, on the iPhone and on the Pixel.
- [ ] **All 44 on the Mac**, in the web examples with VoiceOver.

Only report what is wrong. If a screen sounds like its page says, move on.

The phone recordings are done, and section 2 lists where they disagree with the pages. Listen hardest there.

## How to tell Claude what you heard

One line for each thing you tried. Give the app, the screen's name, the button's name, the exact words from the captions, and whether the page is right.

```
UIKit aria-haspopup "Options" (Say it in the hint): after double tap: "Alert, Rename, button". Verdict: stands
UIKit alert "Break connection": after double tap: nothing. Verdict: component broken
SwiftUI aria-expanded "Show details": after double tap: "Expanded". Swiped back: "Show details, Expanded, button". Verdict: stands
Flutter iPhone aria-live "Add item": after double tap: "1 items in basket". Verdict: stands
```

For React Native and Flutter, say which phone, because the same app can behave differently on each.

Short is fine. `Compose radio "Express": stands` is enough when it matches. Send a few at a time. The longer guide is [maintaining/reviewing.md](maintaining/reviewing.md).
