# To do

Four attributes, finished properly, before anything else is started. For each one the four points of "done" from the [README](README.md#what-done-means-for-one-attribute) are listed, with what is ticked and what is not.

The order is the order below. Work on one at a time.

## How a step works

1. **Values.** Claude writes down every value the attribute can take, from the specification, then lists the examples each app needs so that every value is shown. You agree the list.
2. **Apps.** Claude changes the apps where they fall short of the list, and installs them.
3. **Tests.** You run the tests in `tests.md` in each place that changed and say what you heard. Claude writes it into `results/`.
4. **Page.** Claude brings the page into line with what you heard, and proposes a rating for each framework. You decide.

## aria-label

[Page](attributes/aria-label/README.md) · [Tests](attributes/aria-label/tests.md) · [Results](attributes/aria-label/results/)

This page is the model for the others. Its layout was set on 22 November: Why, Overview, Values, Test examples, Developer guidance with "Do" and "Don't" code, Test results.

- [x] **Values.** The value is a string. Agreed on 22 November: every app shows two examples, "An icon with no text" (the "Search" button) and "Visible text replaced" (a button showing "X", named "Close").
- [x] **Every app shows every value.** All six apps and the web page have both examples, in that order. The Compose app also has a third, under a caption that starts "Don't": a mistake shown on purpose, so that you can hear it go wrong.
- [ ] **Tested by hand in all nine places.** There are three tests. What is left:
  - **Everywhere:** the new "Close" button. That is test 1 again, to hear it on the way through, and test 3.
  - **Web example, ARIA RN on the iPhone, ARIA RN on the Pixel:** all three tests. Their "Search" button was an emoji and is now a real icon, so the earlier result no longer counts.
  - **ARIA Compose:** in test 1, also what the "Don't" example announces.
  - **The other six** keep their "Search" results from 19 to 21 November.
- [ ] **Page and ratings.** The page has the code for every example. Each "Not tested yet" on it is waiting for the tests above. Every framework is rated Exact; to confirm once "Close" has been heard.

## aria-labelledby

[Page](attributes/aria-labelledby/README.md) · [Tests](attributes/aria-labelledby/tests.md) · [Results](attributes/aria-labelledby/results/)

- [ ] **Values.** The specification's value is on the page: a list of one or more ids. The list of examples is still to agree. No app shows a field named from more than one label yet.
- [ ] **Every app shows every value.** To check against that list.
- [x] **Tested by hand in all nine places,** with the examples as they are now, on 21 November.
- [ ] **Page and ratings.** To confirm once the examples are settled.

Found in testing, and already on the page:

- **SwiftUI:** pairing a label with a field does not name the field. Decided on 21 November: the rating stays Exact, on the condition that the field is inside `LabeledContent`, and the pairing stays as a warning.
- **React Native:** on the Pixel the field says its name twice, because the advice sets it two ways. The page says so. Whether to change the advice is open.

## aria-hidden

[Page](attributes/aria-hidden/README.md) · [Tests](attributes/aria-hidden/tests.md) · [Results](attributes/aria-hidden/results/)

- [ ] **Values.** The specification's three values are on the page. The list of examples is still to agree. Every app shows `true` only.
- [ ] **Every app shows every value.** To check against that list.
- [x] **Tested by hand in all nine places,** with the examples as they are now, on 21 November.
- [ ] **Page and ratings.** Every framework is rated Exact, and the star was hidden everywhere. To confirm once the examples are settled.

## aria-checked

[Page](attributes/aria-checked/README.md) · [Tests](attributes/aria-checked/tests.md) · [Results](attributes/aria-checked/results/)

- [ ] **Values.** The specification's four values are on the page. The list of examples is still to agree.
- [ ] **Every app shows every value.** Known gap: UIKit and Views have no half-ticked "Select all", so the mixed value has never been heard there.
- [x] **Tested by hand in all nine places,** with the examples as they are now, on 21 November.
- [ ] **Page and ratings.** To confirm once the examples are settled.

Found in testing, and already on the page:

- **Flutter:** on the iPhone a half-ticked checkbox is read as "off". Decided on 21 November: the rating is Similar, with that warning. The page also suggests putting the half-ticked state in the label; nobody has heard that work, so say if it should come out.
- **React Native:** on the Pixel nothing is said at the moment a checkbox is ticked or unticked.

## After aria-label

- [ ] **Redo the other three pages to match.** aria-labelledby, aria-hidden and aria-checked still have the earlier layout. Once aria-label is finished, each gets the same sections, with its test examples agreed first.

## Decisions only you can make

- [ ] **Go through the other observations** when these four are done. Things you noticed that were not about the attribute being tested are logged in [other-observations.md](other-observations.md). Decide for each whether it goes in the guide, needs looking into, or can be dropped.
- [ ] **The Flutter accent needs a home.** A Flutter app that does not say what language it is in is read in an American accent on a British phone. It was written up on the Flutter cheat sheet, which no longer exists.
- [ ] **The iPhone has room for three of its four test apps.** Apple allows three apps from a free developer account, so React Native and Flutter take turns. A paid account would remove the limit.

## How to tell Claude what you heard

Name the attribute and the app, then give what was said for each test, by its number. Use the Mobile set on the phones and the Web set on the Mac:

```
swiftui: aria-checked

1. Swipe right through everything below the title.
Agree to terms, switch button checked, double tap to toggle setting
Select all, switch button mixed, double tap to toggle setting

2. Double tap "Agree to terms". Wait three seconds.
Unchecked
```

- Leave out the app's title and its Back button.
- Write "nothing" when nothing was said.
- Leave out the usual sound at a double tap: the pop on the iPhone and the thud on the Pixel. Mention a sound only when it is a different one, or missing.
- Where an app has two examples, put each one's caption above what it said.
- For React Native and Flutter, say which phone.
- Anything that is not about the attribute, say so, and it goes in the observations log.

You do not need to give a verdict. Claude compares your words with the page, says where they differ, and asks before changing any rating.
