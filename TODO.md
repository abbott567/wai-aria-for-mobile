# To do

The plain-English list of what is left, in the order to do it. Tick things off as you go.

This page is written by hand and Claude keeps it up to date as you report results. The full tracker, with every row and every framework, is [maintaining/STATUS.md](maintaining/STATUS.md).

Written 18 November 2026.

## 1. Check the new setup

Do this once. It is about whether the reorganised repo and apps make sense to you.

- [ ] **Open the app on the iPhone.** You should see a list of 44 numbered rows. Tap one. It opens on its own screen, with a SwiftUI heading and a UIKit heading.
- [ ] **Open the app on the Pixel.** Same list. Each screen has a Jetpack Compose heading and an Android Views heading.
- [ ] **Try to find everything about row 16 without asking Claude.** Its page, its evidence, its screen in the app, and whether it has been reviewed. Start from the [README](README.md). If you get stuck, that is a fault in the layout, so say where.
- [ ] **Commit, if you are happy.** Everything is on a branch called `restructure` and nothing is committed. If something feels wrong, say what before committing.

## 2. Listen on the iPhone

Turn on VoiceOver and the Caption Panel first. After each double tap, wait three seconds before you swipe.

The iPhone app stops opening on **25 November**. Ask Claude to reinstall it if you come back to this after then.

These buttons were rebuilt because they did not work last time:

- [ ] **Row 16, under UIKit.** Find the "Options" button below the caption "Say it in the hint". Double tap it. It should open a menu. Write down what is said and how the menu items read.
- [ ] **Row 39, under UIKit.** Double tap "Break connection". Is "Connection lost" spoken?
- [ ] **Row 40, under UIKit.** Double tap "Info". The words "Prices include VAT" should appear below it. Are they spoken?
- [ ] **Row 40, under SwiftUI.** The same, with the SwiftUI "Info" button.
- [ ] **Row 38, under UIKit.** Optional. "Open alert dialog" now has Keep and Discard buttons. Only listen if you want the exact words on the page.

For these, double tap, write down what is said, then swipe away and back and write down how it reads now:

- [ ] **Row 5, under SwiftUI.** "Show details".
- [ ] **Row 6, under SwiftUI.** "Agree to terms".
- [ ] **Row 8, under SwiftUI.** "Bold".
- [ ] **Row 24, under SwiftUI.** "Send me updates", the one below the caption "Use Toggle".
- [ ] **Row 26, under SwiftUI.** "Notifications".

And one that needs a finger:

- [ ] **Row 3, under UIKit.** Find "Open report" below the caption "Custom content for text that must be heard". Touch it to focus it. Write down what is said. Then swipe down once. Is "Opens in a new window" spoken?

## 3. Listen on the Pixel

Turn on TalkBack and its on-screen speech output first.

- [ ] **Row 25, under Jetpack Compose.** Double tap "Express". Is "selected" spoken? Is "Standard" then read as "not selected"?
- [ ] **Row 25, under Android Views.** The same.

## 4. Fill the gaps

These have a machine recording but nobody has listened to them. Swipe through each one and tell Claude what you hear, even when it matches the page.

- [ ] **iPhone, under SwiftUI:** row 42.
- [ ] **Pixel, under Android Views:** rows 4, 12, 19, 35 and 44.
- [ ] **Pixel, under Jetpack Compose:** rows 21, 40 and 42.

## 5. Decisions only you can make

Nothing to listen to here. Tell Claude what you want.

- [ ] **Fourteen empty spots in the apps.** On these rows the app shows a heading with "No component yet" under it, because that framework's example was never built. Should Claude build them, or is the other framework's result enough?
  - iPhone, under UIKit: rows 11, 18, 19, 20, 21, 34, 35, 42, 43 and 44.
  - Pixel, under Android Views: rows 10, 11, 42 and 43.
- [ ] **Record all 44 rows again by machine.** Only row 13 has been recorded on the new apps. The other 43 still show October's recordings, with the old "(UIKit)" and "(Views)" labels. Claude can redo them all. It needs both phones plugged in and unlocked with their screen readers on, and it takes over this Mac's Safari for a while. Say when.
- [ ] **React Native and Flutter.** There are no test apps for them, so their 88 ratings come from reading documentation. Do you want apps built?
- [ ] **The public copy of the web examples** is now out of date. Should it be republished?

## 6. The full walk-through

The last and biggest job. Do it after everything above.

- [ ] **Rows 1 to 44 on the iPhone**, both headings on every screen.
- [ ] **Rows 1 to 44 on the Pixel**, both headings on every screen.
- [ ] **Rows 1 to 44 on the Mac**, in the web examples with VoiceOver.

Only report what is wrong. If a row sounds like its page says, move on.

## How to tell Claude what you heard

One line for each thing you tried. Give the row, the heading it was under, the button's name, the exact words from the captions, and whether the page is right.

```
16 UIKit "Options" (Say it in the hint): after double tap: "Alert, Rename, button". Verdict: stands
39 UIKit "Break connection": after double tap: nothing. Verdict: component broken
5 SwiftUI "Show details": after double tap: "Expanded". Swiped back: "Show details, Expanded, button". Verdict: stands
```

Short is fine. `25 Compose "Express": stands` is enough when it matches. Send a few at a time. The longer guide is [maintaining/reviewing.md](maintaining/reviewing.md).
