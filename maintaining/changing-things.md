# How to change things

The short version: **do not edit the pages. Edit the row's data file, then rebuild.**

The pages in `entries/`, `evidence/` and `cheat-sheets/`, and `index.md` and `STATUS.md`, are built by a script. If you edit one of them, your change is wiped out the next time the script runs. Every one of those pages says so in its last line, with a link to the file to edit instead.

You can always skip all of this and tell Claude what you want in plain words, such as "aria-haspopup on UIKit should be Similar". This page is for when you want to do it yourself.

## The three steps

1. **Open the row's data file.** Each row has one, in a folder with the row's name. For `aria-haspopup` it is `maintaining/entries/aria-haspopup/entry.yaml`.
2. **Change the line** and save.
3. **Rebuild.** In VS Code choose Terminal, then New Terminal, and run:

```
python3 maintaining/build.py
```

It should answer `wrote 96 pages`. Now open the row's page under `entries/` and check that it says what you meant.

## What a data file looks like

Everything about a row is in its one file. It is plain text, read top to bottom:

```
number: 16                    <- its place in the order; never shown
kind: state
name: '`aria-haspopup`'
platforms:
  uikit:                      <- one block like this for each of the six frameworks
    rating: Workaround        <- Exact, Similar, Workaround or None
    options:                  <- the paragraphs of advice on the page
    - name: Use a system menu
      text: 'Attach a `UIMenu` to the button ...'
    - name: Say it in the hint
      text: For a custom popup, set `accessibilityHint` ...
    heard:                    <- what was heard, newest last
    - date: 2026-10-13
      device: 'iPhone 16e, iOS 26.0, VoiceOver'
      method: 'by ear with the Caption Panel'
      text: 'after a double tap ...'
  swiftui:
    ...
summary: ...                  <- the "In short" line
findings: ...                 <- the "Why" paragraph
web: ...                      <- the "On the web" line
hears:                        <- the "What the user hears" lines
  web: ...
  ios: ...
  android: ...
```

The six framework blocks are `uikit`, `swiftui`, `android_views`, `jetpack_compose`, `react_native` and `flutter`. The last two run on both phones, so their review lines say which phone: `reviewed_ios`, `reviewed_android`, `to_hear_ios` and `to_hear_android`. Every field is explained in [README.md](README.md#what-is-in-an-entryyaml).

## Worked examples

The lines below are from `aria-haspopup` as it stood on 18 November 2026. Yours may read a little differently by now. The shape is the same.

### Change a rating

To move UIKit on `aria-haspopup` from Workaround to Similar, find the `uikit:` block and change one word.

Before:

```
  uikit:
    rating: Workaround
```

After:

```
  uikit:
    rating: Similar
```

Rebuild. The row's page, the index and the UIKit cheat sheet all change together. The word must be one of Exact, Similar, Workaround or None, spelt exactly like that.

### Reword the advice

Each paragraph of advice is an option, with a `name` and a `text`. To reword the second UIKit paragraph on `aria-haspopup`, change its `text` line.

Before:

```
    - name: Say it in the hint
      text: For a custom popup, set `accessibilityHint` to "Opens a menu". VoiceOver reads it after the role.
```

After:

```
    - name: Say it in the hint
      text: 'For a custom popup, set `accessibilityHint` to "Opens a menu". VoiceOver reads it last: after the name and the role.'
```

The new text has a colon followed by a space in it, so it is wrapped in single quotes. See the rules for typing text below.

If you change an option's `name`, tell Claude. The caption above that example in the app is the same name, and the two should match.

### Change "What the user hears"

These lines are near the bottom of the file, one for each of the web, iOS and Android.

Before:

```
hears:
  web: Options menu pop-up button
  ios: Options, Button, Pop-up button (a system Menu) or Options, Button, Opens a menu (a hint)
```

After:

```
hears:
  web: Options menu pop-up button
  ios: Options, Button, Opens a menu
```

### Add what you heard, and mark it reviewed

When you have listened to something, three lines change in that framework's block:

- add a note to the end of its `heard` list, with the date, the device, how you heard it, and the words
- add a `reviewed` line with the date
- delete its `to_hear` line, if it has one

Before:

```
  uikit:
    rating: Workaround
    to_hear: 'The "Options" button under the caption "Say it in the hint" now opens an action sheet. ...'
    ...
    heard:
    - date: 2026-10-13
      device: 'iPhone 16e, iOS 26.0, VoiceOver'
      method: 'by ear with the Caption Panel, rebuilt probe'
      text: 'after a double tap on Options (UIKit) the `UIMenu` opened ...'
```

After:

```
  uikit:
    rating: Workaround
    reviewed: 2026-11-20
    ...
    heard:
    - date: 2026-10-13
      device: 'iPhone 16e, iOS 26.0, VoiceOver'
      method: 'by ear with the Caption Panel, rebuilt probe'
      text: 'after a double tap on Options (UIKit) the `UIMenu` opened ...'
    - date: 2026-11-20
      device: 'iPhone 16e, iOS 27.0.1, VoiceOver'
      method: 'by ear with the Caption Panel'
      text: 'after a double tap on "Options" under "Say it in the hint": "Alert, Rename, button"'
```

Rebuild. The note appears on the row's page under Evidence and at the top of its evidence page, and [STATUS.md](STATUS.md) moves the row to Reviewed. Then tick the item in [TODO.md](../TODO.md), which is written by hand.

## Rules for typing text

The file is strict about a few things. These four rules avoid nearly every problem.

- **Keep each piece of text on one line.** Lines are long. Turn on word wrap with View, then Word Wrap.
- **Leave the spaces at the start of a line alone.** They say what belongs to what. A new line should start in the same column as the lines like it.
- **Wrap text in single quotes if it has a colon followed by a space, or starts with a quote mark or a backtick.** When unsure, wrap it. It never hurts.
- **Inside single quotes, type an apostrophe twice.** `'the user''s name'` comes out as: the user's name. Double quote marks need nothing special.

Dates are written year first, as in `2026-11-20`, with no quotes.

## If the build complains

The build stops and changes nothing when it cannot read a file. The message names the file and the line.

| The message says | What to do |
| --- | --- |
| `Cannot read ... The problem is at or just before line 12` | Look at that line and the one above it. Usually the text needs wrapping in single quotes, an apostrophe needs doubling, or the spaces at the start of the line have changed |
| `the UIKit rating is 'Simlar'` | Fix the spelling. It must be Exact, Similar, Workaround or None |
| `listening note 3 under UIKit needs a date ...` | That note is missing its `date`, `device` or `text` line, or the date is not written like 2026-11-20 |
| `broken links` | A page links to something that is not there. The message lists the page and the link |
| `probe apps` | The apps and the data disagree about a row. Ask Claude |

To check everything without changing anything:

```
python3 maintaining/build.py --check
```

It answers `markdown matches data` when all is well.

To throw away an edit and start again, open the Source Control panel in VS Code, right-click the file and choose Discard Changes.

## What you can edit directly

These are written by hand, so edit them like any document:

- `README.md` and `TODO.md` in the root
- `README.md`, `reviewing.md`, `history.md` and this page, in `maintaining/`

## What needs more than an edit

- **An example in an app.** The code is under `maintaining/probes/`, and the app has to be rebuilt and reinstalled. There are six apps, one per framework, and a web page. A change to the advice for one framework means a change to that framework's app. Ask Claude.
- **A recording.** Never edit one. Record it again, as [README.md](README.md#recording-by-machine) describes.
- **A new row.** It needs a data file, and a screen in the web page and all six apps under the same name. Ask Claude.
