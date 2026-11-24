# How the guide is made

The rules for building, testing and writing the guide. What it is and how to read it is in the [README](README.md).

The guide has one purpose, given at the top of the README. Anything that does not serve it does not belong here.

## Working on the guide

- **One attribute at a time, values first.** Nothing is built or tested for an attribute until its values are written down.
- **Tests are done by hand.** There are no machine recordings.
- **A rating is the tester's verdict.** It changes only when the tester says so.
- **Something noticed that is not about the attribute** goes in `other-observations.md`, a working log kept locally and not in the repo, and the app is left alone.
- **The words are plain Markdown, in `src/`,** written and edited directly. `dist/` is what is read, and it is generated: it is never edited by hand. After any change to `src/` or to an app, run `python3 src/build.py` and commit `dist/` with the change.
- **A commit with a stale `dist/` is refused.** `.githooks/pre-commit` runs the build's check on what is staged, so it catches a `dist/` that was not rebuilt, and one that was rebuilt but not added. It is switched on in a clone with `git config hooks.repoPreCommit true`, where the global hooks folder hands over to a repo's own hook, or with `git config core.hooksPath .githooks` where there is no global folder. `git commit --no-verify` skips it.

## What "done" means for one attribute

1. **Values first.** Every value the attribute can take is listed and understood, from the WAI-ARIA specification, before any other work on it.
2. **Every app shows every value,** with the same content in the same order.
3. **The same tests are done by hand in all nine places:** the web example on a Mac, four apps on an iPhone and four on a Pixel.
4. **The page says, for each framework,** what to build, what is heard, and a rating that has been agreed.

## How a step works

1. **Values.** Claude writes down every value the attribute can take, from the specification, then lists the examples each app needs so that every value is shown. You agree the list.
2. **Apps.** Claude changes the apps where they fall short of the list, and installs them.
3. **Tests.** You run the tests in `tests.md` in each place that changed and say what you heard. Claude writes it into `results/`.
4. **Page.** Claude brings the page into line with what you heard, proposes a rating for each framework, and runs the build. You decide.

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

There is one test app for each framework, in [apps/](apps/), and a web page with the same examples in plain HTML and ARIA. Nothing in one framework's app is built with another, so what the screen reader says there is that framework's own behaviour. The apps are left as a developer would get them out of the box. [apps/README.md](apps/README.md) says how to build and install them, and how an example is marked in an app's code so that the build can copy it onto a page.

## Where a page is written

Each page in `dist/attributes/` is made from one file in `src/attributes/`, at the same place in the folders:

| Page in `dist/attributes/` | Written in `src/attributes/` |
| --- | --- |
| `<attribute>/README.md` | `<attribute>/attribute.md` |
| `<attribute>/tests.md` | `<attribute>/tests.md` |
| `<attribute>/<framework>/README.md` | `<attribute>/<framework>/guidance.md` |
| `<attribute>/<framework>/results/` | the same folder, copied as it is |
| `README.md`, the list of all attributes | `index.md`, and the list of names in `src/aria-attributes.txt` |

A source file holds only what is said once. `python3 src/build.py` fills in the rest:

| What | Written once, in | Printed on |
| --- | --- | --- |
| What the attribute does on the web | `web:` at the top of `attribute.md` | The attribute's page and all six framework pages |
| A rating | `rating:` at the top of a `guidance.md` | That page, the attribute's page and the list of all attributes |
| The date of a test | `date:` at the top of a results file | Every table of results |
| "Do" and "Don't" code | The framework's test app | The framework's page, with a link to the lines in the app |
| When the attribute was finished, and its place in the order of work | `finished:` and `order:` at the top of `attribute.md` | The list of all attributes |
| Titles, the tables of ratings and results, and the sentences that are the same on every page | `src/build.py` | Every page |

In a `guidance.md`, a line that is only `{{ do }}` or `{{ dont }}` is where the code goes. It takes the example that the section is named after. `{{ do "Not set" }}` takes another example's code.

The build stops, and writes nothing, if something does not agree: an app missing an example or showing them out of order, a page with no section for an example its app shows, a results file whose tests are not those in `tests.md`, a rating that is not one of the four, a count of examples that does not match its list, or a link that leads nowhere. `python3 src/build.py --check` does the same checks and says whether `dist/` is up to date, without writing anything.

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
| Test results | A link to the results file for each of the nine places tested. Then, where there are any, a line on earlier results that are now only in the repository's history, and a "Source" line naming the Appt code example for the same thing |

Each framework's page:

| Section | What it holds |
| --- | --- |
| The top | What the attribute does on the web, then the rating and the API to use |
| One section for each test example | What is announced, and the code. Each "Do" is the code in the test app. Each "Don't" says when it was heard to fail. The section has the same name as the example's caption in the app |
| Docs | Links to the framework's own documentation |
| Test results | A link to the results file for each phone the framework was tested on |

Three rules for the guidance:

- **A "Do" is code that was tested.** The build copies it from the test app, so the page cannot say something the app does not do. Only the lines that matter are between the example's markers.
- **What is announced is quoted from a results file,** separately for VoiceOver and TalkBack where they differ. Where an example has not been tested, the page says "Not tested yet".
- **A "Don't" was heard to go wrong.** It gives the date it was heard. If it has not been heard in the current apps, it says so, and its code is written in the page.

## How a result is written down

Each attribute has a `tests.md` with two numbered sets of tests, Mobile and Web, the same test under the same number in both. Each place tested has one file in the `results` folder of its framework in `src/attributes/<attribute>/`, such as `flutter/results/flutter-android.md`. The Mac's is `web/results/web.md`. The build copies them into `dist/` unchanged.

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
