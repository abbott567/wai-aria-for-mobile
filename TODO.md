# To do

The plain-English list of what is left. Tick things off as you go.

It is organised by role and attribute, not by app. The common ones come first, so the things nearly every screen uses get checked in every framework before the rarer ones are looked at anywhere.

This page is written by hand and Claude keeps it up to date as you report results. The full tracker, with every entry and every framework, is [maintaining/STATUS.md](maintaining/STATUS.md).

Last updated 19 November 2026.

## Before you start

There is one test app for each framework. Every name starts with "ARIA", so the apps sit next to each other in an alphabetical list, and each has its own lettered icon.

| Phone | Apps |
| --- | --- |
| iPhone | ARIA SwiftUI (S), ARIA UIKit (U), ARIA RN (RN), ARIA Flutter (F) |
| Pixel | ARIA Compose (C), ARIA Views (V), ARIA RN (RN), ARIA Flutter (F) |

- [x] **Find the four apps on the Pixel.** Swipe up from the home screen to open the full list of apps. They are together under A. Press and hold one to drag it to the home screen. "ARIA Compose" shows as "ARIA Comp…" there; tell Claude if you want a shorter name for it.
- [x] **Open the apps on the iPhone.** SwiftUI, UIKit and Flutter are installed. RN is not there right now, because the iPhone holds three of the four. Ask Claude to swap RN in when you want it; it takes seconds.
- [x] **Try the Guidance button.** Every screen in every app has one at the top, opposite Back. It opens that screen's documentation: what the machine recorded there, then what the page tells a developer to build. Claude has opened one in every app on both phones. On the Pixel it pressed the button itself. On the iPhone it could only open them by a launch option, so the button has not been pressed there yet.
- [x] **Commit, if you are happy.** Everything from 19 November is uncommitted on the `restructure` branch. One thing looks odd in the list of changes and is deliberate: 482 files under `maintaining/probes/android/views/build/` show as deleted. They are build output that was committed by mistake; they are still on disk and are now ignored.

The iPhone apps stop opening on **25 November**. Ask Claude to reinstall them if you come back to this after then.

## How to check one

Each name below is one screen, and the same screen is in every app. For each name there are three ticks:

- **Mac:** the web example, with VoiceOver. Open `maintaining/probes/web/index.html` in Safari.
- **iPhone:** ARIA SwiftUI, ARIA UIKit, ARIA Flutter and ARIA RN, with VoiceOver and the Caption Panel on.
- **Pixel:** ARIA Compose, ARIA Views, ARIA RN and ARIA Flutter, with TalkBack and its on-screen speech output on.

In each app, open the screen and swipe through everything on it. Double tap each control and wait three seconds before you swipe on. Then press Guidance and compare: "Recorded in this app" is what the machine heard on that screen, and "What to ask for" is what the page claims.

Only report what is wrong. If a screen sounds like its page says, tick it and move on.

A line under a phone is something already known about that app: a thing the machine could not settle, or a place nobody has listened yet. Start with those.

One tip for the iPhone: do a whole section in SwiftUI, UIKit and Flutter, then ask Claude to swap RN in and do the section again there. That saves swapping for every screen.

## 1. First: the common ones

Eighteen that nearly every screen in an app uses: the basic roles, names, form controls and the states that change. Finish these in every app before starting on section 2.

### button

- [ ] **Mac**
- [ ] **iPhone**
- [ ] **Pixel**

### link

- [ ] **Mac**
- [ ] **iPhone**
- [ ] **Pixel**
  - **Flutter.** Recorded as "Delivery policy", with no "link".

### heading

- [ ] **Mac**
- [ ] **iPhone**
- [ ] **Pixel**

### img

- [ ] **Mac**
- [ ] **iPhone**
- [ ] **Pixel**

### aria-label

- [ ] **Mac**
- [ ] **iPhone**
- [ ] **Pixel**

### aria-labelledby

- [ ] **Mac**
- [ ] **iPhone**
  - **SwiftUI.** The field under "Pair the label with the field" was recorded as "Text field" with no name. The page says VoiceOver names it "Postcode".
- [ ] **Pixel**

### aria-hidden

- [ ] **Mac**
- [ ] **iPhone**
- [ ] **Pixel**
  - **Views.** Nobody has listened to this one yet. Say what you hear, even if it matches.

### textbox

- [ ] **Mac**
- [ ] **iPhone**
- [ ] **Pixel**

### checkbox

- [ ] **Mac**
- [ ] **iPhone**
  - **SwiftUI.** Double tap "Send me updates", the one below the caption "Use Toggle". Write down what is said, then swipe away and back and write down how it reads now.
  - **Flutter.** Double tap "Send me updates". Write down what is said. Before the press it reads "Send me updates, Switch button, on".
- [ ] **Pixel**
  - **RN.** Double tap "Send me updates". Is anything spoken at that moment? The machine heard nothing, and "not ticked" on coming back.
- [ ] **Decide the rating.** Flutter is rated Workaround. On the iPhone a Flutter checkbox now reads as a working switch, which is closer to Similar. Claude has not changed it.

### aria-checked

- [ ] **Mac**
- [ ] **iPhone**
  - **SwiftUI.** Double tap "Agree to terms". Write down what is said, then swipe away and back and write down how it reads now.
- [ ] **Pixel**
  - **RN.** Nothing was spoken at the moment of the press, though the new state was right on coming back. The other three Pixel apps say the new state at once.
- [ ] **Decide the rating.** Flutter is rated Workaround. On the iPhone it reads as a working switch, but a mixed checkbox reads as "off", so the mixed state is lost. Claude has not changed it.

### radio

- [ ] **Mac**
- [ ] **iPhone**
  - **Flutter.** Double tap "Express". Is "selected" spoken at that moment? The machine heard it only on coming back: "selected, Express, Button".
- [ ] **Pixel**
  - **Compose.** Double tap "Express". Is "selected" spoken? Is "Standard" then read as "not selected"? The machine heard "Selected" at the press.
  - **Views.** The same. The machine heard "selected" at the press.
  - **RN.** Nothing was spoken at the moment of the press, though the new state was right on coming back. The other three Pixel apps say the new state at once.
- [ ] **Decide the rating.** Flutter is rated Similar. On the iPhone it reads "selected, Standard, Button": the choice is spoken, "radio" is not. Claude has not changed it.

### switch

- [ ] **Mac**
- [ ] **iPhone**
  - **SwiftUI.** Double tap "Notifications". Write down what is said, then swipe away and back and write down how it reads now.
- [ ] **Pixel**
  - **RN.** Nothing was spoken at the moment of the press, though the new state was right on coming back. The other three Pixel apps say the new state at once.

### aria-required

- [ ] **Mac**
- [ ] **iPhone**
  - **UIKit.** Nobody has listened to this one yet. Say what you hear, even if it matches.
- [ ] **Pixel**
  - **Views.** Nobody has listened to this one yet. Say what you hear, even if it matches.

### aria-invalid

- [ ] **Mac**
- [ ] **iPhone**
- [ ] **Pixel**
  - **Views.** Nobody has listened to this one yet. Say what you hear, even if it matches.
  - **RN.** The field was recorded as "craig@. Edit box", with no "Email".

### aria-disabled

- [ ] **Mac**
- [ ] **iPhone**
- [ ] **Pixel**

### aria-expanded

- [ ] **Mac**
- [ ] **iPhone**
  - **SwiftUI.** Double tap "Show details". Write down what is said, then swipe away and back and write down how it reads now.
- [ ] **Pixel**
  - **Flutter.** The state is spoken twice: "collapsed. collapsed, Show details. Button". The page's own advice causes it: it says to put the state in the value for the iPhone's sake, and the Pixel speaks the state by itself as well.

### aria-selected

- [ ] **Mac**
- [ ] **iPhone**
  - **RN.** The recorder reached "Inbox" and could not find "Sent". Check that you can swipe to "Sent".
- [ ] **Pixel**

### aria-live

- [ ] **Mac**
- [ ] **iPhone**
  - **SwiftUI and UIKit.** Done on 18 November. Flutter and RN are left.
- [ ] **Pixel**

## 2. Next

Thirteen that most apps use somewhere: pop-ups, tabs, menus, sliders and the like.

### aria-describedby

- [ ] **Mac**
- [ ] **iPhone**
  - **UIKit.** This one needs a finger. Find "Open report" below the caption "Custom content for text that must be heard". Touch it to focus it. Write down what is said. Then swipe down once. Is "Opens in a new window" spoken?
- [ ] **Pixel**

### aria-pressed

- [ ] **Mac**
- [ ] **iPhone**
  - **SwiftUI.** Double tap "Bold". Write down what is said, then swipe away and back and write down how it reads now.
- [ ] **Pixel**
  - **RN.** Nothing was spoken at the moment of the press, though the new state was right on coming back. The other three Pixel apps say the new state at once.

### aria-current

- [ ] **Mac**
- [ ] **iPhone**
- [ ] **Pixel**
  - **Views.** Nobody has listened to this one yet. Say what you hear, even if it matches.

### aria-haspopup

- [ ] **Mac**
- [ ] **iPhone**
  - **UIKit.** Find the "Options" button below the caption "Say it in the hint". Double tap it. It should open a menu. Write down what is said and how the menu items read.
  - **Flutter.** Recorded as "Options, Opens a menu", with no "button".
- [ ] **Pixel**

### aria-modal

- [ ] **Mac**
- [ ] **iPhone**
- [ ] **Pixel**

### dialog

- [ ] **Mac**
- [ ] **iPhone**
  - **UIKit.** Optional. "Open alert dialog" now has Keep and Discard buttons. Only listen if you want the exact words on the page.
- [ ] **Pixel**

### alert

- [ ] **Mac**
- [ ] **iPhone**
  - **UIKit.** Double tap "Break connection". Is "Connection lost" spoken?
- [ ] **Pixel**

### tablist

- [ ] **Mac**
- [ ] **iPhone**
- [ ] **Pixel**
- [ ] **Decide the rating.** React Native is rated Similar. On the iPhone it was recorded as "selected, Summary" and "Items", with no "tab": React Native gives the tab role nothing there. On the Pixel it says "Tab". A rating goes by the worse phone, so should this be Workaround? Claude has not changed it.

### menu

- [ ] **Mac**
- [ ] **iPhone**
- [ ] **Pixel**
- [ ] **Decide the rating.** React Native is rated Similar. On the iPhone the menu roles say nothing at all. Should this be Workaround? Claude has not changed it.

### combobox

- [ ] **Mac**
- [ ] **iPhone**
- [ ] **Pixel**
- [ ] **Decide the rating.** React Native is rated Similar. On the iPhone it reads "Country: United Kingdom", without even "button". On the Pixel it says "Combo box". Should this be Workaround? Claude has not changed it.

### slider

- [ ] **Mac**
- [ ] **iPhone**
- [ ] **Pixel**

### progressbar

- [ ] **Mac**
- [ ] **iPhone**
- [ ] **Pixel**
- [ ] **Decide the rating.** React Native is rated Similar. On the iPhone it reads "Upload, 70%", with no "progress bar". Claude has not changed it.

### list

- [ ] **Mac**
- [ ] **iPhone**
  - **UIKit.** Nobody has listened to this one yet. Say what you hear, even if it matches.
- [ ] **Pixel**
  - **RN.** Recorded as plain text: "Apples", "Pears", "Plums". The page says the Pixel gets the list announcements.

## 3. Later: the rarer ones

Thirteen that turn up less often, or that have little or nothing to hear on a phone.

### aria-busy

- [ ] **Mac**
- [ ] **iPhone**
  - **UIKit.** Nobody has listened to this one yet. Say what you hear, even if it matches.
- [ ] **Pixel**
  - **Views.** Nobody has listened to this one yet. Say what you hear, even if it matches.

### aria-valuenow

- [ ] **Mac**
- [ ] **iPhone**
- [ ] **Pixel**

### aria-level

- [ ] **Mac**
- [ ] **iPhone**
- [ ] **Pixel**

### aria-posinset

- [ ] **Mac**
- [ ] **iPhone**
  - **UIKit.** Nobody has listened to this one yet. Say what you hear, even if it matches.
- [ ] **Pixel**

### aria-roledescription

- [ ] **Mac**
- [ ] **iPhone**
  - **UIKit.** Nobody has listened to this one yet. Say what you hear, even if it matches.
- [ ] **Pixel**

### aria-controls

- [ ] **Mac**
- [ ] **iPhone**
  - **UIKit.** Nobody has listened to this one yet. Say what you hear, even if it matches.
- [ ] **Pixel**
  - **Compose.** Nobody has listened to this one yet. Say what you hear, even if it matches.

### spinbutton

- [ ] **Mac**
- [ ] **iPhone**
- [ ] **Pixel**
  - **Views.** Only "2. Edit box" was recorded: no name, and no plus or minus buttons. The page says TalkBack reads three things.

### table

- [ ] **Mac**
- [ ] **iPhone**
  - **UIKit.** Nobody has listened to this one yet. Say what you hear, even if it matches.
- [ ] **Pixel**
  - **Views.** Nobody has listened to this one yet. Say what you hear, even if it matches.
  - **RN.** Recorded as plain text. The page says the Pixel gets the grid announcements.

### tooltip

- [ ] **Mac**
- [ ] **iPhone**
  - **UIKit.** Double tap "Info". The words "Prices include VAT" should appear below it. Are they spoken?
  - **SwiftUI.** The same, with the "Info" button there.
- [ ] **Pixel**
  - **Compose.** Nobody has listened to this one yet. There is an extra stop before the button: TalkBack calls it "Unlabelled" and offers "Double-tap and hold to show tooltip". The button itself then reads "Info, prices include VAT. Info. Button".

### group

- [ ] **Mac**
- [ ] **iPhone**
- [ ] **Pixel**

### landmarks

- [ ] **Mac**
- [ ] **iPhone**
  - **SwiftUI and UIKit.** Nobody has listened to this one yet. Say what you hear, even if it matches.
- [ ] **Pixel**
  - **Compose and Views.** Nobody has listened to this one yet. Say what you hear, even if it matches.

### separator

- [ ] **Mac**
- [ ] **iPhone**
  - **UIKit.** Nobody has listened to this one yet. Say what you hear, even if it matches.
- [ ] **Pixel**
  - **Views.** Nobody has listened to this one yet. Say what you hear, even if it matches.

### presentation

- [ ] **Mac**
- [ ] **iPhone**
  - **UIKit.** Nobody has listened to this one yet. Say what you hear, even if it matches.
- [ ] **Pixel**
  - **Views.** Nobody has listened to this one yet. Say what you hear, even if it matches.
  - **RN.** The box that should be skipped was read, as "▢".

## 4. Decisions only you can make

Nothing to listen to here. Tell Claude what you want.

- [ ] **Is the order right?** Which roles and attributes count as common is Claude's judgement. Say if any should move up or down a section.
- [ ] **The ratings marked "Decide the rating" above:** checkbox, aria-checked, radio, tablist, menu, combobox and progressbar. The words on those pages are now right, but each rating was set when the page said something else.
- [ ] **The iPhone has room for three of its four test apps.** Apple allows three apps from a free developer account, so React Native and Flutter take turns. Two ways forward:
  - leave it. Claude swaps them when needed, and the recorder does it by itself. It takes seconds.
  - use a paid Apple developer account. That removes the limit, and ends the weekly reinstalling too.
- [ ] **Record the web examples by machine again.** All eight phone apps are recorded; the web examples are the part left. Recording them takes over this Mac's Safari and VoiceOver for about 45 minutes, so you cannot use the Mac while it runs. Say when.
- [ ] **One rating or two for React Native and Flutter?** Each has a single rating per screen, set at whichever phone does worse. Now that both phones can be tested, would you rather see a rating for each phone?
- [ ] **The public copy of the web examples** is now out of date. Should it be republished?

## How to tell Claude what you heard

One line for each thing you tried. Give the app, the screen's name, the button's name, the exact words from the captions, and whether the page is right.

```
UIKit aria-haspopup "Options" (Say it in the hint): after double tap: "Alert, Rename, button". Verdict: stands
UIKit alert "Break connection": after double tap: nothing. Verdict: component broken
SwiftUI aria-expanded "Show details": after double tap: "Expanded". Swiped back: "Show details, Expanded, button". Verdict: stands
Flutter iPhone aria-live "Add item": after double tap: "1 items in basket". Verdict: stands
```

For React Native and Flutter, say which phone, because the same app can behave differently on each.

Short is fine. `Compose radio "Express": stands` is enough when it matches, and `button: all fine on the iPhone` is enough for a whole screen. Send a few at a time. The longer guide is [maintaining/reviewing.md](maintaining/reviewing.md).

What was fixed on 19 November, and what the recordings showed, is in [maintaining/history.md](maintaining/history.md).
