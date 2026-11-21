# To do

The plain-English list of what is left. Tick things off as you go.

It is organised by role and attribute, not by app. The attributes come first, then the roles, and within each the common ones lead. Under each one, every app has its own tick.

This page is written by hand and Claude keeps it up to date as you report results. The full tracker, with every entry and every framework, is [src/STATUS.md](src/STATUS.md).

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
- [x] **Commit, if you are happy.** Everything from 19 November is uncommitted on the `restructure` branch. One thing looks odd in the list of changes and is deliberate: 482 files under `src/apps/android/views/build/` show as deleted. They are build output that was committed by mistake; they are still on disk and are now ignored.

The iPhone apps stop opening on **25 November**. Ask Claude to reinstall them if you come back to this after then.

## How this works

Each name below is one screen, and the same screen is in every app. We take them one at a time. You run that screen's tests in each app and tell Claude what was said. Claude writes your words into the records, corrects the page where it is wrong, and ticks the apps off. Then the next one.

Under each name there are nine ticks, one for every place that screen can be heard:

- **Mac:** the web example, with VoiceOver. Open `src/apps/web/index.html` in Safari. It has its own set of tests under each name, marked Web, worded for a keyboard: "move right" is Control-Option-Right Arrow, and "the heading" is the example's own heading on the page. A test that cannot be done on a Mac says "Not applicable" and why.
- **iPhone:** ARIA SwiftUI, ARIA UIKit, ARIA RN and ARIA Flutter, with VoiceOver and the Caption Panel on.
- **Pixel:** ARIA Compose, ARIA Views, ARIA RN and ARIA Flutter, with TalkBack and its on-screen speech output on.

That is 44 screens in nine places, so 396 ticks in all.

**Each name has two short sets of numbered tests,** Mobile for the eight phone apps and Web for the Mac. Do every test in every app, and write down what is said each time. A test has the same number in both sets, so everything can be compared like for like. Skip a test where the thing it names is not on that screen. After a double tap, keep your finger off the screen for three seconds: some things are said late.

**Leave the top bar out of what you report.** The screen's title, Back and Guidance are the same on every screen, so a readout starts at the first thing below them.

**"Not done by machine"** says what the recordings leave out on that screen. It is why the tests are what they are.

**Words after an app's name** are something already known about that screen in that app: a question the machine could not settle, a fault it recorded, or a place nobody has listened yet. The tests should settle most of them.

**The Guidance button** at the top of every screen shows what the machine recorded there. A recording is only what the components themselves announce. It leaves out the bar at the top, with the title, Back and Guidance. A caption above an example is shown as a line starting with `#`, to name the example, not as something that was said. Leave all of those out of your readouts.

**ARIA Flutter on the Pixel speaks the app's own words in an American accent**, on every screen, and TalkBack's own words in the phone's British voice. That is known and left as it is on purpose. No need to report it again.

**ARIA RN on the iPhone takes turns with ARIA Flutter**, because the iPhone holds three of the four. Leave the RN tick on the iPhone until you reach the end of a section, then ask Claude to swap RN in and do that section's RN ticks in one go.

## What the machine did, and what it cannot do

On 18 and 19 November the machine went through every screen in all eight phone apps. It put the screen reader on each thing on the screen in turn and wrote down the words. Where a control changes something, it pressed the control, wrote down what was said, moved away, came back, and wrote down how the control reads then. Those words are under "Recorded in this app" on each Guidance screen.

It cannot do these things on any screen, so they are always yours:

- **Swipe.** It places the screen reader on each thing directly. It does not know what order you reach things in by swiping, and it misses anything said only on the way into a group, such as the group's name.
- **Double tap.** It asks the app to press the control. On the iPhone that leaves out whatever VoiceOver itself says at the moment of a real double tap, such as "on" or "Expanded". On the Pixel, TalkBack's words at the press are recorded, but the press is still not a finger.
- **Read what a press opened.** After a press it goes back to the same control. It does not go through the menu, list, pop-up or message that appeared. At most it has the first thing the screen reader landed on.
- **Swipe up or down, type, or press and hold.** Nothing with a value was changed, and nothing was typed.
- **Use the rotor or TalkBack's menus.** Nothing was reached by jumping between headings, links, rows or actions.
- **Touch a spot on the screen.** It cannot show that something hidden stays silent under a finger.
- **Hear sounds or pauses.** It reads words only: from the Caption Panel on the iPhone, where a comma can go missing, and from TalkBack's log on the Pixel.
- **Judge.** Whether what was said is good enough, and whether a rating is fair, is your call.

**The Mac is further behind.** The web examples were last recorded on 11 to 13 October, before the screens lost their numbers. Only aria-live has been recorded since. Treat every Mac tick as a fresh listen. Recording them again is in section 5.

## 1. Attributes: the common ones

Ten that turn up on nearly every screen: names, hidden things, form states and the states that change. Start here.

### aria-label

**Not done by machine:** Nothing was pressed. The machine only read the button in each app, so what is said at a double tap was never recorded.

**Tests.** Do each one and write down what is said. Use the Mobile set in the eight phone apps and the Web set on the Mac. A test has the same number in both.

**Mobile:**

1. Swipe right through everything below the title.
2. Double tap "Search". Wait three seconds.

**Web:**

1. Move right through everything below the heading.
2. Press the space bar or Enter on "Search". Wait three seconds.

**Good to know:** The button does nothing when pressed, so test 2 shows what the screen reader says by itself at a double tap. Compose has two "Search" buttons, under "Replace the name" and "Icon with a description": do test 2 on both.

- **Mac**
  - [x] **Web example.** Done on 20 November. On focus "Search, button"; nothing said when the space bar was pressed. Matches the page.
- **iPhone**
  - [x] **ARIA SwiftUI.** Done on 19 November. On focus "Search, button"; at a double tap "Search". Matches the page.
  - [x] **ARIA UIKit.** Done on 20 November. On focus "Search, button"; at a double tap "Search". Matches the page.
  - [x] **ARIA RN.** Done on 21 November. On focus "Search, button"; at a double tap "Search". Matches the page. The app would not open at first: the folder rename had broken its iPhone build, which was regenerated and rebuilt.
  - [x] **ARIA Flutter.** Done on 20 November. On focus "Search, button"; at a double tap "Search". Matches the page.
- **Pixel**
  - [x] **ARIA Compose.** Done on 20 November, after a fix. Both buttons: on focus "Search, button, double tap to activate"; at a double tap nothing said. Matches the page. The first button had lost its tap action and was rebuilt the same day, and the page now warns about the cause.
  - [x] **ARIA Views.** Done on 20 November. On focus "Search, button, double tap to activate"; at a double tap nothing said. Matches the page.
  - [x] **ARIA RN.** Done on 20 November. On focus "Search, button, double tap to activate"; at a double tap nothing said. Matches the page.
  - [x] **ARIA Flutter.** Done on 20 November. On focus "Search, button, double tap to activate"; at a double tap nothing said and a click sound, where the other Pixel apps make a thud. The words match the page. "Search" was spoken in an American accent and the rest in the phone's British voice: the app does not say what language it is in, so Flutter tells the phone American English. Decided on 20 November: the app is left as Flutter makes it, and the trap is written up at the top of the Flutter cheat sheet.

### aria-labelledby

**Not done by machine:** Nothing was typed. The machine does not swipe, so it cannot say whether you hear "Postcode" once or twice on the way through: in most apps the visible word is its own stop as well as the field's name.

**Tests.** Do each one and write down what is said. Use the Mobile set in the eight phone apps and the Web set on the Mac. A test has the same number in both.

**Mobile:**

1. Swipe right through everything below the title.
2. Double tap the "Postcode" field and wait for the keyboard.
3. Swipe away and come back to the field.
4. Double tap the "Postcode" label. Wait three seconds.

**Web:**

1. Move right through everything below the heading.
2. Not applicable: there is no on-screen keyboard to wait for, and the field takes typing as soon as it has focus.
3. Move away and come back to the field.
4. Press the space bar or Enter on the "Postcode" label. Wait three seconds.

**Good to know:** In test 1, listen for "Postcode" being said twice: once on its own and once as the field's name. SwiftUI has two fields, under "Pair the label with the field" and "Use LabeledContent": do tests 2 and 3 on both. Test 4 is for the apps where "Postcode" is a stop of its own; Compose has no separate label.

- **Mac**
  - [x] **Web example.** Done on 21 November. The label is one stop, "Postcode", and the field the next, "Postcode, edit text". Matches the page.
- **iPhone**
  - [x] **ARIA SwiftUI.** Done on 21 November. Under "Pair the label with the field" the field is not named: "Postcode" is one stop and "Text field, double tap to edit" the next. Under "Use LabeledContent" it is one stop, "Postcode, text field, double tap to edit". The page said the pairing names the field; it has been corrected. Decided on 21 November: the rating stays Exact, the page says it is Exact only with LabeledContent, and the pairing stays on the page as a warning.
  - [x] **ARIA UIKit.** Done on 21 November. The label is one stop, "Postcode", and the field the next, "Postcode, text field, double tap to edit". The field is named, as the page says.
  - [x] **ARIA RN.** Done on 21 November. The field is named, "Postcode, text field, double tap to edit", as the page says. The order is back to front: a swipe reaches the field before its label. That is not about aria-labelledby, so it is logged in the other observations and the app is left alone.
  - [x] **ARIA Flutter.** Done on 21 November. The label is one stop, "Postcode", and the field the next, "Postcode, text field, double tap to edit". Matches the page. A double tap on the field gave only "Insertion point at end", which is logged in the other observations.
- **Pixel**
  - [x] **ARIA Compose.** Done on 21 November. One stop, "Edit box, Postcode", with TalkBack's hints. A double tap brought up the keyboard, "Showing English UK qwerty", and on coming back the field read "Editing, edit box, Postcode". Matches the page.
  - [x] **ARIA Views.** Done on 21 November. The label is one stop, "Postcode", and the field the next, "Postcode, edit box for Postcode", with TalkBack's hints. A double tap brought up the keyboard, and on coming back the field read "Editing, edit box for Postcode". Matches the page. The machine's recording has the field as "Edit box for Postcode", without the first "Postcode". Your ear is the record; why the machine differs has not been looked into.
  - [x] **ARIA RN.** Done on 21 November. The label is one stop, "Postcode", and the field the next, "Postcode, edit box for Postcode", with TalkBack's hints. The field says the name twice, because the page's advice sets it two ways; the page now says so. A double tap gave "Postcode, showing English UK qwerty", and on coming back "Editing, edit box for Postcode".
  - [x] **ARIA Flutter.** Done on 21 November. The label is one stop, "Postcode", and the field the next, "Edit box, Postcode", with TalkBack's hints. A double tap brought up the keyboard, "Showing English UK qwerty, ARIA Flutter", and on coming back the field read "Editing, edit box, Postcode". Matches the page. The app's name being said with the keyboard is logged in the other observations.

### aria-hidden

**Not done by machine:** The machine could not touch the star to prove it stays silent under a finger. The recordings only show that swiping would skip it.

**Tests.** Do each one and write down what is said. Use the Mobile set in the eight phone apps and the Web set on the Mac. A test has the same number in both.

**Mobile:**

1. Swipe right through everything below the title.
2. Put a finger on the star.

**Web:**

1. Move right through everything below the heading.
2. Try to move focus onto the star with the keyboard.

**Good to know:** Write "nothing" if the star is silent, which is the right result. UIKit has two stars, under "Hide one view" and "Hide a subtree": do test 2 on both, and touch "New" beside the second star as well, since it is hidden with it.

- **Mac**
  - [x] **Web example.** Done on 21 November. One stop, "Featured item". The star cannot be reached with the keyboard. Matches the page.
- **iPhone**
  - [x] **ARIA SwiftUI.** Done on 21 November. One stop, "Featured item". The star and the text are one element, so a finger on the star focuses that element and says "Featured item", with the star silent. Matches the page.
  - [x] **ARIA UIKit.** Done on 21 November. Both examples read as one stop, "Featured item". A finger on either star, or on "New", found nothing, with the sound VoiceOver plays over empty space. Matches the page.
  - [x] **ARIA RN.** Done on 21 November. One stop, "Featured item". A finger on the star found nothing. Matches the page.
  - [x] **ARIA Flutter.** Done on 21 November. One stop, "Featured item", with the star skipped. A finger on the star found nothing: no focus, nothing said, and a short sound. Matches the page.
- **Pixel**
  - [x] **ARIA Compose.** Done on 21 November. One stop, "Featured item". A finger on the star found nothing. Matches the page.
  - [x] **ARIA Views.** Done on 21 November, the first listen to this one. One stop, "Featured item". A finger on the star found nothing. Matches the page.
  - [x] **ARIA RN.** Done on 21 November. One stop, "Featured item". A finger on the star found nothing. Matches the page.
  - [x] **ARIA Flutter.** Done on 21 November. One stop, "Featured item". A finger on the star found nothing. Matches the page.

### aria-checked

**Not done by machine:** On the iPhone, what VoiceOver says at the moment of a real double tap is not recorded. "Select all", the half-ticked one, was read but never pressed in any app.

**Tests.** Do each one and write down what is said. Use the Mobile set in the eight phone apps and the Web set on the Mac. A test has the same number in both.

**Mobile:**

1. Swipe right through everything below the title.
2. Double tap "Agree to terms". Wait three seconds.
3. Swipe away and come back to it.
4. Double tap "Select all". Wait three seconds.
5. Swipe away and come back to it.

**Web:**

1. Move right through everything below the heading.
2. Press the space bar or Enter on "Agree to terms". Wait three seconds.
3. Move away and come back to it.
4. Press the space bar or Enter on "Select all". Wait three seconds.
5. Move away and come back to it.

**Good to know:** "Select all" is the half-ticked one. UIKit and Views do not have it, so skip tests 4 and 5 there. They have two "Agree to terms" each instead: do tests 2 and 3 on both.

- **Mac**
  - [x] **Web example.** Done on 21 November. "Agree to terms, ticked, tick box", and "Unticked, Agree to terms, tick box" at once when pressed. "Select all, mixed, tick box", which does not change. Matches the page.
- **iPhone**
  - [x] **ARIA SwiftUI.** Done on 21 November. "Agree to terms, switch button checked", and at a double tap "Unchecked" at once; on coming back "switch button unchecked". "Select all, switch button mixed", and "Mixed" at a double tap, which does nothing. Matches the page.
  - [x] **ARIA UIKit.** Done on 21 November. With the toggle trait, "Agree to terms, switch button checked", and "Unchecked" at a double tap. Without it, "Agree to terms, checked, button", and "Agree to terms, unchecked" at a double tap. Both read the new state on coming back. Matches the page.
  - [x] **ARIA RN.** Done on 21 November. "Agree to terms, checkbox, checked", and at a double tap "Agree to terms, checkbox, unchecked" at once. "Select all, checkbox, mixed" before and after a double tap, which does nothing. Matches the page.
  - [x] **ARIA Flutter.** Done on 21 November. "Agree to terms, switch button, on", and "Off" at a double tap; on coming back "switch button, off". "Select all", the half-ticked one, reads "switch button, off", before and after a double tap: the mixed state is lost. Matches the page.
- **Pixel**
  - [x] **ARIA Compose.** Done on 21 November. "Ticked, Agree to terms, tick box", and "Not ticked" at a double tap; on coming back "Not ticked, Agree to terms, tick box". "Partially ticked, Select all, tick box", and nothing at a double tap, which does nothing. Matches the page.
  - [x] **ARIA Views.** Done on 21 November. Both, the widget and the custom view, read "Ticked, Agree to terms, tick box", say "Not ticked" at a double tap, and "Not ticked, Agree to terms, tick box" on coming back. Matches the page, which now says the custom view sounds the same as the widget.
  - [x] **ARIA RN.** Done on 21 November. "Ticked, Agree to terms, tick box", and nothing at a double tap; on coming back "Not ticked, Agree to terms, tick box". "Select all, mixed, tick box". The silence at the double tap, which the machine had found, is confirmed, and the page now says so.
  - [x] **ARIA Flutter.** Done on 21 November. "Ticked, Agree to terms, tick box", and "Agree to terms, not ticked" at a double tap; on coming back "Not ticked, Agree to terms, tick box". "Partially ticked, Select all, tick box", and nothing at a double tap, which does nothing. A working checkbox on the Pixel.
- [x] **Decide the rating.** Decided on 21 November: Flutter is Similar, as SwiftUI and UIKit are. The page warns that on the iPhone a half-ticked checkbox is read as "off".

### aria-required

**Not done by machine:** Nothing was typed, and nothing on this screen checks the field, so there is no "this is required" error to record. The machine only read how the field is named.

**Tests.** Do each one and write down what is said. Use the Mobile set in the eight phone apps and the Web set on the Mac. A test has the same number in both.

**Mobile:**

1. Swipe right through everything below the title.
2. Double tap the "Name" field and wait for the keyboard.

**Web:**

1. Move right through everything below the heading.
2. Not applicable: there is no on-screen keyboard to wait for, and the field takes typing as soon as it has focus.

- **Mac**
  - [ ] Web example
- **iPhone**
  - [ ] ARIA SwiftUI
  - [ ] **ARIA UIKit.** Nobody has listened to this one yet. Say what you hear, even if it matches.
  - [ ] ARIA RN
  - [ ] ARIA Flutter
- **Pixel**
  - [ ] ARIA Compose
  - [ ] **ARIA Views.** Nobody has listened to this one yet. Say what you hear, even if it matches.
  - [ ] ARIA RN
  - [ ] ARIA Flutter

### aria-invalid

**Not done by machine:** After pressing "Validate" the machine went back to the button, not to the field. How the field reads once it is marked wrong, and whether the error message can be reached by swiping, is not recorded. Nothing was typed. The error being spoken at the press was recorded in all eight apps.

**Tests.** Do each one and write down what is said. Use the Mobile set in the eight phone apps and the Web set on the Mac. A test has the same number in both.

**Mobile:**

1. Swipe right through everything below the title.
2. Double tap "Validate". Wait three seconds.
3. Swipe back to the field.
4. Swipe right from the field, one stop at a time, to the end.

**Web:**

1. Move right through everything below the heading.
2. Not applicable: the web example has no "Validate" button, because its field is wrong from the start.
3. Not applicable: test 1 already reads the field marked wrong.
4. Not applicable: test 1 already goes through to the end.

**Good to know:** Test 3 is the one the machine missed: how the field reads once it is marked wrong.

- **Mac**
  - [ ] Web example
- **iPhone**
  - [ ] **ARIA SwiftUI.** The field was recorded as "craig@, Text field", with no "Email".
  - [ ] ARIA UIKit
  - [ ] ARIA RN
  - [ ] ARIA Flutter
- **Pixel**
  - [ ] ARIA Compose
  - [ ] **ARIA Views.** Nobody has listened to this one yet. Say what you hear, even if it matches.
  - [ ] **ARIA RN.** The field was recorded as "craig@. Edit box", with no "Email".
  - [ ] ARIA Flutter

### aria-disabled

**Not done by machine:** The machine placed the screen reader straight on "Submit". It did not prove you can reach a disabled button by swiping, and it did not press it.

**Tests.** Do each one and write down what is said. Use the Mobile set in the eight phone apps and the Web set on the Mac. A test has the same number in both.

**Mobile:**

1. Swipe right through everything below the title.
2. Double tap "Submit".

**Web:**

1. Move right through everything below the heading.
2. Press the space bar or Enter on "Submit".

**Good to know:** In test 1, say whether swiping reaches "Submit" at all. In test 2 nothing should happen. UIKit has two, under "Disable the control" and "Custom element": do test 2 on both.

- **Mac**
  - [ ] Web example
- **iPhone**
  - [ ] ARIA SwiftUI
  - [ ] ARIA UIKit
  - [ ] ARIA RN
  - [ ] ARIA Flutter
- **Pixel**
  - [ ] ARIA Compose
  - [ ] ARIA Views
  - [ ] ARIA RN
  - [ ] ARIA Flutter

### aria-expanded

**Not done by machine:** The machine did not read the details the button reveals, or check that they come next when you swipe. On the iPhone, what VoiceOver says at a real double tap is not recorded; only SwiftUI showed "Expanded" at the press. On the Pixel, TalkBack also offers expand and collapse through its actions, which the machine cannot use.

**Tests.** Do each one and write down what is said. Use the Mobile set in the eight phone apps and the Web set on the Mac. A test has the same number in both.

**Mobile:**

1. Swipe right through everything below the title.
2. Double tap "Show details". Wait three seconds.
3. Swipe right once.
4. Swipe left, back to "Show details".
5. Double tap it again. Wait three seconds.

**Web:**

1. Move right through everything below the heading.
2. Press the space bar or Enter on "Show details". Wait three seconds.
3. Move right once.
4. Move left, back to "Show details".
5. Press the space bar or Enter on it again. Wait three seconds.

**Good to know:** Test 3 shows whether the details that appeared are the next stop. Compose and Views have two buttons each, under "Add the expand and collapse actions" and "Also announce the change": do tests 2 to 5 on both.

- **Mac**
  - [ ] Web example
- **iPhone**
  - [ ] **ARIA SwiftUI.** Double tap "Show details". Write down what is said, then swipe away and back and write down how it reads now.
  - [ ] ARIA UIKit
  - [ ] ARIA RN
  - [ ] ARIA Flutter
- **Pixel**
  - [ ] ARIA Compose
  - [ ] ARIA Views
  - [ ] ARIA RN
  - [ ] **ARIA Flutter.** The state is spoken twice: "collapsed. collapsed, Show details. Button". The page's own advice causes it: it says to put the state in the value for the iPhone's sake, and the Pixel speaks the state by itself as well.

### aria-selected

**Not done by machine:** After choosing "Sent" the machine went back to "Sent" only. It did not return to "Inbox" to hear that "selected" has gone. On the iPhone, what VoiceOver says at a real double tap is not recorded. On the Mac the example was read but never pressed.

**Tests.** Do each one and write down what is said. Use the Mobile set in the eight phone apps and the Web set on the Mac. A test has the same number in both.

**Mobile:**

1. Swipe right through everything below the title.
2. Double tap "Sent". Wait three seconds.
3. Swipe left to "Inbox".
4. Swipe right to "Sent".

**Web:**

1. Move right through everything below the heading.
2. Press the space bar or Enter on "Sent". Wait three seconds.
3. Move left to "Inbox".
4. Move right to "Sent".

**Good to know:** Test 3 is the one the machine missed: whether "Inbox" stops saying "selected".

- **Mac**
  - [ ] Web example
- **iPhone**
  - [ ] ARIA SwiftUI
  - [ ] ARIA UIKit
  - [ ] **ARIA RN.** The recorder reached "Inbox" and could not find "Sent". Check that you can swipe to "Sent".
  - [ ] ARIA Flutter
- **Pixel**
  - [ ] ARIA Compose
  - [ ] ARIA Views
  - [ ] ARIA RN
  - [ ] **ARIA Flutter.** At the press the machine heard "Sent" with no "selected". The other three Pixel apps said both.

### aria-live

**Not done by machine:** The machine pressed "Add item" once and recorded "1 items in basket" being spoken, in all eight apps and on the Mac. It cannot tell whether a message waits its turn or cuts in over other speech, and it did not press twice.

**Tests.** Do each one and write down what is said. Use the Mobile set in the eight phone apps and the Web set on the Mac. A test has the same number in both.

**Mobile:**

1. Swipe right through everything below the title.
2. Double tap "Add item". Keep still for three seconds.
3. Double tap it again. Keep still for three seconds.
4. Double tap it once more and swipe right at once.

**Web:**

1. Move right through everything below the heading.
2. Press the space bar or Enter on "Add item". Keep still for three seconds.
3. Press it again. Keep still for three seconds.
4. Press it once more and move right at once.

**Good to know:** Test 4 shows whether the message survives when you move on straight away: say whether it was spoken, late or lost.

- **Mac**
  - [ ] Web example
- **iPhone**
  - [x] **ARIA SwiftUI.** Done on 18 November.
  - [x] **ARIA UIKit.** Done on 18 November.
  - [ ] ARIA RN
  - [ ] ARIA Flutter
- **Pixel**
  - [ ] ARIA Compose
  - [ ] ARIA Views
  - [ ] ARIA RN
  - [ ] ARIA Flutter

## 2. Attributes: the rest

The other eleven: descriptions, pop-ups, values and the rarer ones.

### aria-describedby

**Not done by machine:** The machine cannot swipe down, so the extra content on the second "Open report" in SwiftUI and UIKit was never asked for. It also cannot hear the pause before a description, which is how a listener tells a hint from part of the name.

**Tests.** Do each one and write down what is said. Use the Mobile set in the eight phone apps and the Web set on the Mac. A test has the same number in both.

**Mobile:**

1. Swipe right through everything below the title.
2. Double tap "Open report". Wait three seconds.
3. Touch the second "Open report", then swipe down once.

**Web:**

1. Move right through everything below the heading.
2. Press the space bar or Enter on "Open report". Wait three seconds.
3. Not applicable: the web example has one button, and nothing extra to ask for.

**Good to know:** The button does nothing when pressed, so test 2 shows what the screen reader says by itself at a double tap. Test 3 is for SwiftUI and UIKit only. They have a second button below "Custom content for text that must be heard", and swiping down is how its extra content is asked for.

- **Mac**
  - [ ] Web example
- **iPhone**
  - [ ] ARIA SwiftUI
  - [ ] **ARIA UIKit.** This one needs a finger. Find "Open report" below the caption "Custom content for text that must be heard". Touch it to focus it. Write down what is said. Then swipe down once. Is "Opens in a new window" spoken?
  - [ ] ARIA RN
  - [ ] ARIA Flutter
- **Pixel**
  - [ ] **ARIA Compose.** "Open report" is built the way the first aria-label button was, so expect no "double tap to activate". To be fixed the same way before you test it.
  - [ ] ARIA Views
  - [ ] ARIA RN
  - [ ] ARIA Flutter

### aria-pressed

**Not done by machine:** On the iPhone, what VoiceOver says at the moment of a real double tap is not recorded, in any of the four apps.

**Tests.** Do each one and write down what is said. Use the Mobile set in the eight phone apps and the Web set on the Mac. A test has the same number in both.

**Mobile:**

1. Swipe right through everything below the title.
2. Double tap "Bold". Wait three seconds.
3. Swipe away and come back to it.

**Web:**

1. Move right through everything below the heading.
2. Press the space bar or Enter on "Bold". Wait three seconds.
3. Move away and come back to it.

- **Mac**
  - [ ] Web example
- **iPhone**
  - [ ] **ARIA SwiftUI.** Double tap "Bold". Write down what is said, then swipe away and back and write down how it reads now.
  - [ ] ARIA UIKit
  - [ ] ARIA RN
  - [ ] ARIA Flutter
- **Pixel**
  - [ ] ARIA Compose
  - [ ] **ARIA Views.** The change was logged three times at the press: "Bold off", "BOLD OFF", "Bold off". Do you hear it once or three times?
  - [ ] **ARIA RN.** Nothing was spoken at the moment of the press, though the new state was right on coming back. The other three Pixel apps say the new state at once.
  - [ ] **ARIA Flutter.** At the press the machine heard "not ticked", not "off". On coming back it read "off. Bold. Switch".

### aria-current

**Not done by machine:** The machine read the three items and pressed none of them.

**Tests.** Do each one and write down what is said. Use the Mobile set in the eight phone apps and the Web set on the Mac. A test has the same number in both.

**Mobile:**

1. Swipe right through everything below the title.
2. Double tap "Orders". Wait three seconds.
3. Swipe left to "Home".

**Web:**

1. Move right through everything below the heading.
2. Press the space bar or Enter on "Orders". Wait three seconds.
3. Move left to "Home".

**Good to know:** In test 1, listen for how "Home" is marked as the current one, and for what the other two say. Nothing is expected to change when "Orders" is pressed; tests 2 and 3 confirm it.

- **Mac**
  - [ ] Web example
- **iPhone**
  - [ ] ARIA SwiftUI
  - [ ] ARIA UIKit
  - [ ] ARIA RN
  - [ ] ARIA Flutter
- **Pixel**
  - [ ] ARIA Compose
  - [ ] **ARIA Views.** Nobody has listened to this one yet. Say what you hear, even if it matches.
  - [ ] ARIA RN
  - [ ] ARIA Flutter

### aria-haspopup

**Not done by machine:** Where a menu opened, the machine wrote down only the first item, "Rename". It did not go through the menu, choose anything or close it, so where the screen reader lands afterwards is unknown. It could not open the UIKit button under "Use a system menu" at all: that one answers only to a real tap. In RN and Flutter the press makes "Rename" and "Delete" appear below the button; nothing was said, and the machine did not go to them.

**Tests.** Do each one and write down what is said. Use the Mobile set in the eight phone apps and the Web set on the Mac. A test has the same number in both.

**Mobile:**

1. Swipe right through everything below the title.
2. Double tap "Options". Wait three seconds.
3. Swipe right, one stop at a time, through everything that appeared.
4. Double tap "Rename".

**Web:**

1. Move right through everything below the heading.
2. Press the space bar or Enter on "Options". Wait three seconds.
3. Move right, one stop at a time, through everything that appeared.
4. Press the space bar or Enter on "Rename".

**Good to know:** Test 4 closes the menu: write down what is said next, which shows where you land. SwiftUI and UIKit have two "Options" each: do tests 2 to 4 on both. The second one in SwiftUI, under "Say it in the hint", opens nothing. The machine could not open the first one in UIKit, under "Use a system menu".

- **Mac**
  - [ ] Web example
- **iPhone**
  - [ ] ARIA SwiftUI
  - [ ] **ARIA UIKit.** Two to do. The machine could not open the first "Options", below "Use a system menu": double tap it and write down what is said and how the menu items read. Then do the same with the second, below "Say it in the hint", which opens a different kind of menu.
  - [ ] ARIA RN
  - [ ] **ARIA Flutter.** Recorded as "Options, Opens a menu", with no "button".
- **Pixel**
  - [ ] ARIA Compose
  - [ ] ARIA Views
  - [ ] ARIA RN
  - [ ] ARIA Flutter

### aria-modal

**Not done by machine:** This one is about being kept inside a pop-up, and that takes swiping. The machine opened the pop-up and wrote down the first thing said. It did not swipe around inside it, try to swipe out of it, or close it.

**Tests.** Do each one and write down what is said. Use the Mobile set in the eight phone apps and the Web set on the Mac. A test has the same number in both.

**Mobile:**

1. Swipe right through everything below the title.
2. Double tap "Delete item". Wait three seconds.
3. Swipe right, one stop at a time, until nothing new comes.
4. Swipe left, one stop at a time, until nothing new comes.
5. Double tap "Cancel".
6. Open it again, then close it with the go-back gesture.

**Web:**

1. Move right through everything below the heading.
2. Press the space bar or Enter on "Delete item". Wait three seconds.
3. Move right, one stop at a time, until nothing new comes.
4. Move left, one stop at a time, until nothing new comes.
5. Press the space bar or Enter on "Cancel".
6. Open it again, then close it with Escape.

**Good to know:** Tests 3 and 4 are the point of this one. Say if you ever land on anything behind the pop-up: the screen's title, Back, Guidance or "Delete item". Tests 5 and 6 show where you land when it closes. The go-back gesture is a two-finger scrub on the iPhone, swipe down then left on the Pixel, and Escape on the Mac.

- **Mac**
  - [ ] Web example
- **iPhone**
  - [ ] ARIA SwiftUI
  - [ ] ARIA UIKit
  - [ ] ARIA RN
  - [ ] **ARIA Flutter.** With the pop-up open, the machine landed on a stop called "Dismiss". Find it, and say what it does.
- **Pixel**
  - [ ] ARIA Compose
  - [ ] **ARIA Views.** On opening, the machine heard "This cannot be undone.", not the title, "Delete this item?".
  - [ ] **ARIA RN.** On opening, the machine heard "This cannot be undone.", not the title, "Delete this item?".
  - [ ] ARIA Flutter

### aria-busy

**Not done by machine:** The machine pressed "Load results" and went back to the button. It did not read the results while they were loading, which takes about two seconds. On the iPhone it takes one reading about four seconds after a press, so "Loading results" was never caught there.

**Tests.** Do each one and write down what is said. Use the Mobile set in the eight phone apps and the Web set on the Mac. A test has the same number in both.

**Mobile:**

1. Swipe right through everything below the title.
2. Double tap "Load results". Keep still for five seconds.
3. Double tap it again and swipe right at once, onto the text below.
4. Wait five seconds, then swipe away and come back to the text.

**Web:**

1. Move right through everything below the heading.
2. Press the space bar or Enter on "Load results". Keep still for five seconds.
3. Press it again and move right at once, onto the text below.
4. Wait five seconds, then move away and come back to the text.

**Good to know:** Loading takes about two seconds. Test 3 catches how the text reads while it is loading, which the machine missed: listen for "busy".

- **Mac**
  - [ ] Web example
- **iPhone**
  - [ ] ARIA SwiftUI
  - [ ] **ARIA UIKit.** Nobody has listened to this one yet. Say what you hear, even if it matches.
  - [ ] **ARIA RN.** Nothing was spoken at the press or when the results arrived.
  - [ ] ARIA Flutter
- **Pixel**
  - [ ] ARIA Compose
  - [ ] **ARIA Views.** Nobody has listened to this one yet. Say what you hear, even if it matches.
  - [ ] **ARIA RN.** Nothing was spoken at the press or when the results arrived.
  - [ ] ARIA Flutter

### aria-valuenow

**Not done by machine:** The machine cannot swipe up or down, so the value was never changed. Only "40 percent" at rest is recorded.

**Tests.** Do each one and write down what is said. Use the Mobile set in the eight phone apps and the Web set on the Mac. A test has the same number in both.

**Mobile:**

1. Swipe right through everything below the title.
2. Swipe up once on "Volume".
3. Swipe down once.
4. Keep swiping down until the value stops changing.

**Web:**

1. Move right through everything below the heading.
2. Go into the "Volume" slider and press the Up Arrow once.
3. Press the Down Arrow once.
4. Keep pressing the Down Arrow until the value stops changing.

**Good to know:** Test 4 shows whether a lowest value is ever said.

- **Mac**
  - [ ] Web example
- **iPhone**
  - [ ] ARIA SwiftUI
  - [ ] ARIA UIKit
  - [ ] ARIA RN
  - [ ] ARIA Flutter
- **Pixel**
  - [ ] ARIA Compose
  - [ ] ARIA Views
  - [ ] **ARIA RN.** Recorded as "40. Volume, 40 percent. Slider": the number is said twice.
  - [ ] ARIA Flutter

### aria-level

**Not done by machine:** The machine read the heading. It could not move through headings by level.

**Tests.** Do each one and write down what is said. Use the Mobile set in the eight phone apps and the Web set on the Mac. A test has the same number in both.

**Mobile:**

1. Swipe right through everything below the title.
2. Move by headings until you reach "Delivery".

**Web:**

1. Move right through everything below the heading.
2. Move by headings until you reach "Delivery".

**Good to know:** To move by headings: on the iPhone turn the rotor to Headings and swipe down; on the Pixel set TalkBack's reading control to Headings and swipe down; on the Mac press VO, Command and H. Listen for a level, such as "heading level 2".

- **Mac**
  - [ ] Web example
- **iPhone**
  - [ ] ARIA SwiftUI
  - [ ] ARIA UIKit
  - [ ] ARIA RN
  - [ ] ARIA Flutter
- **Pixel**
  - [ ] ARIA Compose
  - [ ] ARIA Views
  - [ ] ARIA RN
  - [ ] ARIA Flutter

### aria-posinset

**Not done by machine:** Nothing to press here. The machine read each item in each app.

**Tests.** Do each one and write down what is said. Use the Mobile set in the eight phone apps and the Web set on the Mac. A test has the same number in both.

**Mobile:**

1. Swipe right through everything below the title.

**Web:**

1. Move right through everything below the heading.

**Good to know:** Nothing here changes when pressed, so there is only the one test. Listen for each item's place: "1 of 3", "2 of 3", "3 of 3".

- **Mac**
  - [ ] Web example
- **iPhone**
  - [ ] ARIA SwiftUI
  - [ ] **ARIA UIKit.** Nobody has listened to this one yet. Say what you hear, even if it matches.
  - [ ] ARIA RN
  - [ ] ARIA Flutter
- **Pixel**
  - [ ] ARIA Compose
  - [ ] ARIA Views
  - [ ] ARIA RN
  - [ ] ARIA Flutter

### aria-roledescription

**Not done by machine:** Nothing to press here. The machine read the one element in each app.

**Tests.** Do each one and write down what is said. Use the Mobile set in the eight phone apps and the Web set on the Mac. A test has the same number in both.

**Mobile:**

1. Swipe right through everything below the title.

**Web:**

1. Move right through everything below the heading.

**Good to know:** Nothing here changes when pressed, so there is only the one test. Listen for "slide" after "Welcome to the tour".

- **Mac**
  - [ ] Web example
- **iPhone**
  - [ ] ARIA SwiftUI
  - [ ] **ARIA UIKit.** Nobody has listened to this one yet. Say what you hear, even if it matches.
  - [ ] ARIA RN
  - [ ] ARIA Flutter
- **Pixel**
  - [ ] ARIA Compose
  - [ ] ARIA Views
  - [ ] ARIA RN
  - [ ] ARIA Flutter

### aria-controls

**Not done by machine:** After the press the machine went back to the button. It did not swipe on to see whether the panel comes next, which is all this one can offer on a phone.

**Tests.** Do each one and write down what is said. Use the Mobile set in the eight phone apps and the Web set on the Mac. A test has the same number in both.

**Mobile:**

1. Swipe right through everything below the title.
2. Double tap "Toggle filters". Wait three seconds.
3. Swipe right once.
4. Go back to "Toggle filters" and swipe left once.

**Web:**

1. Move right through everything below the heading.
2. Press the space bar or Enter on "Toggle filters". Wait three seconds.
3. Move right once.
4. Go back to "Toggle filters" and move left once.

**Good to know:** Test 3 shows whether the panel that appeared is the very next stop. Test 4 shows whether it has landed before the button instead.

- **Mac**
  - [ ] Web example
- **iPhone**
  - [ ] ARIA SwiftUI
  - [ ] **ARIA UIKit.** Nobody has listened to this one yet. Say what you hear, even if it matches.
  - [ ] ARIA RN
  - [ ] ARIA Flutter
- **Pixel**
  - [ ] **ARIA Compose.** Nobody has listened to this one yet. Say what you hear, even if it matches.
  - [ ] ARIA Views
  - [ ] ARIA RN
  - [ ] ARIA Flutter

## 3. Roles: the common ones

Eight basic roles and form controls. These still have a "Check by hand" note where the attributes have numbered tests; Claude will turn them into tests in the same way before you start on them.

### button

**Not done by machine:** Nothing was pressed. The machine only read the button in each app.

**Check by hand:** Swipe to "Save" in each app. You should hear the name and "button". Compose has two, under "Button" and "The button role", and they should sound the same.

- **Mac**
  - [ ] Web example
- **iPhone**
  - [ ] ARIA SwiftUI
  - [ ] ARIA UIKit
  - [ ] ARIA RN
  - [ ] ARIA Flutter
- **Pixel**
  - [ ] ARIA Compose
  - [ ] ARIA Views
  - [ ] ARIA RN
  - [ ] ARIA Flutter

### link

**Not done by machine:** No link was opened. The link inside a sentence ("Read the delivery policy"), which SwiftUI, Compose and Views each have, was read but not tried: on the Pixel reaching it is offered through TalkBack's actions, which the machine cannot use.

**Check by hand:** Listen for "link" on each standalone link. Compose is expected to say "button", and its page says so. Then double tap the sentence with a link in it and say what happens. On the Pixel, also try the actions it offers.

- **Mac**
  - [ ] Web example
- **iPhone**
  - [ ] ARIA SwiftUI
  - [ ] ARIA UIKit
  - [ ] ARIA RN
  - [ ] ARIA Flutter
- **Pixel**
  - [ ] ARIA Compose
  - [ ] ARIA Views
  - [ ] ARIA RN
  - [ ] **ARIA Flutter.** Recorded as "Delivery policy", with no "link".

### heading

**Not done by machine:** The machine read the heading. It could not jump from heading to heading, which is how headings are really used.

**Check by hand:** On the iPhone set the rotor to Headings and swipe down. On the Pixel set TalkBack's reading control to Headings. Do you land on "Your basket"? In Flutter and Views the screen's own title at the top is not a heading; "Your basket" should be in every app.

- **Mac**
  - [ ] Web example
- **iPhone**
  - [ ] ARIA SwiftUI
  - [ ] ARIA UIKit
  - [ ] ARIA RN
  - [ ] ARIA Flutter
- **Pixel**
  - [ ] ARIA Compose
  - [ ] ARIA Views
  - [ ] ARIA RN
  - [ ] ARIA Flutter

### img

**Not done by machine:** The machine could not touch the decoration to prove it stays silent under a finger. The recordings only show that swiping would skip it.

**Check by hand:** Listen for the picture's description and "image". Then put a finger on the small decoration in front of the last line of text. Nothing should be said.

- **Mac**
  - [ ] Web example
- **iPhone**
  - [ ] ARIA SwiftUI
  - [ ] ARIA UIKit
  - [ ] ARIA RN
  - [ ] ARIA Flutter
- **Pixel**
  - [ ] ARIA Compose
  - [ ] ARIA Views
  - [ ] ARIA RN
  - [ ] ARIA Flutter

### textbox

**Not done by machine:** Nothing was typed. What is said when editing starts, as you type, and when you come back to a field with text in it is not recorded.

**Check by hand:** Double tap "Town", type a letter or two, swipe away and come back. Is the name still said along with what you typed? Then listen to "Search": SwiftUI, UIKit and RN on the iPhone were recorded as "Search field", Flutter as "Text field", and all four Pixel apps as "Edit box".

- **Mac**
  - [ ] Web example
- **iPhone**
  - [ ] ARIA SwiftUI
  - [ ] ARIA UIKit
  - [ ] ARIA RN
  - [ ] ARIA Flutter
- **Pixel**
  - [ ] ARIA Compose
  - [ ] ARIA Views
  - [ ] ARIA RN
  - [ ] ARIA Flutter

### checkbox

**Not done by machine:** On the iPhone the machine has how the checkbox reads before the press and after coming back, in all four apps, but not what VoiceOver says at the moment of a real double tap.

**Check by hand:** On the iPhone, double tap "Send me updates" in each app and write down what is said at that moment. SwiftUI has two, under "Use Toggle" and "Custom control". On the Pixel the machine heard "not ticked" at the press in Compose, Views and Flutter, and nothing in RN: confirm with a real double tap.

- **Mac**
  - [ ] Web example
- **iPhone**
  - [ ] **ARIA SwiftUI.** Double tap "Send me updates", the one below the caption "Use Toggle". Write down what is said, then swipe away and back and write down how it reads now.
  - [ ] ARIA UIKit
  - [ ] ARIA RN
  - [ ] **ARIA Flutter.** Double tap "Send me updates". Write down what is said. Before the press it reads "Send me updates, Switch button, on".
- **Pixel**
  - [ ] ARIA Compose
  - [ ] ARIA Views
  - [ ] **ARIA RN.** Double tap "Send me updates". Is anything spoken at that moment? The machine heard nothing, and "not ticked" on coming back.
  - [ ] ARIA Flutter
- [ ] **Decide the rating.** Flutter is rated Workaround. On the iPhone a Flutter checkbox now reads as a working switch, which is closer to Similar. Claude has not changed it.

### radio

**Not done by machine:** After choosing "Express" the machine went back to "Express" only. It did not return to "Standard" to hear that it is no longer chosen. It does not swipe, so the group's name, "Delivery speed", is not in the recordings unless it is a stop of its own, as it is in Flutter. On the Mac the example was read but never pressed.

**Check by hand:** Swipe into the pair from above. Is "Delivery speed" said? Double tap "Express" and write down what is said. Then swipe to "Standard". Does it say it is no longer chosen?

- **Mac**
  - [ ] Web example
- **iPhone**
  - [ ] ARIA SwiftUI
  - [ ] ARIA UIKit
  - [ ] ARIA RN
  - [ ] **ARIA Flutter.** Double tap "Express". Is "selected" spoken at that moment? The machine heard it only on coming back: "selected, Express, Button".
- **Pixel**
  - [ ] **ARIA Compose.** Double tap "Express". Is "selected" spoken? Is "Standard" then read as "not selected"? The machine heard "Selected" at the press.
  - [ ] **ARIA Views.** Double tap "Express". Is "selected" spoken? Is "Standard" then read as "not selected"? The machine heard "selected" at the press.
  - [ ] **ARIA RN.** Nothing was spoken at the moment of the press, though the new state was right on coming back. The other three Pixel apps say the new state at once.
  - [ ] ARIA Flutter
- [ ] **Decide the rating.** Flutter is rated Similar. On the iPhone it reads "selected, Standard, Button": the choice is spoken, "radio" is not. Claude has not changed it.

### switch

**Not done by machine:** On the iPhone, what VoiceOver says at the moment of a real double tap is not recorded, in any of the four apps.

**Check by hand:** On the iPhone, double tap "Notifications" in each app and write down what is said. On the Pixel the machine heard "Off" at the press in Compose and Views, "not ticked" in Flutter and nothing in RN: confirm with a real double tap.

- **Mac**
  - [ ] Web example
- **iPhone**
  - [ ] **ARIA SwiftUI.** Double tap "Notifications". Write down what is said, then swipe away and back and write down how it reads now.
  - [ ] ARIA UIKit
  - [ ] ARIA RN
  - [ ] ARIA Flutter
- **Pixel**
  - [ ] ARIA Compose
  - [ ] ARIA Views
  - [ ] **ARIA RN.** Nothing was spoken at the moment of the press, though the new state was right on coming back. The other three Pixel apps say the new state at once.
  - [ ] **ARIA Flutter.** At the press the machine heard "not ticked", not "off". On coming back it read "off. Notifications. Switch".

## 4. Roles: the rest

The other fifteen: pop-ups, tabs, menus, sliders, tables and the rarer ones.

### dialog

**Not done by machine:** The same as aria-modal, for both pop-ups: the machine has only the first thing said as each one opened. It cannot hear sounds, so it cannot tell whether an alert makes the alert sound.

**Check by hand:** Open each pop-up and write down what is said first: is it the title, and is "alert" said for the second? Swipe through the title, the text and the buttons. Close it and say where you land. UIKit shows them the other way round, under "Use UIAlertController for alerts" and "Custom dialog".

- **Mac**
  - [ ] Web example
- **iPhone**
  - [ ] ARIA SwiftUI
  - [ ] **ARIA UIKit.** Optional. "Open alert dialog" now has Keep and Discard buttons. Only listen if you want the exact words on the page.
  - [ ] ARIA RN
  - [ ] **ARIA Flutter.** With a pop-up open, the machine landed on a stop called "Dismiss". Find it, and say what it does.
- **Pixel**
  - [ ] ARIA Compose
  - [ ] **ARIA Views.** On opening, the machine heard the text of each pop-up, not its title.
  - [ ] **ARIA RN.** On opening, the machine heard the first button, "Done" or "Keep", not the title.
  - [ ] ARIA Flutter

### alert

**Not done by machine:** The machine recorded the words being spoken after each press. It cannot tell whether a message cuts in over other speech, as an alert should, or waits its turn, as a status should. It cannot hear sounds.

**Check by hand:** Double tap "Save draft". Is "Saved" spoken? Double tap "Break connection". Is "Connection lost" spoken, and does it cut in? Try each again and swipe away at once, to see which message survives. UIKit has only "Break connection".

- **Mac**
  - [ ] Web example
- **iPhone**
  - [ ] ARIA SwiftUI
  - [ ] **ARIA UIKit.** Double tap "Break connection". Is "Connection lost" spoken?
  - [ ] ARIA RN
  - [ ] ARIA Flutter
- **Pixel**
  - [ ] ARIA Compose
  - [ ] ARIA Views
  - [ ] ARIA RN
  - [ ] ARIA Flutter

### tablist

**Not done by machine:** The machine pressed "Summary", the tab that was already chosen, so changing tab has not been recorded in any phone app. On the Mac it pressed "Items". It does not swipe, so it would miss the name of the set of tabs, "Order", if that is said on the way in.

**Check by hand:** Double tap "Items" and write down what is said. Swipe right. Has the text below changed? Swipe back to "Summary". Is "selected" gone? Is "Order" said on the way into the tabs? Recorded on focus: "Tab, 1 of 2" in SwiftUI, UIKit, Compose and Views, "Tab" in RN on the Pixel, "Button" in Flutter, and no word at all in RN on the iPhone.

- **Mac**
  - [ ] Web example
- **iPhone**
  - [ ] ARIA SwiftUI
  - [ ] ARIA UIKit
  - [ ] ARIA RN
  - [ ] ARIA Flutter
- **Pixel**
  - [ ] ARIA Compose
  - [ ] ARIA Views
  - [ ] ARIA RN
  - [ ] ARIA Flutter
- [ ] **Decide the rating.** React Native is rated Similar. On the iPhone it was recorded as "selected, Summary" and "Items", with no "tab": React Native gives the tab role nothing there. On the Pixel it says "Tab". A rating goes by the worse phone, so should this be Workaround? Claude has not changed it.

### menu

**Not done by machine:** The machine did not go through the menu's items. Where the menu opened, in SwiftUI, Compose and Views, it wrote down only the first item, "Cut". It could not open the UIKit menu at all: that one answers only to a real tap. In RN and Flutter the press makes "Cut", "Copy" and "Paste" appear below the button; nothing was said, and the machine did not go to them. On the Mac the example was read but never pressed.

**Check by hand:** Double tap "Edit" in every app and write down what is said. Swipe through "Cut", "Copy" and "Paste" and write down how each reads: "menu item", "button", a position? Choose one, or close the menu, and say where you land.

- **Mac**
  - [ ] Web example
- **iPhone**
  - [ ] ARIA SwiftUI
  - [ ] **ARIA UIKit.** The machine could not open this menu. Double tap "Edit" and write down what is said, and how "Cut", "Copy" and "Paste" read.
  - [ ] ARIA RN
  - [ ] ARIA Flutter
- **Pixel**
  - [ ] ARIA Compose
  - [ ] ARIA Views
  - [ ] ARIA RN
  - [ ] ARIA Flutter
- [ ] **Decide the rating.** React Native is rated Similar. On the iPhone the menu roles say nothing at all. Should this be Workaround? Claude has not changed it.

### combobox

**Not done by machine:** The list was never opened, in any app. The options, which one is marked as chosen, and how the control reads after you choose another country are all unrecorded.

**Check by hand:** Double tap "Country". Swipe through "United Kingdom", "Ireland" and "France" and write down how each reads. Is United Kingdom marked as chosen? Choose "Ireland". How does the control read now?

- **Mac**
  - [ ] Web example
- **iPhone**
  - [ ] ARIA SwiftUI
  - [ ] ARIA UIKit
  - [ ] ARIA RN
  - [ ] ARIA Flutter
- **Pixel**
  - [ ] ARIA Compose
  - [ ] **ARIA Views.** Recorded as "Country. Drop-down menu", with no "United Kingdom".
  - [ ] ARIA RN
  - [ ] ARIA Flutter
- [ ] **Decide the rating.** React Native is rated Similar. On the iPhone it reads "Country: United Kingdom", without even "button". On the Pixel it says "Combo box". Should this be Workaround? Claude has not changed it.

### slider

**Not done by machine:** The machine cannot swipe up or down, so the value was never changed. Only the starting value, 60, is recorded.

**Check by hand:** Swipe up once and down once on "Brightness" and write down what is said each time. Go to both ends. Is a lowest or highest value ever said? The starting value was recorded as "60%" in SwiftUI, UIKit, Views and RN on the iPhone, "60 per cent" in Compose, and plain "60" in Flutter on both phones and in RN on the Pixel.

- **Mac**
  - [ ] Web example
- **iPhone**
  - [ ] ARIA SwiftUI
  - [ ] ARIA UIKit
  - [ ] ARIA RN
  - [ ] ARIA Flutter
- **Pixel**
  - [ ] ARIA Compose
  - [ ] ARIA Views
  - [ ] ARIA RN
  - [ ] ARIA Flutter

### progressbar

**Not done by machine:** The bar never moves in these examples, so nothing is recorded about what is said as progress goes up. The machine only read it standing at 70%.

**Check by hand:** Listen for the value, and for anything that says what this is. No iPhone app was recorded saying "progress bar"; all four Pixel apps were. SwiftUI and Compose also have a "Working" one with no value: SwiftUI read just "Working", Compose "In progress. Working. Progress bar".

- **Mac**
  - [ ] Web example
- **iPhone**
  - [ ] ARIA SwiftUI
  - [ ] ARIA UIKit
  - [ ] ARIA RN
  - [ ] ARIA Flutter
- **Pixel**
  - [ ] ARIA Compose
  - [ ] ARIA Views
  - [ ] ARIA RN
  - [ ] ARIA Flutter
- [ ] **Decide the rating.** React Native is rated Similar. On the iPhone it reads "Upload, 70%", with no "progress bar". Claude has not changed it.

### list

**Not done by machine:** The machine does not swipe, so on the iPhone it cannot tell whether anything is said on the way into or out of the list. Nothing was recorded there.

**Check by hand:** Swipe in from above and out at the bottom. On the iPhone, is "list" or a count ever said? SwiftUI and UIKit were recorded with a "3 items" heading, then three plain items. On the Pixel, Compose and Views said "1 of 3. In list. 3 items", Flutter said "In list" with no count, and RN nothing.

- **Mac**
  - [ ] Web example
- **iPhone**
  - [ ] ARIA SwiftUI
  - [ ] **ARIA UIKit.** Nobody has listened to this one yet. Say what you hear, even if it matches.
  - [ ] ARIA RN
  - [ ] ARIA Flutter
- **Pixel**
  - [ ] ARIA Compose
  - [ ] ARIA Views
  - [ ] **ARIA RN.** Recorded as plain text: "Apples", "Pears", "Plums". The page says the Pixel gets the list announcements.
  - [ ] ARIA Flutter

### spinbutton

**Not done by machine:** The machine cannot swipe up or down, so the number was never changed. It also did not press the two buttons of the SwiftUI stepper.

**Check by hand:** Swipe up once and down once on "Quantity" and write down what is said each time. Go to both ends. Is a lowest or highest number ever said? SwiftUI has two: under "Stepper", double tap "Increment"; under "One adjustable element", swipe up.

- **Mac**
  - [ ] Web example
- **iPhone**
  - [ ] ARIA SwiftUI
  - [ ] ARIA UIKit
  - [ ] ARIA RN
  - [ ] ARIA Flutter
- **Pixel**
  - [ ] ARIA Compose
  - [ ] **ARIA Views.** Only "2. Edit box" was recorded: no name, and no plus or minus buttons. The page says TalkBack reads three things.
  - [ ] ARIA RN
  - [ ] ARIA Flutter

### table

**Not done by machine:** The machine read each cell in turn. It could not move through the table by row and column, which is how a table is really used.

**Check by hand:** On the iPhone, is "table", a row or a column ever said? SwiftUI, UIKit and RN were recorded reading plain cells, such as "Price, £1.20"; Flutter reads a whole row as one stop. On the Pixel, Compose and Views said "In grid Prices. 3 rows. 2 columns" and gave a row and column for each cell; RN read plain cells and Flutter whole rows. Try the rotor's Rows setting on the iPhone, if it is offered.

- **Mac**
  - [ ] Web example
- **iPhone**
  - [ ] ARIA SwiftUI
  - [ ] **ARIA UIKit.** Nobody has listened to this one yet. Say what you hear, even if it matches.
  - [ ] ARIA RN
  - [ ] ARIA Flutter
- **Pixel**
  - [ ] ARIA Compose
  - [ ] **ARIA Views.** Nobody has listened to this one yet. Say what you hear, even if it matches.
  - [ ] **ARIA RN.** Recorded as plain text. The page says the Pixel gets the grid announcements.
  - [ ] ARIA Flutter

### tooltip

**Not done by machine:** After pressing "Info" the machine went back to the button. It did not look for words appearing below it. Nothing was spoken at the press in any of the eight apps. It cannot press and hold, which is how Compose offers to show its tooltip. On the Mac the example was read but never pressed.

**Check by hand:** In every app, is "Prices include VAT" said with the button? Double tap "Info". Is anything spoken? Swipe right. Are the words there as a stop of their own? In Flutter the button does nothing when pressed. In Compose, double tap and hold on the stop before the button. Does a tooltip appear, and is it read?

- **Mac**
  - [ ] Web example
- **iPhone**
  - [ ] **ARIA SwiftUI.** Double tap "Info". The words "Prices include VAT" should appear below it. Are they spoken?
  - [ ] **ARIA UIKit.** Double tap "Info". The words "Prices include VAT" should appear below it. Are they spoken?
  - [ ] ARIA RN
  - [ ] ARIA Flutter
- **Pixel**
  - [ ] **ARIA Compose.** Nobody has listened to this one yet. There is an extra stop before the button: TalkBack calls it "Unlabelled" and offers "Double-tap and hold to show tooltip". The button itself then reads "Info, prices include VAT. Info. Button".
  - [ ] ARIA Views
  - [ ] ARIA RN
  - [ ] ARIA Flutter

### group

**Not done by machine:** A group's name is said only on the way into the group, and the machine does not swipe. So "Delivery options" is not in any recording.

**Check by hand:** In SwiftUI, UIKit, Compose and Views, swipe from the first caption onto "Standard". Is a group name said? Then find "Two items, £2.70", which every app has. It should be one stop, not two. RN and Flutter have only that one.

- **Mac**
  - [ ] Web example
- **iPhone**
  - [ ] ARIA SwiftUI
  - [ ] ARIA UIKit
  - [ ] ARIA RN
  - [ ] ARIA Flutter
- **Pixel**
  - [ ] ARIA Compose
  - [ ] ARIA Views
  - [ ] ARIA RN
  - [ ] ARIA Flutter

### landmarks

**Not done by machine:** Landmarks are only ever found with the rotor or TalkBack's controls, and the machine can use neither. It read the one line on the screen.

**Check by hand:** On the iPhone, turn the rotor. Is there a Landmarks or Containers setting, and does it find anything on this screen? Do the same with TalkBack's reading controls on the Pixel. Compose and Views each mark part of this screen with a pane title. Is anything extra said when the screen opens?

- **Mac**
  - [ ] Web example
- **iPhone**
  - [ ] **ARIA SwiftUI.** Nobody has listened to this one yet. Say what you hear, even if it matches.
  - [ ] **ARIA UIKit.** Nobody has listened to this one yet. Say what you hear, even if it matches.
  - [ ] ARIA RN
  - [ ] ARIA Flutter
- **Pixel**
  - [ ] **ARIA Compose.** Nobody has listened to this one yet. Say what you hear, even if it matches.
  - [ ] **ARIA Views.** Nobody has listened to this one yet. Say what you hear, even if it matches.
  - [ ] ARIA RN
  - [ ] ARIA Flutter

### separator

**Not done by machine:** The machine could not touch the line. In all eight apps it went from "Before the rule" to "After the rule" with nothing between.

**Check by hand:** Swipe from "Before the rule" to "After the rule". Nothing should be said between them. Then put a finger on the line itself. Is anything said?

- **Mac**
  - [ ] Web example
- **iPhone**
  - [ ] ARIA SwiftUI
  - [ ] **ARIA UIKit.** Nobody has listened to this one yet. Say what you hear, even if it matches.
  - [ ] ARIA RN
  - [ ] ARIA Flutter
- **Pixel**
  - [ ] ARIA Compose
  - [ ] **ARIA Views.** Nobody has listened to this one yet. Say what you hear, even if it matches.
  - [ ] ARIA RN
  - [ ] ARIA Flutter

### presentation

**Not done by machine:** The machine could not touch the picture to prove it stays silent under a finger. The recordings only show whether swiping would skip it.

**Check by hand:** Swipe: nothing should be read before "Text after a presentational image". Then put a finger on the picture. Nothing should be said.

- **Mac**
  - [ ] Web example
- **iPhone**
  - [ ] ARIA SwiftUI
  - [ ] **ARIA UIKit.** Nobody has listened to this one yet. Say what you hear, even if it matches.
  - [ ] ARIA RN
  - [ ] ARIA Flutter
- **Pixel**
  - [ ] ARIA Compose
  - [ ] **ARIA Views.** Nobody has listened to this one yet. Say what you hear, even if it matches.
  - [ ] **ARIA RN.** The box that should be skipped was read, as "▢".
  - [ ] ARIA Flutter

## 5. Decisions only you can make

Nothing to listen to here. Tell Claude what you want.

- [ ] **Is the order right?** The attributes come first, as you asked. Which ones count as common, in sections 1 and 3, is Claude's judgement. Say if any should move.
- [ ] **The ratings marked "Decide the rating" above:** checkbox, aria-checked, radio, tablist, menu, combobox and progressbar. The words on those pages are now right, but each rating was set when the page said something else.
- [ ] **The iPhone has room for three of its four test apps.** Apple allows three apps from a free developer account, so React Native and Flutter take turns. Two ways forward:
  - leave it. Claude swaps them when needed, and the recorder does it by itself. It takes seconds.
  - use a paid Apple developer account. That removes the limit, and ends the weekly reinstalling too.
- [ ] **Record the web examples by machine again.** All eight phone apps are recorded; the web examples are the part left. Recording them takes over this Mac's Safari and VoiceOver for about 45 minutes, so you cannot use the Mac while it runs. Say when.
- [ ] **The public copy of the web examples** is now out of date. Should it be republished?
- [ ] **Go through the other observations** when the testing is done. Things you noticed that were not about the screen being tested are logged in [src/other-observations.md](src/other-observations.md). Decide for each whether it goes in the guide, needs looking into, or can be dropped.

## How to tell Claude what you heard

Name the screen and the app, then give what was said for each test, by its number. Leave out the screen's title and the Back and Guidance buttons. This shows the shape; the words are made up:

```
aria-expanded: SwiftUI
1. Show details, collapsed, button
2. Expanded
3. Delivery takes 3 to 5 days
4. Show details, expanded, button
5. Collapsed
```

- Put a slash between one stop and the next. Write "nothing" when nothing was said.
- Leave out the usual sound at a double tap: the pop on the iPhone and the thud on the Pixel. Mention a sound only when it is a different one, or missing.
- Where an app has two examples, say which one by its place: "button 1" and "button 2", counting down the screen.
- For RN and Flutter, say which phone, because the same app can behave differently on each.
- Shortcuts are fine: "same as SwiftUI" for an app that said exactly the same, and "1 as recorded" when test 1 matches the Guidance screen word for word.
- Send one screen at a time: all the apps for one name. Claude answers before you start the next.

You do not need to give a verdict. Claude compares your words with the page and the recording, says where they differ, and asks before changing any rating. The longer guide to listening is [src/reviewing.md](src/reviewing.md).

What was fixed on 19 November, and what the recordings showed, is in [src/history.md](src/history.md).
