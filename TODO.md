# To do

The plain-English list of what is left, in the order to do it. Tick things off as you go.

This page is written by hand and Claude keeps it up to date as you report results. The full tracker, with every row and every framework, is [maintaining/STATUS.md](maintaining/STATUS.md).

Written 18 November 2026.

## 1. Check the new setup

Do this once. It is about whether the reorganised repo and apps make sense to you.

- [x] **Open the app on the iPhone.** You should see a list of 44 names, such as aria-label and aria-live. Tap one. It opens on its own screen, with a SwiftUI heading and a UIKit heading.
- [x] **Open the app on the Pixel.** Same list. Each screen has a Jetpack Compose heading and an Android Views heading.
- [x] **Try to find everything about aria-haspopup without asking Claude.** Its page, its evidence, its screen in the app, where you would change its wording, and whether it has been reviewed. Start from the [README](README.md). If you get stuck, that is a fault in the layout, so say where.
- [x] **Commit, if you are happy.** Everything is on a branch called `restructure` and nothing is committed. If something feels wrong, say what before committing.

## 2. Listen on the iPhone

Turn on VoiceOver and the Caption Panel first. After each double tap, wait three seconds before you swipe.

The iPhone app stops opening on **25 November**. Ask Claude to reinstall it if you come back to this after then.

Each item names the screen to open, then the heading to look under.

These buttons were rebuilt because they did not work last time:

- [ ] **aria-haspopup, under UIKit.** Find the "Options" button below the caption "Say it in the hint". Double tap it. It should open a menu. Write down what is said and how the menu items read.
- [ ] **alert, under UIKit.** Double tap "Break connection". Is "Connection lost" spoken?
- [ ] **tooltip, under UIKit.** Double tap "Info". The words "Prices include VAT" should appear below it. Are they spoken?
- [ ] **tooltip, under SwiftUI.** The same, with the SwiftUI "Info" button.
- [ ] **dialog, under UIKit.** Optional. "Open alert dialog" now has Keep and Discard buttons. Only listen if you want the exact words on the page.

For these, double tap, write down what is said, then swipe away and back and write down how it reads now:

- [ ] **aria-expanded, under SwiftUI.** "Show details".
- [ ] **aria-checked, under SwiftUI.** "Agree to terms".
- [ ] **aria-pressed, under SwiftUI.** "Bold".
- [ ] **checkbox, under SwiftUI.** "Send me updates", the one below the caption "Use Toggle".
- [ ] **switch, under SwiftUI.** "Notifications".

And one that needs a finger:

- [ ] **aria-describedby, under UIKit.** Find "Open report" below the caption "Custom content for text that must be heard". Touch it to focus it. Write down what is said. Then swipe down once. Is "Opens in a new window" spoken?

## 3. Listen on the Pixel

Turn on TalkBack and its on-screen speech output first.

- [ ] **radio, under Jetpack Compose.** Double tap "Express". Is "selected" spoken? Is "Standard" then read as "not selected"?
- [ ] **radio, under Android Views.** The same.

## 4. Fill the gaps

These have a machine recording but nobody has listened to them. Swipe through each one and tell Claude what you hear, even when it matches the page.

- [ ] **iPhone, under SwiftUI:** landmarks.
- [ ] **Pixel, under Android Views:** aria-hidden, aria-invalid, aria-required, table and presentation.
- [ ] **Pixel, under Jetpack Compose:** aria-controls, tooltip and landmarks.

## 5. Decisions only you can make

Nothing to listen to here. Tell Claude what you want.

- [ ] **Fourteen empty spots in the apps.** On these screens the app shows a heading with "No component yet" under it, because that framework's example was never built. Should Claude build them, or is the other framework's result enough?
  - iPhone, under UIKit: aria-busy, aria-posinset, aria-required, aria-roledescription, aria-controls, list, table, landmarks, separator and presentation.
  - Pixel, under Android Views: aria-current, aria-busy, landmarks and separator.
- [ ] **Record all 44 again by machine.** Only aria-live has been recorded on the new apps. The other 43 still show October's recordings, with the old "(UIKit)" and "(Views)" labels. Claude can redo them all. It needs both phones plugged in and unlocked with their screen readers on, and it takes over this Mac's Safari for a while. Say when.
- [ ] **React Native and Flutter.** There are no test apps for them, so their 88 ratings come from reading documentation. Do you want apps built?
- [ ] **The public copy of the web examples** is now out of date. Should it be republished?

## 6. The full walk-through

The last and biggest job. Do it after everything above.

- [ ] **All 44 screens on the iPhone**, both headings on every screen.
- [ ] **All 44 screens on the Pixel**, both headings on every screen.
- [ ] **All 44 on the Mac**, in the web examples with VoiceOver.

Only report what is wrong. If a screen sounds like its page says, move on.

## How to tell Claude what you heard

One line for each thing you tried. Give the screen's name, the heading it was under, the button's name, the exact words from the captions, and whether the page is right.

```
aria-haspopup UIKit "Options" (Say it in the hint): after double tap: "Alert, Rename, button". Verdict: stands
alert UIKit "Break connection": after double tap: nothing. Verdict: component broken
aria-expanded SwiftUI "Show details": after double tap: "Expanded". Swiped back: "Show details, Expanded, button". Verdict: stands
```

Short is fine. `radio Compose "Express": stands` is enough when it matches. Send a few at a time. The longer guide is [maintaining/reviewing.md](maintaining/reviewing.md).
