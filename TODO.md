# To do

The plain-English list of what is left. Tick things off as you go.

It is organised by role and attribute, not by app. The common ones come first, so the things nearly every screen uses get checked in every framework before the rarer ones are looked at anywhere. Under each one, every app has its own tick.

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

Each name below is one screen, and the same screen is in every app. Under each name there are nine ticks, one for every place that screen can be heard:

- **Mac:** the web example, with VoiceOver. Open `maintaining/probes/web/index.html` in Safari.
- **iPhone:** ARIA SwiftUI, ARIA UIKit, ARIA RN and ARIA Flutter, with VoiceOver and the Caption Panel on.
- **Pixel:** ARIA Compose, ARIA Views, ARIA RN and ARIA Flutter, with TalkBack and its on-screen speech output on.

That is 44 screens in nine places, so 396 ticks in all.

In each app, open the screen and swipe through everything on it. Double tap each control and wait three seconds before you swipe on. Then press Guidance and compare: "Recorded in this app" is what the machine heard on that screen, and "What to ask for" is what the page claims.

**Two notes come first under each name.** "Not done by machine" is what the recordings leave out on that screen. "Check by hand" is what to do about it, in every app unless it names one.

**A tick with only the app's name** means nothing is known to be wrong there. Listen, and report only what is wrong. If the screen sounds like its page says, tick it and move on.

**A tick with words after the app's name** is something already known about that screen in that app: a question the machine could not settle, a fault it recorded, or a place nobody has listened yet. Start with those, and say what you heard.

**ARIA RN and ARIA Flutter are new.** Nobody has listened to either of them yet, on either phone. What their pages say comes from the machine's recordings and the frameworks' own code. So for those two, send a line for every screen, even when it matches. `RN iPhone button: matches` is enough.

One tip for the iPhone: do a whole section in SwiftUI, UIKit and Flutter, then ask Claude to swap RN in and do the section again there. That saves swapping for every screen.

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

**The Mac is further behind.** The web examples were last recorded on 11 to 13 October, before the screens lost their numbers. Only aria-live has been recorded since. Treat every Mac tick as a fresh listen. Recording them again is in section 4.

## 1. First: the common ones

Eighteen that nearly every screen in an app uses: the basic roles, names, form controls and the states that change. Finish these in every app before starting on section 2.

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

### aria-label

**Not done by machine:** Nothing was pressed. The machine only read the button in each app.

**Check by hand:** Each app should say "Search" and "button", and never the icon's own name. Compose has two, under "Replace the name" and "Icon with a description".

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

### aria-labelledby

**Not done by machine:** Nothing was typed. The machine does not swipe, so it cannot say whether you hear "Postcode" once or twice on the way through: in most apps the visible word is its own stop as well as the field's name.

**Check by hand:** Swipe through and write down the order, and whether "Postcode" is said twice. Then double tap the field. Is "Postcode" still said once the keyboard is up?

- **Mac**
  - [ ] Web example
- **iPhone**
  - [ ] **ARIA SwiftUI.** The field under "Pair the label with the field" was recorded as "Text field" with no name. The page says VoiceOver names it "Postcode".
  - [ ] ARIA UIKit
  - [ ] ARIA RN
  - [ ] ARIA Flutter
- **Pixel**
  - [ ] ARIA Compose
  - [ ] ARIA Views
  - [ ] ARIA RN
  - [ ] ARIA Flutter

### aria-hidden

**Not done by machine:** The machine could not touch the star to prove it stays silent under a finger. The recordings only show that swiping would skip it.

**Check by hand:** Swipe: you should hear "Featured item" and no star. Then put a finger on the star. Nothing should be said. UIKit has two, under "Hide one view" and "Hide a subtree".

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

### aria-checked

**Not done by machine:** On the iPhone, what VoiceOver says at the moment of a real double tap is not recorded. "Select all", the half-ticked one, was read but never pressed in any app.

**Check by hand:** Double tap "Agree to terms" in each app and write down what is said. Then listen to "Select all": it was recorded as "mixed" in SwiftUI and RN, "Partially ticked" in Compose and Flutter on the Pixel, and "off" in Flutter on the iPhone. Double tap it and say what it becomes. UIKit and Views have no half-ticked example; they have two "Agree to terms" each.

- **Mac**
  - [ ] Web example
- **iPhone**
  - [ ] **ARIA SwiftUI.** Double tap "Agree to terms". Write down what is said, then swipe away and back and write down how it reads now.
  - [ ] ARIA UIKit
  - [ ] ARIA RN
  - [ ] ARIA Flutter
- **Pixel**
  - [ ] ARIA Compose
  - [ ] ARIA Views
  - [ ] **ARIA RN.** Nothing was spoken at the moment of the press, though the new state was right on coming back. The other three Pixel apps say the new state at once.
  - [ ] ARIA Flutter
- [ ] **Decide the rating.** Flutter is rated Workaround. On the iPhone it reads as a working switch, but a mixed checkbox reads as "off", so the mixed state is lost. Claude has not changed it.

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

### aria-required

**Not done by machine:** Nothing was typed, and nothing on this screen checks the field, so there is no "this is required" error to record. The machine only read how the field is named.

**Check by hand:** Each app should say "required" with the field's name. It was recorded as "Name (required)" in seven apps and "Name, required" in UIKit. Double tap the field. Is "required" still said once the keyboard is up?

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

**Check by hand:** Double tap "Validate" and write down what is said. Swipe back to the field. How does it read now: is the error part of it? Swipe on. Is the message a stop of its own? Then correct the address, double tap "Validate" again and say what you hear.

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

**Check by hand:** Swipe to "Submit". Can you reach it? You should hear "dimmed" on the iPhone and "disabled" on the Pixel. Double tap it. Nothing should happen; say what you hear. UIKit has two, under "Disable the control" and "Custom element".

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

**Check by hand:** Double tap "Show details" and write down what is said. Swipe right. Are the details the next stop? Double tap again. Is "collapsed" said? Compose and Views have two each: the one under "Add the expand and collapse actions" said nothing at the press, and the one under "Also announce the change" said "Expanded".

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

**Check by hand:** Double tap "Sent" and write down what is said. Swipe to "Inbox". Is "selected" gone? On the Pixel, Compose and RN call these "Tab"; Views and Flutter call them "Button".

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

**Check by hand:** Double tap "Add item" twice, a few seconds apart, and write down what is said each time. Then double tap and swipe away at once. Is the message still spoken, late, or lost?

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

## 2. Next

Thirteen that most apps use somewhere: pop-ups, tabs, menus, sliders and the like.

### aria-describedby

**Not done by machine:** The machine cannot swipe down, so the extra content on the second "Open report" in SwiftUI and UIKit was never asked for. It also cannot hear the pause before a description, which is how a listener tells a hint from part of the name.

**Check by hand:** In every app, is "Opens in a new window" said after the name? In SwiftUI and UIKit, find the second "Open report", below "Custom content for text that must be heard". Touch it, write down what is said, then swipe down once. Is the description spoken then?

- **Mac**
  - [ ] Web example
- **iPhone**
  - [ ] ARIA SwiftUI
  - [ ] **ARIA UIKit.** This one needs a finger. Find "Open report" below the caption "Custom content for text that must be heard". Touch it to focus it. Write down what is said. Then swipe down once. Is "Opens in a new window" spoken?
  - [ ] ARIA RN
  - [ ] ARIA Flutter
- **Pixel**
  - [ ] ARIA Compose
  - [ ] ARIA Views
  - [ ] ARIA RN
  - [ ] ARIA Flutter

### aria-pressed

**Not done by machine:** On the iPhone, what VoiceOver says at the moment of a real double tap is not recorded, in any of the four apps.

**Check by hand:** Double tap "Bold" in each app and write down what is said. On the Pixel the machine heard "Off" at the press in Compose, "Bold off" in Views, "not ticked" in Flutter and nothing in RN.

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

**Check by hand:** "Home" should be marked as the current one. Every app was recorded saying "selected"; none says "current page" as the web does. Compose also says "Not selected" on the other two. On the Pixel only RN calls them links; Compose, Views and Flutter say "Button".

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

**Check by hand:** Double tap each "Options" and write down what is said as the menu opens. Swipe through the items and write down how they read. Choose one, or close the menu, and say where you land. In SwiftUI the second "Options", under "Say it in the hint", is only there to be read and opens nothing.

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

**Check by hand:** Double tap "Delete item" and write down what is said as it opens. Swipe right until it stops, then left until it stops. Do you ever land on anything behind the pop-up: the screen's title, Back, Guidance or "Delete item"? Close it with "Cancel", then open it again and close it with the go-back gesture. Where does the screen reader land each time?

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

## 3. Later: the rarer ones

Thirteen that turn up less often, or that have little or nothing to hear on a phone.

### aria-busy

**Not done by machine:** The machine pressed "Load results" and went back to the button. It did not read the results while they were loading, which takes about two seconds. On the iPhone it takes one reading about four seconds after a press, so "Loading results" was never caught there.

**Check by hand:** Double tap "Load results" and swipe straight to the text below. What does it say while loading: is "busy" said anywhere? Then wait. Is the finish announced? Recorded at the finish: "results loaded" in SwiftUI, UIKit and Flutter, "Loading results" then "3 results loaded" in Compose and Views.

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

**Check by hand:** Swipe up once and down once on "Volume" and write down what is said each time. Is the new value given in words, such as "50 percent"? Go to both ends. Is a lowest or highest value ever said?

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

**Check by hand:** Is a level ever said? Only SwiftUI was recorded with one: "Delivery, Heading level 2". The other seven apps said "Heading" alone. On the iPhone set the rotor to Headings and check "Delivery" is found.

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

**Check by hand:** Each item should give its place: "1 of 3", "2 of 3", "3 of 3". All eight apps were recorded doing so. Compose and Views add "In list. 3 items" on the first.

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

**Check by hand:** Each app should say "Welcome to the tour" and then "slide". All eight were recorded doing so.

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

**Check by hand:** Double tap "Toggle filters". Is anything said? "Filter panel content" was recorded at the press in SwiftUI and UIKit, and nothing in the other six. Swipe right once. Is "Filter panel content" the very next stop? In Compose, check it comes after the button and not before.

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
