# To do

Four attributes, finished properly, before anything else is started. For each one the four points of "done" from the [README](README.md#what-done-means-for-one-attribute) are listed, with what is ticked and what is not.

The order is the order below. Work on one at a time.

## How a step works

1. **Values.** Claude writes down every value the attribute can take, from the specification, then lists the examples each app needs so that every value is shown. You agree the list.
2. **Apps.** Claude changes the apps where they fall short of the list, and installs them.
3. **Tests.** You run the tests in `tests.md` in each place that changed and say what you heard. Claude writes it into `results/`.
4. **Page.** Claude brings the page into line with what you heard, and proposes a rating for each framework. You decide.

## aria-label: done

[Page](attributes/aria-label/README.md) · [Tests](attributes/aria-label/tests.md) · [Results](attributes/aria-label/results/)

Finished on 22 November. Its page is the model for the others.

- [x] **Values.** The value is a string. Every app shows two examples, "An icon with no text" (the "Search" button) and "Visible text replaced" (a button showing "X", named "Close").
- [x] **Every app shows every value.** All six apps and the web page have both examples, in that order. The Compose app also has a third, under a caption that starts "Don't": a mistake shown on purpose.
- [x] **Tested by hand in all nine places.** All three tests, on 22 November, including the Compose "Don't" example.
- [x] **Page and ratings.** Agreed on 22 November: Exact for all six frameworks.

## aria-labelledby: done

[Page](attributes/aria-labelledby/README.md) · [Tests](attributes/aria-labelledby/tests.md) · [Results](attributes/aria-labelledby/results/)

Finished on 23 November.

- [x] **Values.** The value is a list of one or more ids. Agreed on 22 November: every app shows two examples, "Named by one text element" (the "Postcode" field) and "Named by two text elements" (an "Amount" field with "in pounds" after it).
- [x] **Every app shows every value.** All six apps and the web page have both examples, in that order, since 22 November. The SwiftUI app also shows two ways that do not work, and the Android Views app one, each under a caption that starts "Don't".
- [x] **Tested by hand in all nine places.** There are four tests, and each one goes through the examples in the order they are on the screen. The "Postcode" field was first tested everywhere on 21 November. The "Amount" field, and everything again, was tested in all nine places on 22 and 23 November:
  - [x] iPhone, SwiftUI: done on 22 November
  - [x] iPhone, UIKit: done on 23 November
  - [x] iPhone, React Native: done on 23 November
  - [x] iPhone, Flutter: done on 23 November
  - [x] Pixel, Jetpack Compose: done on 23 November
  - [x] Pixel, Android Views: done on 23 November, with the rebuilt "Amount" field
  - [x] Pixel, React Native: done on 23 November
  - [x] Pixel, Flutter: done on 23 November
  - [x] Mac, Safari: done on 23 November
- [x] **Page and ratings.** Agreed on 23 November: Android Views is Exact, and the other five are Workaround. Every example on the page quotes what was heard.

Found in testing, and already on the page:

- **SwiftUI:** pairing a label with a field does not name the field. Decided on 21 November: the pairing stays as a warning.
- **React Native:** on the Pixel the field says its name twice, because the advice sets it two ways. The page says so.
- **React Native, two text elements:** on the Pixel only the first text is linked: "Amount in pounds, edit box for Amount". Heard on 23 November. Decided the same day: React Native is rated "Workaround", not "None", because the name is carried on both phones by writing it in, as in UIKit. Decided on 23 November, for the same reason: Flutter is rated "Workaround", not "None", because `Semantics(label: ...)` carries the name on both phones.
- **Android Views, two text elements:** pointing both "Amount" and "in pounds" at the field with `labelFor` links only the first. Heard on 23 November: "Edit box for Amount". It is now a "Don't", in the app and on the page. Agreed the same day: the app's "Named by two text elements" now tries Android 16's `addLabeledBy`, which lets a field have more than one label. Heard working on 23 November: "Edit box for Amount in pounds". Decided the same day: Views stays "Exact", with the page saying that more than one label needs Android 16 or later.
- **Jetpack Compose, two text elements:** "in pounds" is the field's `suffix`, which Material shows only while the field is being edited (seen on the phone), and only then is it part of the name. Heard on 23 November: "Edit box, Amount" before editing, "Editing, edit box, Amount in pounds" during. Decided the same day: Compose is rated "Workaround", not "None", because the name is carried in the field's own label.
- **SwiftUI, two text elements:** putting "in pounds" beside the field inside `LabeledContent` leaves the field with no name. Heard on 22 November. It is now a "Don't", in the app and on the page. Agreed on 22 November: the app's "Named by two text elements" now writes the name into the field, as UIKit does. Heard working on 22 November. Decided the same day: SwiftUI is rated "Workaround", not "Exact", because it does not behave exactly like `aria-labelledby`.

## aria-hidden: done

[Page](attributes/aria-hidden/README.md) · [Tests](attributes/aria-hidden/tests.md) · [Results](attributes/aria-hidden/results/)

Finished on 23 November.

- [x] **Values.** The values are `true`, `false` and not set. Agreed on 23 November: every app shows five examples beside the text "Featured item", "Hidden image", "Hidden text", "Hidden with everything inside it", "Set to not hidden" and "Not set", and a sixth, "Don't: hide a control", a hidden "Save" button. Every star has the name "Star", so it would be read if nothing hid it. Added the same day: "Not set, with no name", a star with no name and nothing set, like an image with no `alt` on the web, to show whether a decorative image needs hiding at all.
- [x] **Every app shows every value.** All six apps and the web page have all seven examples, in that order, since 23 November. Each was seen on screen on the Pixel; the iPhone apps were started and stayed running.
- [x] **Tested by hand in all nine places.** Two tests, each going through every example in the order they are on the screen. All nine places were tested on 23 November:
  - [x] iPhone, SwiftUI: done on 23 November
  - [x] iPhone, UIKit: done on 23 November
  - [x] iPhone, React Native: done on 23 November
  - [x] iPhone, Flutter: done on 23 November
  - [x] Pixel, Jetpack Compose: done on 23 November, with the rebuilt "Hidden with everything inside it"
  - [x] Pixel, Android Views: done on 23 November
  - [x] Pixel, React Native: done on 23 November
  - [x] Pixel, Flutter: done on 23 November
  - [x] Mac, Safari: done on 23 November
- [x] **Page and ratings.** Agreed on 23 November: Exact for all six frameworks, with the Jetpack Compose rating saying it takes two modifiers, one for a single element and one for a group. Every example on the page quotes what was heard.

Found in testing:

- **Web:** the hidden "Save" button is skipped when moving through with VoiceOver, but Tab still reaches it, and VoiceOver then says "Save, button". Heard on 23 November. This is the mistake ARIA in HTML warns about. `aria-hidden="false"` sounded the same as not set, so Safari did not show the inconsistency the specification warns of. An image with no `alt` was read by its file name, "Star png, image", so on the web a decorative image does need hiding.
- **SwiftUI:** a star icon with no name was read as "Favourite, image", a name SwiftUI gives the icon itself. So in SwiftUI, too, a decorative image needs hiding. Heard on 23 November. Also: a star with nothing set can be reached by swiping but not by touch, checked twice. Set to not hidden, it could be reached by touch as well. The page says so.
- **UIKit:** a star with no name was silent, by swiping and by touch, as Apple's documentation says. So in UIKit a decorative image needs nothing doing to it. Heard on 23 November.
- **Jetpack Compose:** `hideFromAccessibility()` hides only the element it is on, not what is inside it. The hidden group was read in full, "Star, image" then "New", and the hidden "Save" button could still be found by touch, which said "Save". Heard on 23 November. It is now a "Don't", in the app and on the page. Agreed the same day: the app's "Hidden with everything inside it" now uses an empty `clearAndSetSemantics { }`, which wipes everything inside the group. Heard working on 23 November: only "Featured item", and touching the star or "New" said nothing.

## aria-checked

[Page](attributes/aria-checked/README.md) · [Tests](attributes/aria-checked/tests.md) · [Results](attributes/aria-checked/results/)

- [x] **Values.** The values are `true`, `false`, `mixed` and not set. Agreed on 23 November: every app shows "Checked or unchecked" ("Agree to terms", which starts checked), "Indeterminate" ("Select all", which starts indeterminate and is checked when pressed), "Not set" ("Read the terms", a plain button) and "Don't: leave the state off" ("Remember me", a checkmark drawn with no state given). The captions were renamed the same day, from "Ticked or not ticked" and "Half ticked". UIKit's version for iOS 16 and earlier, and Views' hand-built checkbox, were taken out the same day, so each app shows one way.
- [x] **Every app shows every value.** All six apps and the web page have all four examples, in that order, since 23 November. Each was seen on screen on the Pixel; the iPhone apps were started and stayed running.
- [x] **Tested by hand in all nine places.** Four tests, each going through every example in the order they are on the screen. All nine places were tested on 23 November:
  - [x] iPhone, SwiftUI: done on 23 November
  - [x] iPhone, UIKit: done on 23 November
  - [x] iPhone, React Native: done on 23 November
  - [x] iPhone, Flutter: done on 23 November
  - [x] Pixel, Jetpack Compose: done on 23 November
  - [x] Pixel, Android Views: done on 23 November
  - [x] Pixel, React Native: done on 23 November
  - [x] Pixel, Flutter: done on 23 November
  - [x] Mac, Safari: done on 23 November
- [ ] **Page and ratings.** Agreed on 23 November: Similar for UIKit, SwiftUI, React Native and Flutter, and Exact for Android Views and Jetpack Compose, the same as on 21 November. The React Native rating now also says an indeterminate checkbox still says "mixed" once it is checked. Every example on the page quotes what was heard. Left: you agree the page as a whole.

Found in testing, and already on the page:

- **Flutter:** on the iPhone an indeterminate checkbox is read as "off". Decided on 21 November: the rating is Similar, with that warning. The untested suggestion to put the indeterminate state in the label came off the page on 22 November, under the rule that the page gives only what was tested.
- **React Native:** on the Pixel nothing is said at the moment a checkbox is checked or unchecked. Heard again on 23 November, for every example.
- **React Native, indeterminate:** on the Pixel, "Select all" still says "mixed" after it has been checked: "Ticked, Select all, mixed, double tap to toggle". Heard on 23 November. React Native adds "mixed" to the name of an indeterminate checkbox on Android, and the word stays. The page says so.

## The other pages

On 22 November the pages, tests and results for aria-labelledby, aria-hidden and aria-checked were moved into the same layout as aria-label. aria-labelledby and aria-hidden are now done, and aria-checked has its examples in every app.

For each one still to finish, in order, what is left is the same:

1. Agree the test examples, so that every value is covered.
2. Change the apps to show them, with the same content in the same order.
3. Test what changed.
4. Finish the page and agree the ratings.

## Decisions only you can make

- [ ] **Go through the other observations** when these four are done. Things you noticed that were not about the attribute being tested are logged in [other-observations.md](other-observations.md). Decide for each whether it goes in the guide, needs looking into, or can be dropped.
- [ ] **The Flutter accent needs a home.** A Flutter app that does not say what language it is in is read in an American accent on a British phone. It was written up on the Flutter cheat sheet, which no longer exists.
- [ ] **The iPhone has room for three of its four test apps.** Apple allows three apps from a free developer account, so React Native and Flutter take turns. A paid account would remove the limit.

## How to tell Claude what you heard

Name the attribute and the app, then give what was said for each test, by its number. Use the Mobile set on the phones and the Web set on the Mac:

```
ios swiftui: aria-labelledby

1. Swipe right through everything that makes up each element
# Named by one text element
Postcode, text field, double tap to edit

# Named by two text elements
Amount
Amount in pounds, text field, double tap to edit
In pounds
```

- Leave out the app's title and its Back button.
- Write "nothing" when nothing was said.
- Give the announcements only. Sounds are not recorded.
- Put each example's caption above what it said, on a line starting "#".
- Add a remark on a line starting "# note:".
- For React Native and Flutter, say which phone.
- Anything that is not about the attribute, say so, and it goes in the observations log.

You do not need to give a verdict. Claude compares your words with the page, says where they differ, and asks before changing any rating.
