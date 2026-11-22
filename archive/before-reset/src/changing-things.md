# How to change things

The short version: **do not edit the pages. Edit the data file, then rebuild.**

Everything in `dist/` is built by a script: `index.md` and the pages in `attributes/`, `roles/`, `evidence/` and `cheat-sheets/`. So is `STATUS.md` in this folder. If you edit one of them, your change is wiped out the next time the script runs. Every one of those pages says so in its last line, with a link to the files to edit instead.

You can always skip all of this and tell Claude what you want in plain words, such as "aria-haspopup on UIKit should be Similar". This page is for when you want to do it yourself.

## The three steps

1. **Open the data file.** Each row has a folder with its name: under `src/attributes/` if the name starts `aria-`, and under `src/roles/` if not. Inside it is a folder for each framework. For UIKit on `aria-haspopup` the file is `src/attributes/aria-haspopup/uikit/data.yaml`.
2. **Change the line** and save.
3. **Rebuild.** In VS Code choose Terminal, then New Terminal, and run:

```
python3 src/build.py
```

It should answer `wrote 96 pages and 6 guidance files`. Now open the row's page, under `dist/attributes/` or `dist/roles/` to match where its data is, and check that it says what you meant.

## Where things are

```
src/attributes/aria-haspopup/
  entry.yaml              what every framework shares
  web/
    evidence/             what the web example said
  uikit/
    data.yaml             what the page says for UIKit
    evidence/             what was heard in the UIKit app
  swiftui/  views/  compose/      the same
  react-native/
    data.yaml
    evidence/
      ios/                what was heard on the iPhone
      android/            what was heard on the Pixel
  flutter/                the same as react-native
```

| To change | Open |
| --- | --- |
| A rating, the advice for a developer, or the code line | `data.yaml` in that framework's folder |
| The "On the web", "In short", "Why" or "What the user hears" lines | `entry.yaml` |
| What was heard | the `evidence` folder in that framework's folder |

React Native and Flutter have one `data.yaml` each, and so one rating, even though they run on both phones. The rating is set by the phone that does worse. What was heard is kept apart for each phone.

## What the files look like

They are plain text, read top to bottom. A framework's `data.yaml`:

```
rating: Workaround            <- Exact, Similar, Workaround or None
api: none; say it in `accessibilityHint`     <- the line on the cheat sheet
options:                      <- the paragraphs of advice on the page
- name: Use a system menu
  text: 'Attach a `UIMenu` to the button ...'
- name: Say it in the hint
  text: For a custom popup, set `accessibilityHint` ...
```

The row's `entry.yaml`:

```
number: 16                    <- its place in the order; never shown
name: '`aria-haspopup`'
summary: ...                  <- the "In short" line
findings: ...                 <- the "Why" paragraph
web: ...                      <- the "On the web" line
hears:                        <- the "What the user hears" lines
  web: ...
  ios: ...
  android: ...
```

Every field is explained in [README.md](README.md#what-is-in-an-entrys-folder).

## Worked examples

The lines below are from `aria-haspopup` as it stood on 19 November 2026. Yours may read a little differently by now. The shape is the same.

### Change a rating

To move UIKit on `aria-haspopup` from Workaround to Similar, open `src/attributes/aria-haspopup/uikit/data.yaml` and change one word on its first line.

Before:

```
rating: Workaround
```

After:

```
rating: Similar
```

Rebuild. The row's page, the index and the UIKit cheat sheet all change together. The word must be one of Exact, Similar, Workaround or None, spelt exactly like that.

### Reword the advice

Each paragraph of advice is an option, with a `name` and a `text`. To reword the second UIKit paragraph on `aria-haspopup`, change its `text` line in the same file.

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

These lines are in the row's `entry.yaml`, one for each of the web, iOS and Android.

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

Two files change, both in that framework's folder.

In `evidence/notes.yaml`, add a note to the end, with the date, the device, how you heard it, and the words. If the file is not there yet, make it.

Before:

```
- date: 2026-10-13
  device: 'iPhone 16e, iOS 26.0, VoiceOver'
  method: 'by ear with the Caption Panel, rebuilt probe'
  text: 'after a double tap on Options (UIKit) the `UIMenu` opened ...'
```

After:

```
- date: 2026-10-13
  device: 'iPhone 16e, iOS 26.0, VoiceOver'
  method: 'by ear with the Caption Panel, rebuilt probe'
  text: 'after a double tap on Options (UIKit) the `UIMenu` opened ...'
- date: 2026-11-20
  device: 'iPhone 16e, iOS 27.0.1, VoiceOver'
  method: 'by ear with the Caption Panel'
  text: 'after a double tap on "Options" under "Say it in the hint": "Alert, Rename, button"'
```

In `data.yaml`, add a `reviewed` line with the date, and delete the `to_hear` line if there is one.

Before:

```
rating: Workaround
to_hear: 'The "Options" button under the caption "Say it in the hint" now opens an action sheet. ...'
```

After:

```
rating: Workaround
reviewed: 2026-11-20
```

Rebuild. The note appears on the row's page under Evidence and at the top of its evidence page, and [STATUS.md](STATUS.md) moves the row to Reviewed. Then tick the item in [TODO.md](../TODO.md), which is written by hand.

For React Native and Flutter, the note goes in `evidence/ios/notes.yaml` or `evidence/android/notes.yaml`, and the lines in `data.yaml` say which phone: `reviewed_ios`, `reviewed_android`, `to_hear_ios` and `to_hear_android`.

A whole test by hand, with its numbered steps, is saved differently: as `manual.md` in the same `evidence` folder. Claude writes that file from your report, and you can edit it yourself: it is Markdown, and [the README](README.md#the-evidence-folder) says how it is laid out. Run the build afterwards.

## Rules for typing text

The files are strict about a few things. These four rules avoid nearly every problem.

- **Keep each piece of text on one line.** Lines are long. Turn on word wrap with View, then Word Wrap.
- **Leave the spaces at the start of a line alone.** They say what belongs to what. A new line should start in the same column as the lines like it.
- **Wrap text in single quotes if it has a colon followed by a space, or starts with a quote mark or a backtick.** When unsure, wrap it. It never hurts.
- **Inside single quotes, type an apostrophe twice.** `'the user''s name'` comes out as: the user's name. Double quote marks need nothing special.

Dates are written year first, as in `2026-11-20`, with no quotes.

## If the build complains

The build stops and changes nothing when it cannot read a file. The message names the file, and the line where it can.

| The message says | What to do |
| --- | --- |
| `Cannot read ... The problem is at or just before line 12` | Look at that line and the one above it. Usually the text needs wrapping in single quotes, an apostrophe needs doubling, or the spaces at the start of the line have changed |
| `the rating is 'Simlar'` | Fix the spelling in the file it names. It must be Exact, Similar, Workaround or None |
| `listening note 3 needs a date ...` | That note is missing its `date`, `device` or `text` line, or the date is not written like 2026-11-20 |
| `the build does not read a file here` | A file is in the wrong folder, or has a name the build does not know. The message says where it belongs |
| `not one of the folders the build reads` | A folder inside the row's folder is misspelt. The message lists the names |
| `broken links` | A page links to something that is not there. The message lists the page and the link |
| `probe apps` | The apps and the data disagree about a row. Ask Claude |

To check everything without changing anything:

```
python3 src/build.py --check
```

It answers `markdown matches data` when all is well.

To throw away an edit and start again, open the Source Control panel in VS Code, right-click the file and choose Discard Changes.

## What you can edit directly

These are written by hand, so edit them like any document:

- `README.md` and `TODO.md` in the root
- `README.md`, `reviewing.md`, `history.md` and this page, in `src/`

## What needs more than an edit

- **An example in an app.** The code is under `src/apps/`, and the app has to be rebuilt and reinstalled. There are six apps, one per framework, and a web page. A change to the advice for one framework means a change to that framework's app. Ask Claude.
- **A machine recording.** Never edit an `auto-` file. Record it again, as [README.md](README.md#recording-by-machine) describes.
- **A new row.** It needs a folder of data files, and a screen in the web page and all six apps under the same name. Ask Claude.
