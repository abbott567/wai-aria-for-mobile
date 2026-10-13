# ARIA to native: what to ask a mobile team for

A guide for people who know web accessibility and are asked to help on iOS and Android. You find an issue on a mobile app, you know what you would say on the web ("this field needs its help text linked like aria-describedby"), and you need to know whether that is possible on the platform, what to ask the developer for, and what the user will actually hear afterwards.

Every ARIA state, property and role that comes up in mobile work has a page here. Each page says what the attribute does on the web, whether the same thing can be asked for on iOS, Android, React Native and Flutter, the exact API to name in the ticket, and what VoiceOver and TalkBack said when it was tried on real devices.

## How to use it

1. Start from the web term you would reach for. [quick-reference.md](quick-reference.md) lists every entry with a yes, differently, workaround or no for each platform.
2. Open the entry's page under [entries/](entries/) and find the framework the team is on under **What to ask for**. The first line under each framework sets the expectation on a four-step scale: works like the web; works like the web, with differences; possible only as a workaround; no equivalent.
3. Below that, each option is a paragraph written to be pasted into a ticket: it names the API, says what to do with it, and says what the user will hear. Where there is more than one paragraph they are alternatives, and the first is the usual choice.
4. Where the answer is a workaround or no equivalent, the paragraph says what to ask for instead, which is usually the visible text or the label carrying the meaning.
5. If a developer pushes back, **Why** and **Evidence** on the same page hold the reasoning and the recorded screen reader output.

The two indexes, [states-and-properties.md](states-and-properties.md) and [roles.md](roles.md), list the entries with a one-line verdict each.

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

The probe apps implement exactly what the pages recommend, one numbered section per entry, and were rebuilt to that standard on 13 October 2026, then recorded again; where a recording contradicted a page, the page changed. The quotes on each page were recorded, not remembered: TalkBack's own log on a Pixel 9a running Android 17 and TalkBack 17; VoiceOver's caption panel on an iPhone 16e running iOS 26; and macOS VoiceOver in Safari for the web reference. The probe apps and the scripts that drive the screen readers are in `devicetests/`, and the transcripts are printed in full on each page under Evidence. How to rerun them, and how the pages are built, is in [MAINTAINING.md](MAINTAINING.md).

Two columns are not yet recorded: React Native and Flutter rest on reading the frameworks' source and have no probe app. Their lines say what the source shows reaches each operating system.
