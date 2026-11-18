# To do

The plain-English list of what is left, in the order to do it. Tick things off as you go.

This page is written by hand and Claude keeps it up to date as you report results. The full tracker, with every row and every framework, is [maintaining/STATUS.md](maintaining/STATUS.md).

Last updated 18 November 2026.

## 1. Check the six apps

There is now one test app for each framework, so nothing in one framework's app is built with another.

| Phone | Apps |
| --- | --- |
| iPhone | A11y probe SwiftUI, A11y probe UIKit, A11y probe RN, A11y probe Flutter |
| Pixel | A11y probe Compose, A11y probe Views, A11y probe RN, A11y probe Flutter |

- [ ] **Turn VoiceOver and its Caption Panel back on, on the iPhone.** VoiceOver was off when Claude tried to record the new SwiftUI and UIKit apps, so those two recordings are still to do. Tell Claude when it is on.
- [ ] **Open each app on the Pixel.** All four are installed. Each has the same list of 44 names, and each screen has a Back button at the top.
- [ ] **Open the apps on the iPhone.** SwiftUI, UIKit and React Native are installed. Flutter is not there right now. See the first decision in section 5.
- [ ] **Commit, if you are happy.** The new apps and everything that goes with them are uncommitted on the `restructure` branch.

## 2. Listen on the iPhone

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

## 3. Listen on the Pixel

Turn on TalkBack and its on-screen speech output first.

- [ ] **Compose app, radio.** Double tap "Express". Is "selected" spoken? Is "Standard" then read as "not selected"?
- [ ] **Views app, radio.** The same.

## 4. Fill the gaps

These have a machine recording but nobody has listened to them. Swipe through each one and tell Claude what you hear, even when it matches the page.

- [ ] **SwiftUI app:** landmarks.
- [ ] **UIKit app:** aria-busy, aria-posinset, aria-required, aria-roledescription, aria-controls, list, table, landmarks, separator and presentation. These ten screens are new. They had no example at all before.
- [ ] **Views app:** aria-hidden, aria-current, aria-busy, aria-invalid, aria-required, table, landmarks, separator and presentation. Four of these are new: aria-current, aria-busy, landmarks and separator.
- [ ] **Compose app:** aria-controls, tooltip and landmarks.

## 5. Decisions only you can make

Nothing to listen to here. Tell Claude what you want.

- [ ] **The iPhone has room for three of its four test apps.** Apple allows three apps from a free developer account. Deleting your storybook app freed a slot, but splitting SwiftUI and UIKit into their own apps used it. So React Native and Flutter take turns. Two ways forward:
  - leave it. Claude swaps them when needed, and the recorder does it by itself. It takes seconds.
  - use a paid Apple developer account. That removes the limit, and ends the weekly reinstalling too.
- [ ] **Record all 44 by machine, in every app.** Only aria-live has been recorded in the new apps. Claude can do the lot. It needs both phones plugged in and unlocked with their screen readers on, it takes over this Mac's Safari for a while, and it will take a few hours. Say when.
- [ ] **One rating or two for React Native and Flutter?** Each has a single rating per screen, set at whichever phone does worse. Now that both phones can be tested, would you rather see a rating for each phone?
- [ ] **The public copy of the web examples** is now out of date. Should it be republished?

## 6. The full walk-through

The last and biggest job. Do it after everything above.

- [ ] **All 44 screens in the SwiftUI app and the UIKit app**, on the iPhone.
- [ ] **All 44 screens in the Compose app and the Views app**, on the Pixel.
- [ ] **All 44 screens in the React Native app**, on the iPhone and on the Pixel.
- [ ] **All 44 screens in the Flutter app**, on the iPhone and on the Pixel.
- [ ] **All 44 on the Mac**, in the web examples with VoiceOver.

Only report what is wrong. If a screen sounds like its page says, move on.

It is best done after the machine recording in section 5, because the recordings will show where to listen hardest.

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
