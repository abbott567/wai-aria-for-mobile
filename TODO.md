# To do

The plain-English list of what is left, in the order to do it. Tick things off as you go.

This page is written by hand and Claude keeps it up to date as you report results. The full tracker, with every row and every framework, is [maintaining/STATUS.md](maintaining/STATUS.md).

Last updated 18 November 2026.

## 1. Check the two new apps

React Native and Flutter now have test apps of their own, built on 18 November 2026. Until then their ratings came only from reading documentation.

- [ ] **Open "A11y probe RN" on the Pixel**, and "A11y probe Flutter" beside it. Each has the same list of 44 names. There are no SwiftUI or Compose headings inside, because the whole app is the one framework.
- [ ] **Open "A11y probe RN" on the iPhone.** The Flutter one is not on the iPhone right now. See the first decision in section 5 for why.
- [ ] **Commit, if you are happy.** The two new apps and everything that goes with them are uncommitted on the `restructure` branch.

## 2. Listen on the iPhone

Turn on VoiceOver and the Caption Panel first. After each double tap, wait three seconds before you swipe.

The iPhone apps stop opening on **25 November**. Ask Claude to reinstall them if you come back to this after then.

Everything in this section is in the app called "A11y probe", the one with SwiftUI and UIKit headings.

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

Turn on TalkBack and its on-screen speech output first. These are in the app called "A11y probe".

- [ ] **radio, under Jetpack Compose.** Double tap "Express". Is "selected" spoken? Is "Standard" then read as "not selected"?
- [ ] **radio, under Android Views.** The same.

## 4. Fill the gaps

These have a machine recording but nobody has listened to them. Swipe through each one and tell Claude what you hear, even when it matches the page.

- [ ] **iPhone, under SwiftUI:** landmarks.
- [ ] **Pixel, under Android Views:** aria-hidden, aria-invalid, aria-required, table and presentation.
- [ ] **Pixel, under Jetpack Compose:** aria-controls, tooltip and landmarks.

## 5. Decisions only you can make

Nothing to listen to here. Tell Claude what you want.

- [ ] **The iPhone only has room for two of the three test apps.** Apple allows three apps from a free developer account, and your Tesco storybook app has one of the slots. Claude has not touched it. Three ways forward:
  - leave it, and ask Claude to swap between the React Native and Flutter apps when you need the other one. It takes seconds.
  - remove the storybook app from the iPhone, so all three fit.
  - use a paid Apple developer account. That also ends the weekly reinstalling.
- [ ] **Fourteen empty spots in the apps.** On these screens the app shows a heading with "No component yet" under it, because that framework's example was never built. Should Claude build them, or is the other framework's result enough?
  - iPhone, under UIKit: aria-busy, aria-posinset, aria-required, aria-roledescription, aria-controls, list, table, landmarks, separator and presentation.
  - Pixel, under Android Views: aria-current, aria-busy, landmarks and separator.
- [ ] **Record all 44 by machine, in every app.** Only aria-live has been recorded so far. In the two original apps the other 43 still show October's recordings, with the old "(UIKit)" and "(Views)" labels. In the React Native and Flutter apps the other 43 have no recording at all. Claude can do the lot. It needs both phones plugged in and unlocked with their screen readers on, it takes over this Mac's Safari for a while, and it will take a few hours. Say when.
- [ ] **One rating or two for React Native and Flutter?** Each has a single rating per screen, set at whichever phone does worse. Now that both phones can be tested, would you rather see a rating for each phone?
- [ ] **The public copy of the web examples** is now out of date. Should it be republished?

## 6. The full walk-through

The last and biggest job. Do it after everything above.

- [ ] **All 44 screens in "A11y probe" on the iPhone**, both headings on every screen.
- [ ] **All 44 screens in "A11y probe" on the Pixel**, both headings on every screen.
- [ ] **All 44 screens in "A11y probe RN"**, on the iPhone and on the Pixel.
- [ ] **All 44 screens in "A11y probe Flutter"**, on the iPhone and on the Pixel.
- [ ] **All 44 on the Mac**, in the web examples with VoiceOver.

It is best done after the machine recording in section 5, because the recordings will show where to listen hardest.

Only report what is wrong. If a screen sounds like its page says, move on.

## How to tell Claude what you heard

One line for each thing you tried. Give the screen's name, the heading it was under, the button's name, the exact words from the captions, and whether the page is right.

```
aria-haspopup UIKit "Options" (Say it in the hint): after double tap: "Alert, Rename, button". Verdict: stands
alert UIKit "Break connection": after double tap: nothing. Verdict: component broken
aria-expanded SwiftUI "Show details": after double tap: "Expanded". Swiped back: "Show details, Expanded, button". Verdict: stands
aria-live Flutter iPhone "Add item": after double tap: "1 items in basket". Verdict: stands
```

For React Native and Flutter, say which phone, because the same app can behave differently on each.

Short is fine. `radio Compose "Express": stands` is enough when it matches. Send a few at a time. The longer guide is [maintaining/reviewing.md](maintaining/reviewing.md).
