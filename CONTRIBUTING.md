# How the guide is made

The rules for building, testing and writing the guide. What it is and how to read it is in the [README](README.md).

The guide has one purpose, given at the top of the README. Anything that does not serve it does not belong here.

## Working on the guide

- **One attribute at a time, values first.** Nothing is built or tested for an attribute until its values are written down.
- **Tests are done by hand.** There are no machine recordings.
- **A rating is the tester's verdict.** It changes only when the tester says so.
- **Something noticed that is not about the attribute** goes in `other-observations.md`, a working log kept locally and not in the repo, and the app is left alone.
- **Everything is plain Markdown,** written and edited directly. There is no build step.

## What "done" means for one attribute

1. **Values first.** Every value the attribute can take is listed and understood, from the WAI-ARIA specification, before any other work on it.
2. **Every app shows every value,** with the same content in the same order.
3. **The same tests are done by hand in all nine places:** the web example on a Mac, four apps on an iPhone and four on a Pixel.
4. **The page says, for each framework,** what to build, what is heard, and a rating that has been agreed.

## How a step works

1. **Values.** Claude writes down every value the attribute can take, from the specification, then lists the examples each app needs so that every value is shown. You agree the list.
2. **Apps.** Claude changes the apps where they fall short of the list, and installs them.
3. **Tests.** You run the tests in `tests.md` in each place that changed and say what you heard. Claude writes it into `results/`.
4. **Page.** Claude brings the page into line with what you heard, and proposes a rating for each framework. You decide.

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

## The test apps

There is one test app for each framework, in [apps/](apps/), and a web page with the same examples in plain HTML and ARIA. Nothing in one framework's app is built with another, so what the screen reader says there is that framework's own behaviour. The apps are left as a developer would get them out of the box. [apps/README.md](apps/README.md) says how to build and install them.

## What goes on the pages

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

## How a result is written down

Each attribute has a `tests.md` with two numbered sets of tests, Mobile and Web, the same test under the same number in both. Each place tested has one file in the `results` folder of its framework, such as `flutter/results/flutter-android.md`. The Mac's is `web/results/web.md`.

This one is made up, to show the layout:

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
