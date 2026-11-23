# ARIA to native mobile

> For every ARIA attribute, and each value it can take, tell a developer exactly what to build on their mobile platform to get the same behaviour, and show what the screen reader then says.

That is the whole purpose of this guide. Anything that does not serve it does not belong here.

## Where it stands

The guide was reset on 21 November 2026. It had grown to 44 pages of uneven reliability, and the ones tested properly by hand all turned up faults. It now covers four attributes, all finished:

1. [`aria-label`](attributes/aria-label/README.md), finished on 22 November 2026
2. [`aria-labelledby`](attributes/aria-labelledby/README.md), finished on 23 November 2026
3. [`aria-hidden`](attributes/aria-hidden/README.md), finished on 23 November 2026
4. [`aria-checked`](attributes/aria-checked/README.md), finished on 23 November 2026

[attributes/README.md](attributes/README.md) has a table of every finished attribute against every framework, and lists all 48 ARIA attributes and where each stands. What is left to do is in [TODO.md](TODO.md).

Roles are out of scope for now.

## How to use it

1. To see everything for one framework, use the table in [attributes/README.md](attributes/README.md) and read down that framework's column.
2. For one attribute, open its page. **Why** and **Overview** say what the attribute is for on the web, and how close each framework gets, with a rating for each.
3. Under **Values**, check which value you are dealing with.
4. **Test examples** lists what every test app shows for the attribute, so that each value is covered.
5. Under **Developer guidance**, open the page for the framework the team is on. Its first word is the rating, which sets the expectation. Below it, each test example has what the screen reader announces and a "Do" block of code. A "Don't" block is a mistake that was heard to go wrong. At the end, its test results show exactly what the screen reader said, test by test.

## What goes on an attribute's page

Each attribute has a page of its own, and a page for each of the six frameworks.

The attribute's page:

| Section | What it holds |
| --- | --- |
| Why | What the attribute is for |
| Overview | What it does on the web, a line on mobile, and the rating for each framework, linking to its page |
| Values | Every value it can take, from the WAI-ARIA specification |
| Test examples | The examples every test app shows, with the same names as the captions in the apps |
| Developer guidance | A link to each framework's page, with its rating |
| Test results | A link to the results file for each of the nine places tested |

Each framework's page:

| Section | What it holds |
| --- | --- |
| The top | What the attribute does on the web, then the rating and the API to use |
| One section for each test example | What is announced, and the code. Each "Do" is the code in the test app. Each "Don't" says when it was heard to fail |
| Docs | Links to the framework's own documentation |
| Test results | A link to the results file for each phone the framework was tested on |

Three rules for the guidance:

- **A "Do" is code that was tested.** It is taken from the test app, cut down to the lines that matter.
- **What is announced is quoted from a results file,** separately for VoiceOver and TalkBack where they differ. Where an example has not been tested, the page says "Not tested yet".
- **A "Don't" was heard to go wrong.** It gives the date it was heard. If it has not been heard in the current apps, it says so.

## What "done" means for one attribute

1. **Values first.** Every value the attribute can take is listed and understood, from the WAI-ARIA specification, before any other work on it.
2. **Every app shows every value,** with the same content in the same order.
3. **The same tests are done by hand in all nine places:** the web example on a Mac, four apps on an iPhone and four on a Pixel.
4. **The page says, for each framework,** what to build, what is heard, and a rating that has been agreed.

## The four ratings

Every framework on every page carries one of four ratings. They answer one question: can the web behaviour be asked for here?

- **Exact.** There is a dedicated API, and the user hears what a web screen reader user would hear.
- **Similar.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.
- **Workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.
- **None.** Nothing carries this. Ask for the meaning to be in the visible text or the label instead.

React Native and Flutter each run on both the iPhone and Android, and each has one rating. People choose those frameworks to ship one codebase to both phones, so the rating is set by the phone that does worse, and the text beneath it says how the two differ.

A rating is the tester's verdict. It changes only when the tester says so.

## The six frameworks

- **UIKit** and **SwiftUI** are the two iOS frameworks.
- **Android Views** and **Jetpack Compose** are the two Android frameworks.
- **React Native** and **Flutter** are cross-platform frameworks that run on both.

There is one test app for each, in [apps/](apps/), and a web page with the same examples in plain HTML and ARIA. Nothing in one framework's app is built with another, so what the screen reader says there is that framework's own behaviour. The apps are left as a developer would get them out of the box.

## How a result is written down

Each attribute has a `tests.md` with two numbered sets of tests, Mobile and Web, the same test under the same number in both. Each place tested has one file in the `results` folder of its framework, such as `flutter/results/flutter-android.md`, and the Mac's is `web/results/web.md`. This one is made up, to show the layout:

```md
---
device: Pixel 9a, Android 17, TalkBack 17.1.0
date: 2026-11-20
method: Swiping to focus and using double tap to activate
---

## 1. Swipe right through everything that makes up each element

### An icon with no text

- Search, button, double tap to activate

### Visible text replaced

- Close, button, double tap to activate

## 2. Double tap "Search" and wait three seconds

*No announcement*

> Note: A click sound, where the other Pixel apps make a thud
```

| In the file | What it is |
| --- | --- |
| Between the two `---` | The device, the date and the method |
| `## 1. Swipe right ...` | A test from `tests.md`, word for word and with its number. Every test is there. The Mac's file uses the Web set |
| `- Search, button` | Something the screen reader said. One line for each stop, in the order they were met |
| `*No announcement*` | Nothing was said. `*Not tested*` means the test was not done, and `*Not applicable*` that it cannot be done there |
| `### An icon with no text` | The caption of an example, where an app has more than one. The lines below it belong to that example |
| `> Note: ...` | A remark of the tester's about the line above |

Three rules for results:

- **Only what the elements announce.** The app's own title, its Back button and anything else that is not the example are left out.
- **Sounds are not recorded.** A result is what the screen reader announced, in words. Earlier results note a few sounds; those notes stand, but no new ones are added.
- **The tester is never named.**

## What is in this repo

```
README.md               this page
TODO.md                 what is left, per attribute
other-observations.md   things noticed that are not about the attribute under test (kept locally, not in the repo)
attributes/
  README.md             a table of attributes against frameworks, and every ARIA attribute and where it stands
  <attribute>/
    README.md           why, values, test examples, and the rating for each framework
    tests.md            the Mobile and Web tests, the same for every framework
    web/results/        the Mac's results, the web baseline
    uikit/              README.md for UIKit, and results/uikit.md
    swiftui/            README.md for SwiftUI, and results/swiftui.md
    android-views/      README.md for Android Views, and results/android-views.md
    jetpack-compose/    README.md for Jetpack Compose, and results/jetpack-compose.md
    react-native/       README.md for React Native, and results for iOS and Android
    flutter/            README.md for Flutter, and results for iOS and Android
apps/                   the six test apps and the web page, each in a folder named as in an attribute above
archive/                everything from before the reset (kept locally, not in the repo)
```

Everything is plain Markdown, written and edited directly. There is no build step.

## Working on the guide

- **One attribute at a time, values first.** Nothing is built or tested for an attribute until its values are written down.
- **Tests are done by hand.** There are no machine recordings.
- **Something noticed that is not about the attribute** goes in `other-observations.md`, a working log kept locally and not in the repo, and the app is left alone.
- **The archive is a reference, not part of the guide.** `archive/README.md` says what is in it. The archive is kept locally, and is not in the repo. An archived page comes back one at a time, through the four points of "done".
