# ARIA to native: what to ask a mobile team for

A guide for people who know web accessibility and are asked to help on iOS and Android. You find an issue on a mobile app, you know what you would say on the web ("this field needs its help text linked like aria-describedby"), and you need to know whether that is possible on the platform, what to ask the developer for, and what the user will actually hear afterwards.

Every ARIA state, property and role that comes up in mobile work has a page here. Each page says what the attribute does on the web, whether the same thing can be asked for on iOS, Android, React Native and Flutter, the exact API to name in the ticket, and what VoiceOver and TalkBack said when it was tried on real devices.

## How to use it

1. Start from the web term you would reach for. [dist/index.md](dist/index.md) lists every entry with a rating for each framework.
2. Open the entry's page, under [dist/attributes/](dist/attributes/) if its name starts `aria-` and under [dist/roles/](dist/roles/) if not, and find the framework the team is on under **What to ask for**. The first word under each framework is its rating, which sets the expectation.
3. Below that, each option is a paragraph written to be pasted into a ticket: it names the API, says what to do with it, and says what the user will hear. Where there is more than one paragraph they are alternatives, and the first is the usual choice.
4. Where the rating is Workaround or None, the paragraph says what to ask for instead, which is usually the visible text or the label carrying the meaning.
5. If a developer pushes back, **Why** and **Evidence** on the same page hold the reasoning and the latest thing each screen reader said. Each page links to its evidence page under [dist/evidence/](dist/evidence/), which has every recording and every listening note.

If the whole team is on one framework, the [cheat sheets](dist/cheat-sheets/) list every entry's rating and API for that framework on one page.

Every entry goes by its ARIA name, such as `aria-live`. The name is the same on its page, its evidence page and its screen in the probe apps.

## The four ratings

Every framework on every page carries one of four ratings. They answer one question: can the web behaviour be asked for here?

- **Exact.** There is a dedicated API, and the user hears what a web screen reader user would hear.
- **Similar.** It can be done, but the screen reader says it differently from the web: the state is spoken as a value or offered as an action rather than announced as a role or state, or part of the information is lost, such as a heading's level or a slider's minimum and maximum.
- **Workaround.** There is no API for this. The meaning can be carried another way, such as in the label, the hint or the reading order, and the result sounds different from the web.
- **None.** Nothing carries this. Ask for the meaning to be in the visible text or the label instead.

React Native and Flutter each run on both the iPhone and Android, and each has one rating. People choose those frameworks to ship one codebase to both phones, so the rating is set by the phone that does worse, and the text beneath it says how the two differ.

## Five things to know before asking

**iOS has traits, not roles.** A VoiceOver element carries a set of flags: button, link, header, selected, not enabled, adjustable, and a few more. There is no checkbox, radio, list, tab panel or dialog role. A custom control that is not a system control is usually a button plus a value string, and VoiceOver reads the value string out, so "checked", "collapsed" and "mixed" are things the developer writes. Since iOS 17 a toggle trait exists, which VoiceOver announces as "switch button".

**Android reads the role from a class name.** TalkBack calls a node what its class says it is: Button, CheckBox, Switch, SeekBar, Spinner. In Views that is the widget used or a class name set on the node; in Compose it is a small set of `Role` values. The native widgets behave best. A Compose checkbox role, for example, is silent when unchecked where a Views `CheckBox` says "not ticked".

**There are no relationships.** Nothing native links one element to another the way aria-labelledby, aria-describedby and aria-controls do, with two exceptions: Android Views can name a field from a label, and SwiftUI can pair a label with its content. Everything else is done by putting the text into the element itself, or by reading order.

**Live regions exist only on Android.** iOS has no region that announces its own changes; the app posts an announcement when the content changes, and since iOS 17 can mark it high or low priority. Android has polite and assertive regions in both Views and Compose.

**Mobile screen readers have no landmarks, no heading levels and no list on iOS.** Headings exist everywhere and are the main way to navigate, but no level is spoken. TalkBack announces lists and positions; VoiceOver never does. Landmark roles do nothing on either, so a page is structured with headings instead.

## What the platforms are

- **UIKit** and **SwiftUI** are the two iOS frameworks; a SwiftUI app can embed UIKit views. The page gives both.
- **Android Views** and **Jetpack Compose** are the two Android frameworks, likewise.
- **React Native** and **Flutter** are cross-platform frameworks that run on both operating systems; their lines say what reaches each one. React Native has two role props, `role` with web names and `accessibilityRole` with its own, and on iOS only the older names produce traits. Flutter's vocabulary looks like ARIA but most of it stops at the Flutter layer on mobile.

## Where the recordings come from

The probe apps implement exactly what the pages recommend, one screen per entry, and where a recording contradicted a page, the page changed. There are six apps, one per framework: SwiftUI and UIKit on the iPhone, Jetpack Compose and Android Views on the Pixel, and React Native and Flutter on both. Nothing in one framework's app is built with another, so what the screen reader says there is that framework's own behaviour. The quotes on each page were recorded, not remembered: TalkBack's own log on a Pixel 9a, VoiceOver's Caption Panel on an iPhone 16e, and macOS VoiceOver in Safari for the web reference. Each entry's evidence page gives the device, the operating system version and the date of every recording and listening note.

The React Native and Flutter lines were written from the frameworks' documentation and source, and say what the source shows reaches each operating system. Their probe apps were built on 18 November 2026, so most of those lines have not yet been checked on a device. An entry's evidence page shows whether its React Native and Flutter recordings exist yet.

## Maintaining this guide

Everything in [dist/](dist/) is generated from the data in [src/](src/): one folder per attribute under `src/attributes/` and one per role under `src/roles/`. The six test apps and the recorders are in `src/apps/`. Start at [src/README.md](src/README.md). To change a rating or some wording, follow [src/changing-things.md](src/changing-things.md). What is left to do is in [TODO.md](TODO.md) in plain English, and in [src/STATUS.md](src/STATUS.md) row by row.
